# 登录桥接业务知识库

> 最后更新：2026-03-09  
> 适用范围：arklink Android 挖机 / 平推 / 推土机 多机型统一账号体系

## 1. 业务目标

- **统一账号库**：挖机、平地机、推土机共用同一套登录数据，切换机型后无需重新登录
- **单一数据源**：以挖机 `LoginCache` 为唯一持久化存储，平推通过 `AccountProvider` 桥接读写
- **去除冗余**：已删除平推独立 `LoginManager`，平推侧统一使用挖机 `LoginManager` 与 `LoginCache`

## 2. 架构概览

```
┌─────────────────────────────────────────────────────────────────────────┐
│                        平推 / 推土机 (construction)                       │
│  AccountManager.getAccountStore() → IAccountProvider (ARouter)            │
│                              ↓                                           │
│                    AccountProvider (实现类)                                │
│                              ↓ 桥接                                       │
└─────────────────────────────────────────────────────────────────────────┘
                               ↓
┌─────────────────────────────────────────────────────────────────────────┐
│                    挖机 (digger) - 唯一数据源                             │
│  LoginCache.getInstance()  ←→  ACache.system()  ←→  /FJ/DiggerV           │
│  LoginManager.getInstance()  →  登录流程、隐私协议、服务器配置              │
└─────────────────────────────────────────────────────────────────────────┘
```

## 3. 核心组件

| 组件 | 包路径 | 职责 |
|------|--------|------|
| **LoginCache** | `com.fj.digger.tools.login.LoginCache` | 登录数据唯一存储，使用 ACache.system() 持久化 |
| **LoginManager** | `com.fj.digger.tools.login.LoginManager` | 登录流程、init、隐私协议、服务器配置回调 |
| **AccountProvider** | `com.fj.construction.component.module_common.provider.account.AccountProvider` | 平推 IAccountProvider 实现，桥接到 LoginCache |
| **IAccountProvider** | `com.fj.construction.component.module_export.provider.account.IAccountProvider` | 平推账号接口，供 construction 模块通过 ARouter 调用 |
| **PrivacyConfigHelper** | `com.fj.construction.main.ui.account.PrivacyConfigHelper` | 平推隐私协议初始化，替代原平推 LoginManager.initPrivacyConfig |

## 4. 数据流

### 4.1 平推读取账号

- 平推通过 `AccountManager.getAccountStore()` 获取 `IAccountProvider`
- 实际实现为 `AccountProvider`，内部调用 `LoginCache.getInstance().xxx()`
- 数据来自 ACache system 路径 `/FJ/DiggerV`

### 4.2 平推写入账号

- `putAccount()` → `LoginCache.setUserAccount()`
- `setLogin()` → `LoginCache.setLoggedIn()`
- `putCustomerInfo()` → `LoginCache.setCustomerInfo()`（需先转换 CustomerInfo 类型）

### 4.3 CustomerInfo 类型转换

- 平推：`com.fj.construction.component.module_export.bean.iot.CustomerInfo`
- 挖机：`com.fj.digger.bean.iot.CustomerInfo`
- `AccountProvider` 提供 `toConstructionCustomerInfo()` / `toDiggerCustomerInfo()` 做双向转换

## 5. 关键文件索引

详见 [login-bridge-files.md](./login-bridge-files.md)

## 6. 修改注意事项

1. **新增账号字段**：优先在 `LoginCache` 和 `ACacheKey` 中扩展，平推通过 `AccountProvider` 桥接
2. **修改 ACache 路径**：需同时修改 `DiggerUtil.initCache()` 与 `grader App.initCache()`，保证两者使用相同 system 路径
3. **平推直接读 LoginCache**：仅在平推入口（如 SplashActivity、DevDebugFragment）需要时使用，否则统一走 `AccountManager.getAccountStore()` 保持解耦

## 7. 排障标签

遇到登录相关问题，可优先过滤以下 logcat 标签：

| 标签 | 用途 |
|------|------|
| `CLOUD` | 登录、服务器配置、FjdCloud |
| `NET` | 网络、API、CommonOtaClient、BaseRetrofitClient |
| `Logger` | Tracer、initData |
| `TOOLS` | LoginCache、DiggerUtil |
| 类名 | `LoginManager`、`LoginCache`、`NetUtils`、`FjdCloud` |

详见 [排障标签索引](../../troubleshooting-tags.md)
