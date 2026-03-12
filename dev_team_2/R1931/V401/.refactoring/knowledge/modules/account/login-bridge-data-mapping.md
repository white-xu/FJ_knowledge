# 登录桥接 - 数据映射与接口对照

## 1. IAccountProvider ↔ LoginCache 映射

| IAccountProvider 方法 | LoginCache 方法 | ACacheKey / 说明 |
|----------------------|-----------------|------------------|
| `isLogin()` | `isLoggedIn()` | IS_LOGGED_IN |
| `setLogin(boolean)` | `setLoggedIn(boolean)` | IS_LOGGED_IN |
| `getAcount()` | `getUserAccount()` | USER_ACCOUNT |
| `putAccount(String)` | `setUserAccount(String)` | USER_ACCOUNT |
| `getCustomerInfo()` | `getCustomerInfo()` | CUSTOMER_INFO（需 toConstructionCustomerInfo 转换） |
| `putCustomerInfo(CustomerInfo)` | `setCustomerInfo()` | CUSTOMER_INFO（需 toDiggerCustomerInfo 转换） |

**注意**：`getUserId()`、`getAuthorization()` 未在 IAccountProvider 中暴露，平推需要 token 时部分场景直接使用 `LoginCache.getInstance().getAuthorization()`（如 RecordPointManager、DesignFileActivityStarter）。

## 2. AccountProvider 未桥接的字段

以下仍由 AccountProvider 的 kvHandler（KVFactory）单独存储，未走 LoginCache：

- `isBindDevice` / `setBindDevice`：IS_BIND_DEVICE
- `getSN()` / `putSN()`：SN
- `getPwd()` / `clearPwd()`：按账号存，当前实现返回 null
- `getRegisterInfo()` / `setRegisterInfo()`：文件存储，路径由 `registerInfoPath` 决定
- `markRegistered()` / `isRegistered()`：文件 `registered.info`
- `getInstallInfo()`：内存对象 InstallInfo

## 3. CustomerInfo 字段对照

| 平推 CustomerInfo | 挖机 CustomerInfo |
|-------------------|-------------------|
| userName | userName |
| userAge | userAge |
| companyName | companyName |
| installerName | installerName |
| installerPhone | installerPhone |
| installDate | installDate |
| snNumber | snNumber |
| simCardNumber | simCardNumber |
| networkRTKExpireTime | networkRTKExpireTime |
| constructionMode | constructionMode |
| machineType | machineType |
| machineBrand | machineBrand |
| machineModel | machineModel |
| purchaseDate | purchaseDate |
| sn | sn |

转换方法：`AccountProvider.toConstructionCustomerInfo()`、`toDiggerCustomerInfo()`。
