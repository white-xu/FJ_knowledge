# 排障标签索引

> 用于 logcat 过滤与排障 SOP 建设。日志格式：`[tag] package level [thread][ClassName][method:line]message`

## 1. Logger 类别（logcat 第一列 tag）

| Tag | 含义 | 适用模块 |
|-----|------|----------|
| **CLOUD** | 云服务、登录、服务器配置 | account |
| **NET** | 网络请求、API、Retrofit | account, project, device_info |
| **Logger** | 通用日志（Tracer 等） | 多模块 |
| **RTK** | RTK 定位、GNSS | rtk_config, machine_calibration |
| **IMU** | IMU 传感器 | machine_calibration, peripheral |
| **GNSS** | GNSS 数据 | rtk_config |
| **CALIB** | 校准流程 | machine_calibration |
| **ALGO** | 算法计算 | algo_excavator, algo_grader, algo_bulldozer |
| **WORK** | 作业控制 | work |
| **DB** | 数据库 | project, device_info |
| **CONN** | 连接、蓝牙、ECU | peripheral |
| **TOOLS** | 工具类、AppUtils、LoginCache | account, general_settings |
| **CHECK** | 自检 | device_info |
| **ECU** | ECU 通信 | peripheral |
| **CONTROL** | 控制逻辑 | work |
| **COORD_SYS** / **CDS** | 坐标系 | layer_settings, machine_calibration |

## 2. 按模块排障标签

### account - 登录注册中心

| 过滤方式 | 标签/关键词 | 说明 |
|----------|-------------|------|
| Logger tag | `CLOUD` | 登录、服务器配置、FjdCloud |
| Logger tag | `NET` | 网络请求异常、CommonOtaClient、BaseRetrofitClient |
| Logger tag | `Logger` | Tracer、initData |
| Logger tag | `TOOLS` | LoginCache、DiggerUtil |
| 类名 | `LoginManager` | 登录流程、init、serverConfig、guestLogin |
| 类名 | `LoginCache` | 账号缓存读写 |
| 类名 | `AccountProvider` | 平推账号桥接 |
| 类名 | `NetUtils` | applyServerEnvironment、setEnvironment |
| 类名 | `FjdCloud` | 服务器配置刷新 |
| 类名 | `ServerConfigManager` | setServerConfig |
| 类名 | `PrivacyConfigHelper` | 隐私协议 |
| 类名 | `CommonOtaClient` | OTA 接口、Context NPE |
| 关键词 | `authorization` | Token 相关 |
| 关键词 | `serverConfig` | 服务器配置 |
| 关键词 | `init` | 初始化流程 |

**logcat 示例**：
```bash
adb logcat -s CLOUD:* NET:* | grep -E "LoginManager|LoginCache|NetUtils|FjdCloud"
```

### project - 项目管理中心

| 过滤方式 | 标签/关键词 |
|----------|-------------|
| Logger tag | `DB`, `NET` |
| 类名 | `ProjectStarter`, `DesignFileActivityStarter`, `RecordPointManager` |

### rtk_config - RTK配置

| 过滤方式 | 标签/关键词 |
|----------|-------------|
| Logger tag | `RTK`, `GNSS` |
| 类名 | `RtkDataCollector`, `RtkCalibrateActivity`, `RtkCalib32StepFragment` |

### machine_calibration - 机械管理与校准

| 过滤方式 | 标签/关键词 |
|----------|-------------|
| Logger tag | `CALIB`, `RTK`, `IMU`, `ALGO` |
| 类名 | `FastCalibrateActivity`, `RtkCalibVerificationFragment`, `GraderCalibrateActivity` |

### peripheral - 外设与传感管理

| 过滤方式 | 标签/关键词 |
|----------|-------------|
| Logger tag | `CONN`, `ECU`, `IMU` |
| 类名 | 蓝牙、传感器相关类 |

### device_info - 设备信息与维护

| 过滤方式 | 标签/关键词 |
|----------|-------------|
| Logger tag | `CHECK`, `DB`, `NET` |
| 类名 | `SelfCheckActivity`, `DevCenterActivity` |

### work - 核心作业面板

| 过滤方式 | 标签/关键词 |
|----------|-------------|
| Logger tag | `WORK`, `ALGO`, `CONTROL` |
| 类名 | `GraderControllerV2`, `OperationActivity` |

### algo_* - 算法模块

| 过滤方式 | 标签/关键词 |
|----------|-------------|
| Logger tag | `ALGO` |
| 类名 | `DiggerAlgoNative`, `GraderAlgoNative`, `DozerAlgoNative` |
| Native tag | `digger_algo_native`, `grader_algo_native`, `dozer_algo_native` |

## 3. 常用排障命令

```bash
# 登录相关问题
adb logcat -s CLOUD:* NET:* | grep -E "LoginManager|LoginCache|authorization|serverConfig"

# 网络/API 异常
adb logcat -s NET:* | grep -E "Exception|Error|NullPointer"

# 校准问题
adb logcat -s CALIB:* RTK:* IMU:*

# 作业控制
adb logcat -s WORK:* ALGO:*

# 保存到文件
adb logcat -s CLOUD:* NET:* > account_debug.log
```
