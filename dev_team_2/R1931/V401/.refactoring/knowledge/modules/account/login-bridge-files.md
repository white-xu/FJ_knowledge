# 登录桥接 - 关键文件索引

## 1. 挖机侧 (digger)

| 文件 | 说明 |
|------|------|
| `com.fj.digger.tools.login.LoginCache` | 登录数据唯一存储，ACache.system() 读写 |
| `com.fj.digger.tools.login.LoginManager` | 登录流程、init、隐私协议、服务器配置 |
| `com.fj.digger.constant.ACacheKey` | 登录相关缓存 key（IS_LOGGED_IN、USER_ACCOUNT、AUTHORIZATION、UID、CUSTOMER_INFO 等） |
| `com.fj.digger.constant.ExcavatorConstants` | CACHE_SYSTEM_DIR=/FJ/DiggerV，CACHE_BIG_DIR=/FJ/BigCacheV |
| `com.fj.digger.utils.DiggerUtil` | `initCache()` 初始化 ACache，使用 ExcavatorConstants 路径 |
| `com.fj.digger.App` | 挖机入口，`LoginManager.getInstance().init()` |
| `com.fj.digger.ui.activity.SplashActivity` | 挖机启动页，`LoginManager.login()`、`LoginCache.isLoggedIn()` |

## 2. 平推侧 (construction) - 桥接层

| 文件 | 说明 |
|------|------|
| `com.fj.construction.component.module_common.provider.account.AccountProvider` | IAccountProvider 实现，桥接到 LoginCache |
| `com.fj.construction.component.module_export.provider.account.IAccountProvider` | 平推账号接口定义 |
| `com.fj.construction.component.module_common.provider.account.AccountManager` | `getAccountStore()` 通过 ARouter 获取 IAccountProvider |
| `com.fj.construction.main.ui.account.PrivacyConfigHelper` | 平推隐私协议初始化 |

## 3. 平推入口 - 直接使用挖机 LoginManager / LoginCache

| 文件 | 用法 |
|------|------|
| `com.fj.construction.grader.SplashActivity` | `LoginCache.isLoggedIn()`、`LoginManager.login()` |
| `com.fj.construction.main.ui.account.acts.MachineCategorySettingsActivity` | `LoginManager.login()`、`PrivacyConfigHelper.initPrivacyConfig()` |
| `com.fj.construction.main.ui.dev.DevDebugFragment` | 测试服切换时 `LoginCache` 清空账号；`AccountManager.getAccountStore().setLogin(false)` |

## 4. ACache 初始化（关键：路径必须一致）

| 文件 | 路径 |
|------|------|
| `com.fj.digger.utils.DiggerUtil.initCache()` | `ACache.initAppCacheDir(cacheDir, CACHE_SYSTEM_DIR, CACHE_BIG_DIR)` |
| `com.fj.construction.grader.App.initCache()` | 同上，与挖机共用 `ExcavatorConstants.CACHE_SYSTEM_DIR`、`CACHE_BIG_DIR` |

**重要**：平推 `grader App.initCache()` 必须使用挖机路径，否则切换机型后 LoginCache 读不到数据。

## 5. 平推通过 IAccountProvider 使用账号（推荐）

以下模块通过 `AccountManager.getAccountStore()` 获取账号，无需关心底层是 LoginCache：

- `MachineCategorySettingsActivity`、`SettingWorkActivity`、`RecordPointFragment`
- `MachineFragment`、`CustomerInfoChecker`、`DesignFileActivityStarter`
- `MongodbClient`、`GraderEcuRtkDataDelegate`、`RecordPointManager`
- `LogFragment`、`CsDataModel`、`DeviceProfileSynchro`
- `SelfCheckResultPoster`、`GraderChecker`、`ParamsLogUploadHelper`
- `LogEventManager`、`GraderDatabase`、`CsDatabase`
- 校准相关：`GraderCalibrateActivity`、`Calibrate2DActivity`、`Calibrate3DActivity` 等

## 6. 挖机直接使用 LoginCache（不经过 IAccountProvider）

挖机侧大量直接调用 `LoginCache.getInstance()`，包括：

- `HttpUtils`、`MongodbClient`、`DesignFileActivityStarter`、`ProjectStarter`
- `RecordPointManager`、`Vehicle`、`RecordPoint`、`Excavator`
- `UserConfig`、`WorkLogManager`、`DiggerUpgradeCommunicationCallBack`
- `ImportBucketActivity`、`ImportCarActivity`、`MessageCenterActivity`
- `SettingActivity`、`DevCenterActivity`、`CSManageActivity`
- `InitMachineModelActivity`、`BaseUserInfoActivity`、`SelfCheckActivity`
- 等
