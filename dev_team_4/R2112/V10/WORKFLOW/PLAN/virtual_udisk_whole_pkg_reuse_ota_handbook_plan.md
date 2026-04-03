# 接收机虚拟 U 盘整包升级实施方案

## 1. 需求摘要

本需求要求接收机支持通过虚拟 U 盘导入整包升级文件，文件命名格式为 `R2112_receiver_V10.2.6.8_code_1250_11111.bin` 一类格式。该 `.bin` 文件中已包含模组固件及系统升级内容，用户不需要手工拆分 RTK、IMU、电台或激光固件。

实施目标不是新增一条独立升级链路，而是将“虚拟 U 盘导包”接入现有升级主流程，复用：

- 4G OTA 的整包识别、MD5 校验、解包处理逻辑
- 手簿升级的本地导包、触发标志和主流程入口
- 现有系统、APP、模组升级脚本链路

本方案按最小变更原则设计，尽量只在导包检测层补充能力，不重写升级器，不改造现有包格式。

## 2. 当前架构与相关模块

### 2.1 架构依据

仓库中未找到 `code/代码说明.md`。本方案以以下内容作为替代架构依据：

- [etc/ota/firmwareUpdate.sh](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/ota/firmwareUpdate.sh)
- [PRD_virtual_udisk_firmware_upgrade.md](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/WORKFLOW/PRD/PRD_virtual_udisk_firmware_upgrade.md)
- 工程目录结构与现有 `WORKFLOW/PRD` 需求文档

### 2.2 已验证事实

- 4G OTA 通过 `ota_quary_info()` 获取升级信息，注释示例明确出现 `R2112_receiver_V10.1.7.4_code_1067_11111.bin` 这类整包文件名。
- 4G OTA 主流程为：
  - `ota_download_package()`
  - `ota_verify_md5()`
  - `ota_decode_file()`
  - `tar -xvf $NEW_PACKAGE_NAME.tar`
- 手簿升级主流程为：
  - 用户将 `R2112_receiver*` 放入 `OTA_WEB_DIR`
  - 写入 `upgrade_start`
  - `ota_upgrade_from_handbook()`
  - `ota_proc_upgrade_package()`
  - `ota_decode_file()`
  - `tar -xvf ${NEW_PACKAGE_NAME}.tar`
- `ota_proc_upgrade_package()` 使用 `find $OTA_WEB_DIR/ -name R2112_receiver*` 识别升级包，说明虚拟 U 盘导入也应复用该命名与输入方式。
- 现有升级主流程最终会继续处理系统、APP 和包内模组固件升级，不需要新建子模块升级编排层。

### 2.3 相关模块

- 升级主脚本：
  - [firmwareUpdate.sh](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/ota/firmwareUpdate.sh)
- 守护与调度：
  - [fj_daemon](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/shell/fj_daemon)
- 业务侧状态交互：
  - [fj_api.c](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_api.c)
- USB 模式相关：
  - [fj_comm.c](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/common/fj_comm.c)

## 3. 硬件与运行时假设

### 3.1 已验证事实

- 平台为高通 Linux SoC。
- USB 模式通过 `/sys/devices/platform/soc/4e00000.ssusb/mode` 和 `/data/mmc1/usbMode` 协同控制。
- 升级流程主要运行于 Linux 用户态脚本与本地升级工具中。

### 3.2 推断性假设

- 虚拟 U 盘底层最终对应设备可写目录或 backing storage，且可稳定被 PC 识别。
- 该虚拟 U 盘可提供一个专用导包目录给用户存放整包 `.bin`。
- 设备侧存在守护轮询点或可补充轻量检测逻辑，无需引入新的系统服务依赖。

### 3.3 未闭合需求缺口

- 当前仓库未直接证明虚拟 U 盘对应的是 `/data/mscdisk` 还是其他路径，需要板端确认。
- 尚未确认用户触发方式是写 `upgrade.start` 还是由设备自动检测“拷贝完成”状态。
- 尚未确认 UI/手簿是否需要同步显示“虚拟 U 盘升级”来源标识。

## 4. 受影响文件与预期改动

### 4.1 [firmwareUpdate.sh](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/ota/firmwareUpdate.sh)

改动目的：

- 复用现有整包升级主流程，新增虚拟 U 盘导包入口。

建议改动：

- 新增 `upgrade_from_udisk()` 或 `udisk_import()` 入口函数。
- 入口函数职责仅限于：
  - 在虚拟 U 盘导包目录查找 `R2112_receiver_*.bin`
  - 校验文件大小稳定或检测显式触发文件
  - 将整包移动或复制到 `OTA_WEB_DIR`
  - 写入或复用 `upgrade_start`
  - 继续调用 `ota_upgrade_from_handbook()`
- 不应新增另一套解包、MD5、系统升级、模组升级逻辑。

### 4.2 [fj_daemon](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/shell/fj_daemon)

改动目的：

- 负责后台轮询虚拟 U 盘导包目录并触发升级入口。

建议改动：

- 增加导包目录检测逻辑，例如检测：
  - `R2112_receiver_*.bin`
  - `upgrade.start`
- 增加互斥判断，避免与 4G OTA 或手簿升级同时运行。
- 在触发条件满足时调用 `firmwareUpdate.sh udisk_import`。

### 4.3 [fj_api.c](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_api.c)

改动目的：

- 可选补充来源状态或结果上报。

建议改动：

- 本期默认不改升级主逻辑。
- 如产品要求在 APP 或手簿中展示“虚拟 U 盘升级中/完成/失败”，再增加状态查询或事件上报接口。

### 4.4 [fj_comm.c](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/common/fj_comm.c)

改动目的：

- 仅当现有 USB 模式不足以稳定暴露虚拟 U 盘时，才考虑补充 USB 模式控制。

建议改动：

- 默认不修改。
- 仅在板端验证发现当前 USB gadget 路径无法支持 U 盘识别时，再扩展模式切换逻辑。

## 5. 控制流程、状态机或协议影响

### 5.1 推荐控制流程

1. 用户将 `R2112_receiver_V10.2.6.8_code_1250_11111.bin` 复制到虚拟 U 盘导包目录。
2. 用户写入 `upgrade.start`，或设备检测到文件大小稳定达 N 秒。
3. 守护进程校验当前无 OTA 任务运行。
4. 守护进程将整包导入 `OTA_WEB_DIR`。
5. 触发 `ota_upgrade_from_handbook()`。
6. 主流程执行：
   - `ota_proc_upgrade_package()`
   - `ota_decode_file()`
   - `tar -xvf`
   - 后续系统、APP、模组升级
7. 输出日志与结果。

### 5.2 状态迁移

- `IDLE`：无任务
- `IMPORT_WAIT`：检测到整包，等待触发或等待文件稳定
- `STAGED`：整包已导入 `OTA_WEB_DIR`
- `UPGRADE_RUNNING`：已进入现有手簿升级主流程
- `SUCCESS`：升级完成
- `FAIL`：升级失败
- `ABORT`：触发条件无效、文件不完整或任务冲突

迁移建议：

1. `IDLE -> IMPORT_WAIT`
2. `IMPORT_WAIT -> STAGED`
3. `STAGED -> UPGRADE_RUNNING`
4. `UPGRADE_RUNNING -> SUCCESS/FAIL`
5. 任意阶段异常进入 `ABORT`

### 5.3 互斥要求

- 必须复用或兼容现有升级锁机制。
- 4G OTA 正在运行时，虚拟 U 盘导入不得触发升级。
- 手簿升级正在运行时，虚拟 U 盘导入不得触发升级。
- 同时检测到多个整包文件时，应只接受一个有效任务，并记录异常。

## 6. 数据契约与兼容性影响

### 6.1 输入契约

输入文件必须满足：

- 文件名匹配 `R2112_receiver_*.bin`
- 推荐匹配更具体正则：
  - `^R2112_receiver_V[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+_code_[0-9]+_[0-9]+\.bin$`
- 文件大小大于 0
- 文件复制完成后才可进入升级

### 6.2 与现有实现的兼容约束

- 不修改 4G OTA 服务端返回字段约定
- 不修改 `ota_get_package_info fileName` 的解析方式
- 不修改 `ota_proc_upgrade_package()` 对 `R2112_receiver*` 的查找规则
- 不修改 `ota_decode_file()` 的当前行为
- 不改变现有 `.bin -> .tar -> 解包` 的处理方式

### 6.3 不应采用的实现

- 不应要求用户手工拆出 RTK、IMU、电台或激光固件
- 不应直接把 `.bin` 包导入 `/data/etc/ota/firmware/RTK` 等裸固件目录
- 不应绕过手簿升级主流程直接编排系统与模组升级

## 7. 资源与时序影响

### 7.1 存储影响

- 需要至少一份虚拟 U 盘导包区空间。
- 若采用“先导入 U 盘目录，再复制到 `OTA_WEB_DIR`”方式，会产生双份占用。
- 如果整包文件较大，需要评估 U 盘映射分区与 `/data/fj_upgrade` 的剩余容量。

### 7.2 时序影响

- 文件复制阶段耗时依赖 USB 速率和主机缓存策略。
- 文件稳定检测建议至少保留 3 秒到 10 秒稳定窗口，具体由板端实测确认。
- 进入现有升级主流程后，整体时序与当前手簿升级一致。

### 7.3 实时性影响

- 升级主流程仍会触发既有串口关闭、进程退出、重启等动作。
- 本需求不额外增加新的高频线程或大内存组件，主要是目录轮询和文件搬运。

## 8. 验证计划

### 8.1 功能验证

1. 导入合法整包：
   - `R2112_receiver_V10.2.6.8_code_1250_11111.bin`
   - 触发后正确进入手簿升级主流程
2. 包含模组固件的整包升级：
   - 解包后按现有逻辑完成模组升级
3. 复用性验证：
   - 4G OTA 仍可正常下载并升级
   - 手簿升级仍可正常放包并升级

### 8.2 异常验证

1. 半包触发：
   - 文件仍在复制中时写入 `upgrade.start`
   - 系统不得误升级
2. 非法包名：
   - 非 `R2112_receiver_*.bin` 文件不得触发升级
3. 多包并存：
   - 同目录多个整包文件时，系统应拒绝或只接受单一有效包
4. 升级冲突：
   - 4G OTA 进行中时，U 盘导包请求应被拒绝或延后
5. 断电恢复：
   - 解包中或升级中断电后再次上电，需验证现有异常恢复逻辑是否兼容

### 8.3 板级联调验证

- Windows 复制大包测试
- Linux 复制大包测试
- USB 频繁插拔测试
- 虚拟 U 盘映射路径确认测试
- 升级完成后版本与模组状态回读验证

## 9. 风险、歧义点与后续待确认问题

### 9.1 主要风险

- 虚拟 U 盘底层路径未在当前仓库中明确体现，需要板端确认。
- 文件复制完成判定如果仅依赖目录存在，误判风险高。
- 双份存储可能导致大包升级时空间不足。
- 若用户重复触发或同时放入多个包，现有手簿流程可能没有充分防御。

### 9.2 已知歧义点

- `upgrade.start` 是否由用户手工写入，还是由设备在检测到文件稳定后自动生成，产品侧尚需明确。
- 虚拟 U 盘升级是否需要在 UI 中区分来源类型，目前未闭合。
- 包内模组升级失败后的回滚或局部重试策略，当前仍依赖现有主流程能力，需要再确认验收边界。

### 9.3 后续建议

- 优先采用“显式触发文件 + 文件稳定检测”双保险。
- 优先复用 `OTA_WEB_DIR` 和 `ota_upgrade_from_handbook()`，避免引入新的主入口。
- 在实现前先做一次板端验证，确认虚拟 U 盘真实落盘路径、剩余空间和 USB 枚举稳定性。

## 10. 需求-模块-测试追踪

| 需求点 | 相关模块/文件 | 关键实现点 | 主要测试项 |
| --- | --- | --- | --- |
| 整包导入 | [fj_daemon](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/shell/fj_daemon) | 检测 `R2112_receiver_*.bin` 与触发文件 | 复制整包、单包识别、多包冲突 |
| 复用手簿升级主流程 | [firmwareUpdate.sh](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/ota/firmwareUpdate.sh) | 导入 `OTA_WEB_DIR` 并触发 `ota_upgrade_from_handbook()` | 主流程进入验证、日志验证 |
| 复用 4G 解包逻辑 | [firmwareUpdate.sh](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/ota/firmwareUpdate.sh) | `ota_decode_file()`、`tar -xvf` | 解包成功、异常包失败 |
| 包内模组固件升级 | [firmwareUpdate.sh](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/ota/firmwareUpdate.sh) | 复用现有系统/APP/模组升级链路 | 模组升级结果检查 |
| 升级状态反馈 | [fj_api.c](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_api.c) | 可选增加来源状态上报 | 状态显示联调 |

