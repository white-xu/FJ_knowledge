# OTA 升级功能需求文档

本文档基于**fjotaclient** 工程代码梳理，描述 OTA 在线升级与 USB 升级的流程、策略及实现要点。

---

## 一、功能概述

### 1.1 升级方式

| 方式       | 说明                     | 入口/路由                          |
|------------|--------------------------|------------------------------------|
| **在线升级** | 通过网络从服务器检测并下载升级包后升级 | 系统升级页「检测」、自动检测、继续升级 |
| **USB 升级** | 通过 U 盘/外置存储中的升级包进行升级   | 系统升级页「USB 升级」→ USB 文件列表页 |

系统升级检测页同时支持「系统升级」与「板卡升级」两种类型（通过 `upgradeType` 区分）。

### 1.2 支持的升级模式（来自 PDF）

- 在线 OTA
- 老平台 USB 升级
- 新平台 USB 升级

### 1.3 路由与页面

- **系统升级/检测页**：`/main/OtaUpgrade`（`OtaConstants.RoutePath.MAIN_OTAUPGRADE`）
- **USB 文件列表页**：`/main/UsbUpgrade`（`OtaConstants.RoutePath.MAIN_USBUPGRADE`）
- **板卡升级页**：`/main/BoardCardUpdate`（`OtaConstants.RoutePath.MAIN_BOARDCARDUPDATE`）

---

## 二、模块升级顺序（Constant.UpdateOrder）

升级时各模块按以下顺序执行：

```
系统 → app → 热修复 → 差分 → ins → ecu → rtk → imu → vcu → dtu → can → em → 4g → ble → radio → board → 360CAM
```

代码中通过 `com.fj.lib.ota.utils.Constant.UpdateOrder` 枚举及 `OtaUtils.getTopPriorityType()` 等与升级列表配合，决定当前执行的模块类型与优先级。

---

## 三、在线升级流程

### 3.1 检测触发方式

- **自动检测**：在允许升级的页面（如首页/OTA 页）`onResume` 时，若开启自动检测且具备安装权限，延迟 1s 调用 `otaUpgradeViewModel.checkOtaUpgrade(false, true)`。
- **手动检测**：用户点击「检测」后，先 `queryVersion`，再 `checkOtaUpgrade(true, true)`。
- **继续升级**：存在未完成升级任务时，可进入升级页继续执行（`OtaConfig.getContinueUpgrade()`）。

是否允许当前页面参与升级由 `IOtaFunProvider.isActivityAllowUpgrade(Activity)` 控制；`detectOtaTask()` 仅在该方法返回 `true` 时生效。

### 3.2 检测流程（OtaUtils.checkOtaState）

1. **防重复**：若正在检测（`isChecking`），直接返回。
2. **USB 优先**：若已存在 USB 升级信息（`OtaConfig.getUsbVersionDetail() != null`），走 **USB 升级检查** `usbOtaCheck()`，不再请求服务器。
3. **网络**：无网络时提示并结束检测。
4. **非继续升级时**：清除本地 sys/app 升级标志。
5. **请求服务器**：`OtaRequest.checkVersionFormServer(sn, readBaseVersion(), productKey, getCheckVerList(UPGRADE_TYPE_OTA), callback)`，接口：`{otaBaseUrl}/fj-pandas-ota/ota/getUpgrade`。
6. **回调处理** `onCheckUpdateFormServer`：
   - 无数据或不需要升级：提示已是最新、关闭初始弹窗。
   - 无线产品且未连接惯导且不仅含 app/system：可先「仅下载」再升级（`startUpgradeActivity(true, otaUpgradeBean)`）。
   - 否则：`clearLocalUpgradeFlag` → `prepareToUpgrade`。

### 3.3 准备升级（prepareToUpgrade）

- 记录当前请求的升级任务 ID，调用 `OtaConfig.setVersion()` 记录升级前各模块版本。
- 若 ECU/IMU/Motor 版本为空或 NA，用 SP 中缓存的历史版本参与过滤。
- 对 `OtaUpgradeBean` 做过滤：移除不需升级的 ECU/IMU/Motor/Board，过滤 Radio/System/Dtu/4G/Camera 等。
- 转换为 `VersionDetailBean`，判断 `isNeedUpdate()`：
  - 不需要升级：写大版本、提示已是最新、返回。
  - 需要升级：根据服务端「有感/无感」标志分支：
    - **无感（静默）**：仅热修复时走静默下载逻辑（`checkSilentUpdate` / `SilenceUpgradeManager`）。
    - **有感**：`checkFeelingUpdate` → 若 `checkNeedUpgrade` 且允许展示则 `startUpgradeActivity(false, otaUpgradeBean)`。

### 3.4 进入升级页与执行（UpgradeActivity）

- 入口：`OtaUtils.startUpgradeActivity(isOnlyDownload, otaUpgradeBean)`，携带 `KEY_EXTRA_BUNDLE`、`KEY_OTA_BEAN`、可选 `KEY_IS_DL_ONLY`。
- **仅下载**：只下载不安装（如惯导未连接时先下好包），通过 `OtaDownLoadViewmodel` 管理下载状态与进度。
- **完整升级**：
  1. `initData` 中取 `otaBean`，`filterMotorAndCamera`（液压/非 360 等场景过滤），再 `handleOnlineUpgrade()`。
  2. 若为继续升级，直接 `startUpgrade(otaBean)`；否则根据是否无线产品、是否需其他模块升级等做连接检查，再展示「在线升级提示」弹窗，用户确认后 `startUpgrade(otaBean)`。
  3. `startUpgrade`：先 `queryVersion`，在 `onQuerySuccess` 里 `setVersion()` 然后 `realUpgrade()`。
  4. `realUpgrade`：设置升级中状态、取消静默下载、转换并重置 `versionDetailBean`、配置 ECU/RTK/Radio/INS/蓝牙等通道与回调、设置 sys/app 升级标志，最后调用 `OtaManager.getInstance().start(..., versionBeforeUpgrade, versionDetailBean, onUpgradeProgress)` 执行实际下载与模块升级。

### 3.5 下载与安装（在线）

- 先下载：System/App 等包，进度通过 `onDownLoadProgree` 回调。
- 下载完成后 `onDownloadFinish`，再按 **模块升级顺序** 依次执行各模块固件/APK 升级；进度通过 `onProgressMsg(UpgradeProgressMsg)` 刷新 UI。
- 差分包：下载完成后合并再安装；热修复走静默逻辑。
- 系统升级：`SystemOtaUtils.startSystemOta`（YY 平板走 `DeviceManager.otaInstallPackage`，否则 `RecoverySystem.installPackage`）。

---

## 四、USB 升级流程

### 4.1 入口与权限

- 在系统升级页点击「USB 升级」：
  - 若已连接 USB（或 DEBUG 模式）：`DRouter.build(MAIN_USBUPGRADE).start()`。
  - 否则提示先连接 U 盘。
- **Google Play 渠道**：通过 SAF 选择文档树（`ACTION_OPEN_DOCUMENT_TREE`），将树 URI 持久化后作为「USB 路径」使用。
- **非 Google Play**：Android 11+ 需「所有文件访问」权限；否则使用 `OtaConstants.USB_PATH` 或调试路径。

### 4.2 文件列表与类型

- 列表由 `OtaFileUtils.getUsbNodeList(usbPath)` 或 SAF 的 `getUsbNodeListFromTree` 获取，支持目录进入/返回。
- 支持的 USB 文件类型（`UsbOtaType`）：
  - **OTA 全量包**：`OTA_V*.zip`（`FILE_TYPE_OTA`）
  - **系统镜像**：`IMG_*.zip`（`FILE_TYPE_IMG`）
  - **电台**：`RAIL_*.gbl`（`FILE_TYPE_RADIO`）

### 4.3 选择 OTA 包后的流程（OTA_V*.zip）

1. 用户点击 OTA zip → 弹出确认框 → 确认后 `onConfirmUpgrade()`。
2. **复制文件**：`startCopyFile(FILE_TYPE_OTA, path, filename)` 将文件复制到 `OtaConstants.getCachePath()`（Google Play 下可用 SAF 从 DocumentUri 复制到本地）。
3. **解析与解密**：`UsbOtaUtils.decryptOtaFile(filename, listener)`：
   - **V1**：解压 → 找 readme 与 ota.zip → 解密 ota.zip → 再解压并找 readme。
   - **V2**：先解密，再在解密目录找 readme。
4. 解析 readme 得到 `VersionDetailBean.AllVersionData`，弹出 **USB 升级信息弹窗**（`UsbUpgradeInfoDialog`），用户勾选要升级的模块。
5. 用户确认选择后：
   - 将选择结果封装为 `VersionDetailBean` 并 `OtaConfig.getInstance().saveUsbVersionDetail(versionDetailBean)`；
   - `OtaUtils.hasNotice = false`；
   - 调用 `queryVersion`，在 `onQuerySuccess` 中 `OtaConfig.getInstance().setVersion()`，再 `OtaUtils.usbOtaCheck()`。

### 4.4 USB 升级检查（OtaUtils.usbOtaCheck）

- 若存在 `OtaConfig.getUsbVersionDetail()`：
  - 置 `OtaConfig.IS_USB_UPDATING = true`。
  - 与本地/当前版本比较：若仅含 Radio 且电台已是最新、或仅含 App 且已是最新，则写大版本、清除 USB 信息并返回。
  - 热修复仅支持静默在线，USB 场景会移除 hotfix；差分包按 app 版本判断是否可用。
  - 若 `checkNeedUpgrade(versionDetailBean)` 为 true，则 `OtaUpgradeBean.convertFromOldVersionBean` 后 `startUpgradeActivity(false, otaUpgradeBean)`，与在线升级共用 **UpgradeActivity** 与 **OtaManager.start**。

### 4.5 IMG 与电台单独升级

- **IMG（系统镜像）**：选择 `IMG_*.zip` 并确认后，复制到缓存目录，弹窗确认执行系统升级，最终调用 `RecoverySystem.installPackage`。
- **电台**：选择 `RAIL_*.gbl` 后，构造仅包含 `d5Radio` 的 `OtaUpgradeBean`，设置 `OtaConfig.IS_USB_UPDATING = true`，再 `startUpgradeActivity(false, otaUpgradeBean)`，由统一升级流程执行电台模块升级。

---

## 五、版本与需升级判断（checkNeedUpgrade）

以下模块任一需要升级则进入升级流程（在线与 USB 共用逻辑，部分策略在 PDF 中有说明）：

- **App**：版本不一致且 need_upgrade=1。
- **System / Patch / Hotfix**：存在且 need_upgrade 或不计 need 的项。
- **Shell**：版本与本地不一致。
- **ECU / ECU2**：版本比较（空时用 SP 缓存）。
- **IMU / IMU2 / ImpImu**：同上。
- **RTK**：版本比较（在线会发 105 协议再判断）。
- **Motor/EM**：版本比较。
- **D5Radio / D4Radio**：D4 会严格按 need 判断。
- **Board / 4G / 4G1 / DTU1~4 / BLE / CAN / VCU / SprayVCU / IsobusVcu / Camera**：按存在性及 need_upgrade 或策略参与判断。

**USB 与在线差异（PDF + 代码）：**

- **USB**：app/system/radio 与本地比版本；ecu/imu/rtk/电机/ble 不比版本，有则提示升级；board 与本地缓存板卡大版本比较（空也提示）。
- **在线**：所有模块比版本，一致则不升级；板卡无本地且无缓存则不提示；有版本（含缓存 ecu/imu）会提示，但升级时可能跳过。

---

## 六、升级策略与约束（来自 PDF + 代码）

1. **失败重试**：重试时会重新拉取/比较所有版本，部分模块若尚未回复新版本，可能导致重试时进度显示异常。
2. **ECU/IMU/Motor**：有历史版本则尝试升级；当前无版本则用历史版本尝试；历史也为空才跳过（USB/OTA 一致）。
3. **USB 必选**：系统与 app 为必选；若 app 有升级则 ecu、rtk 也为必选，其余可选。
4. **ECU 失败**：ECU 升级失败会中断后续升级流程。
5. **电机/IMU 未检测到版本**：若配置了电机或 IMU 升级但升级前未读到版本，仍会继续整体流程；到该模块时若仍无版本则跳过，全部结束后提示「电机(imu)版本过低/未连接」；若有模块失败则只提示失败模块，不再提示跳过。
6. **USB 下 IMU 无本地版本**：优先展示 GD 版本 IMU 与进度，后续再提示失败（2025.2.25 电机逻辑）。
7. **广和通 4G**：升级文件需为 zip，且需同时包含 668 与 716 模块。
8. **Link Pad 惯导 INSMCU**：走与 ECU 相同流程（0xeb90 协议）；WS63/电台/板卡走 insmcu 文件传输协议，由 insmcu 发起升级。
9. **DTU 顺序**：dtu1 → dtu2 → dtu3 → dtu4；dtu1 与 dtu2 不同时存在；dtu1、dtu3、dtu4 或 dtu2、dtu3、dtu4 可同时存在；dtu3/dtu4 通过 SN 区分类型，dtu1/dtu2 通过串口与协议区分。

---

## 七、SDK 与接入要点（与 readme 对齐）

### 7.1 初始化

- **静态配置**：`OtaSdkConfig`（HungaryOem、ProductKey、Svea、Three 等），`OtaClient.setOtaSdkConfig(otaSdkConfig)`。
- **动态配置**：接入方实现 `IOtaFunProvider`（网络、版本查询、USB 连接、权限、是否允许升级页等），并通过 DRouter 注册为服务。

### 7.2 页面与接口

- 系统升级/检测：`/main/OtaUpgrade`；板卡升级：`/main/BoardCardUpdate`。
- 在合适页面 onResume 中调用 `otaSdk.detectOtaTask()`，仅在 `isActivityAllowUpgrade() == true` 时生效。
- **IOtaClientSdk** 还提供：`cacheEcuVersion/cacheImuVersion/cacheMotorVersion`、`setOtaResultListener` 等。

### 7.3 配置与存储

- **OtaConfig**：大版本、本地 OTA 信息、USB 版本详情、继续升级标志、自动检测开关、sys/app 升级标志、静默下载完成标记、Google Play 下 USB 树 URI 等。
- **OtaConstants**：USB 路径、缓存路径（三一代/无线用 `/sdcard/USB/OTA/`，否则 `/data/data/.../ota/`）、OTA  zip 解密文件名、各模块文件前缀/后缀等。

---

## 八、附录：关键类与文件

| 职责           | 类/文件 |
|----------------|--------|
| 检测页         | `OtaUpgradeActivity` |
| USB 文件列表与选择 | `UsbUpgradeActivity` |
| 升级执行页     | `UpgradeActivity` |
| 板卡升级       | `BoardCardUpdateActivity` |
| 检测与准备逻辑 | `OtaUtils`（checkOtaState、prepareToUpgrade、usbOtaCheck、checkNeedUpgrade） |
| 版本请求       | `OtaRequest`（checkVersionFormServer、notifyUpdateResult） |
| USB 解析与解密 | `UsbOtaUtils`、`OtaDecrypt` |
| 升级控制与弹窗 | `OtaControlManager` |
| 配置与常量     | `OtaConfig`、`OtaConstants` |
| 动态环境       | `IOtaFunProvider` |

---

*文档版本：基于 N1904升级流程（新）.pdf 与 fjotaclient 代码整理。*
