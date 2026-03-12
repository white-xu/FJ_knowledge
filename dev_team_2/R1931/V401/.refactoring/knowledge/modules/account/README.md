# account - 登录注册中心

模块规范：`../../modules/account.json`

## 知识库文档

| 文档 | 说明 |
|------|------|
| [login-bridge-overview.md](./login-bridge-overview.md) | 登录桥接总览、架构、核心组件、数据流 |
| [login-bridge-files.md](./login-bridge-files.md) | 关键文件索引，按模块分类 |
| [login-bridge-cache-paths.md](./login-bridge-cache-paths.md) | ACache 路径、初始化顺序、修改检查清单 |
| [login-bridge-data-mapping.md](./login-bridge-data-mapping.md) | IAccountProvider 与 LoginCache 数据映射、CustomerInfo 字段对照 |

## 排障标签（logcat 过滤）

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

详见 [排障标签索引](../../troubleshooting-tags.md)
