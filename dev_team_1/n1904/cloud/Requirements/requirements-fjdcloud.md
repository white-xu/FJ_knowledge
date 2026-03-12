# FjdCloud 网络库功能需求文档

## 1. 文档说明

| 项目 | 说明 |
|------|------|
| 文档名称 | FjdCloud 网络库功能需求说明书 |
| 适用模块 | fjdcloud（core 模块） |
| 文档目的 | 明确库所承担的 HTTPS 支持、证书与域名切换、HTTP 接口服务接入等能力，作为开发与验收依据 |
| 术语 | **TSC**：服务器配置（含网关地址等）；**Domain**：Retrofit 多域名中的逻辑域名；**HostSuffix**：用于选择证书的域名后缀（如 fjdac.cn） |

---

## 2. 产品概述与目标

FjdCloud 是 Android 端统一的**网络访问与配置库**，主要提供：

- **HTTPS 支持**：TLS 1.2、低版本系统兼容、可选按域名的双向认证
- **证书与域名切换**：根据 TSC 下发的网关地址切换域名与证书，保证请求发往正确环境
- **HTTP 接口服务接入**：多域名下的 Retrofit 接口定义、统一响应与鉴权、便于业务扩展新接口

业务通过 `FjdCloud` / `ApiRepository` 获取服务器配置并发起请求，无需关心证书、域名和接口实现的细节。

---

## 3. 功能需求

### 3.1 HTTPS 支持

#### 3.1.1 基本 HTTPS 与 TLS 版本

- **需求描述**：所有与业务网关的通信均支持 HTTPS，使用 TLS 1.2 及以上。
- **实现要点**：
  - 使用 OkHttp + Retrofit，默认连接为 HTTPS。
  - 在 **Android 5.0 及以下** 系统上，系统默认可能未启用 TLS 1.2，库需显式启用 TLS 1.2（如通过 `Tls12SocketFactory` 包装 `SSLSocketFactory`，并设置 `ConnectionSpec`），确保低版本设备也能建立安全连接。
- **验收**：在支持与不支持 TLS 1.2 的机型上，均可成功访问配置的 HTTPS 网关。

#### 3.1.2 单向 SSL（服务器证书校验）

- **需求描述**：对使用系统/默认信任的服务器证书的 HTTPS 地址，能正常建立连接。
- **实现要点**：未配置自定义证书时，使用系统默认 `TrustManager` 与 `SSLSocketFactory`（如通过 `TrustManagerFactory` 初始化），不跳过证书校验，保证安全。

#### 3.1.3 按域名的双向认证（可选）

- **需求描述**：部分域名（由 HostSuffix 标识）需要客户端证书，即双向 TLS 认证。
- **实现要点**：
  - 当请求的 base URL 对应非默认 HostSuffix 时，使用该域名对应的 `SSLSocketFactory` 与 `TrustManager`（由安全模块如 SafeDelegate 按域名提供）。
  - 默认 HostSuffix（如 `HOST_DEFAULT`）可不挂载自定义证书，仅使用系统默认或库内默认 TLS 配置。
- **验收**：配置了双向认证的域名，请求能成功握手；未配置的域名不受影响。

#### 3.1.4 环境区分（测试/生产）

- **需求描述**：TSC、国家服务器等固定地址可根据“是否正式环境”切换（如测试用 fjdac.cn，生产用 fjdac.com）。
- **实现要点**：通过 `URLConfig.isIsUrlOnline()` 等配置选择不同 base URL 及对应证书（如 TSC 拉取时使用 SafeDelegate 提供的 fjdac.com / fjdac.cn 证书）。
- **验收**：切换环境后，TSC 与业务接口均指向对应环境且证书正确。

---

### 3.2 证书管理

#### 3.2.1 按域名选择证书

- **需求描述**：证书与“域名”绑定，不同域名可对应不同证书（含双向认证所需客户端证书）。
- **实现要点**：
  - 通过 `HostUtils.getHostSuffix(hostUrl)` 从请求的 host URL 解析出 HostSuffix（如 fjdac.cn、fjdac.com、navmopo.com 等）。
  - `ApiManager` 按 hostUrl 得到 hostSuffix，再根据 hostSuffix 获取对应的 `SSLSocketFactory` 与 `TrustManager`，并注入到该 host 的 OkHttpClient 中。
  - 支持的 HostSuffix 在 `Constants.HostSuffix` 中维护；未命中时使用 `HOST_DEFAULT`（可不挂载自定义证书）。
- **验收**：多域名场景下，各域名使用各自证书，无串用。

#### 3.2.2 TSC 变更后证书与连接重建

- **需求描述**：TSC 下发新的网关地址（auth_host_s 等）后，若新地址对应不同域名/证书，需使用新证书建立连接，避免继续使用旧证书访问新 host。
- **实现要点**：
  - `ApiRepository.checkAndCreateService()` 中比较当前 `curServiceHostUrl` 与 TSC 中的 `getAuthHost(isHttps)`；不一致时调用 `ApiManager.clearServiceMap()` 并重新 `getService(hostUrl, ServiceClass)`，从而触发使用新 hostUrl 创建新的 OkHttpClient/Retrofit（带新证书）。
  - TSC 刷新成功后（如 `refreshServiceIpByLocation` / `refreshServiceIpWithCA`）调用 `ApiRepository.checkAndCreateService()`，保证后续请求走新配置。
- **验收**：TSC 切换网关后，后续接口请求使用新 host 且证书正确，无旧连接缓存导致的错误。

#### 3.2.3 证书来源与安全

- **需求描述**：证书（含客户端证书与 CA）的加载、存储、校验由安全模块（如 SafeDelegate）负责，网络库只使用其提供的 `SSLSocketFactory` 与 `TrustManager`。
- **实现要点**：库内不硬编码证书内容，仅通过 SafeDelegate 等 API 按域名或环境获取 SocketFactory/TrustManager。
- **验收**：证书更新、域名扩展时，仅需在安全模块侧配置，网络库无需改证书相关代码。

---

### 3.3 域名切换

#### 3.3.1 多域名与动态 Base URL

- **需求描述**：同一套接口定义可请求多个不同的 base URL（如认证、设备、农田、DP、Platform 等），且 base URL 可随 TSC 下发的网关地址变化而切换。
- **实现要点**：
  - 使用 **RetrofitUrlManager** 管理多域名：每个逻辑域名一个 key（如 `URLDomain.DOMAIN_KEY_HOST`、`DOMAIN_KEY_DEVICE` 等），对应一个 base URL。
  - 接口方法通过 `@Headers("Domain-Name: xxx")` 指定本次请求使用的域名 key；OkHttp 在发送前将 URL 替换为该 key 对应的 base URL。
  - Base URL 在 **FjdCloud.configureUrlDomains(authHostS, ...)** 中根据 TSC 的 `auth_host_s`（或 `auth_host_s_v2`）等拼接并写入 RetrofitUrlManager（如 auth、device、dp、farmland、platform 等）。
- **验收**：同一接口类中不同方法可请求不同 path、不同 base URL；TSC 变更后，所有域名 key 指向新网关，请求自动切到新地址。

#### 3.3.2 域名与 HostSuffix 的对应关系

- **需求描述**：域名 key 对应的实际 host 发生变化时，用于选择证书的 HostSuffix 能正确识别，从而选用正确证书。
- **实现要点**：
  - `ApiManager.getRetrofit(hostUrl)` / `getOkHttpClient(hostUrl)` 使用 `HostUtils.getHostSuffix(hostUrl)` 得到 hostSuffix，再创建或复用该 hostSuffix 对应的 Client/Retrofit。
  - hostUrl 来源于 TSC 的 `getAuthHost(isHttps)`，因此当 TSC 切换国内外或环境时，hostSuffix 会变化，证书随之切换。
- **验收**：切换地区/环境导致网关域名变化时，证书与 host 一致，无证书与域名不匹配的错误。

#### 3.3.3 支持的 HostSuffix 列表

- **需求描述**：库明确声明支持的域名后缀，用于证书选择与兼容性说明。
- **实现要点**：在 `Constants.HostSuffix` 中维护常量（如 HOST_DEFAULT、HOST_FJDAC_CN、HOST_FJDAC_COM、HOST_NAVMOPO、HOST_FJDYNAMICS_CN/COM、HOST_SVEA_CN/COM 等）；`HostUtils.getHostSuffix(hostUrl)` 仅对这些后缀做匹配，其余返回 HOST_DEFAULT。
- **验收**：新增官方支持的域名时，在 Constants 与 HostUtils 中扩展即可，证书侧在 SafeDelegate 中配置对应证书。

---

### 3.4 HTTP 接口服务接入

#### 3.4.1 统一接入架构

- **需求描述**：业务接口按“Service 接口 + ApiRepository 门面 + 统一响应与回调”方式接入，便于扩展和维护。
- **实现要点**：
  - **Service 接口**：Retrofit 接口，继承 `IService`，方法返回 `Call<ApiResp<T>>`，使用 `@GET`/`@POST`/`@PUT` 等与 `@Headers("Domain-Name: xxx")` 声明 path 与域名。
  - **ApiManager**：按 hostUrl（来自 TSC）创建/复用 OkHttpClient 与 Retrofit，并通过 `getService(hostUrl, ServiceClass)` 返回 Service 实现；切换 host 前需 `clearServiceMap()`。
  - **ApiRepository**：单例，持有各 Service 实例，对外提供业务方法；内部调用 Service 方法后使用 `CommonCallbackWrapper` 或专用 Wrapper 将 `ApiResp<T>` 转为业务回调 `Callback<T>`（onSuccess/onError）。
- **验收**：新增接口时，仅需按规范增加 Bean、Service 方法、Repository 方法，无需改动 OkHttp/证书/域名逻辑。

#### 3.4.2 统一响应格式

- **需求描述**：业务接口统一使用 `ApiResp<T>` 结构：`code`、`msg`、`data`，便于统一解析与错误处理。
- **实现要点**：
  - 所有 Service 方法返回 `Call<ApiResp<T>>`，`T` 为接口 data 类型；无 body 时可为 `Object`。
  - 成功约定：如 `code == "0"` 或与 `ErrorCode.SUCCESS` 一致时视为成功，将 `data` 回调给业务；否则走 onError，错误信息可由 `ErrorCode.getMessageByCode` 等统一映射。
- **验收**：任意新接口都使用 ApiResp，业务侧只处理一种回调形态。

#### 3.4.3 鉴权与公共请求头

- **需求描述**：请求业务网关时自动携带鉴权与公共头，并支持 token 失效等统一处理。
- **实现要点**：
  - **AuthInterceptor**：为请求添加固定头（如 `x-tenant-header`、`Authorization`、`request-sign`、`x-platform-header`、`Accept-Language`、`x-brand-header` 等）；`request-sign` 可按 body + token 的 MD5 等规则生成；登录等白名单接口可不带 token。
  - 响应头 `auth-updated: 1` 时视为 token 失效，通过 `ITokenTimeoutListener` 回调上层（如弹窗、清理 token、退回登录）。
  - 租户、平台 ID、语言、品牌等通过 FjdCloud 初始化或 TSC 结果设置到 AuthInterceptor。
- **验收**：未登录/登录后/切换账号后，请求头与签名正确；token 失效时上层能收到回调并处理。

#### 3.4.4 超时与重试

- **需求描述**：普通请求有合理连接/读/写超时；大文件上传可根据大小动态放大写超时，避免上传中断。
- **实现要点**：
  - 默认超时（如 50 秒）在 ApiManager 的 OkHttpClient 上统一配置。
  - **TimeoutInterceptor**：对 Multipart 上传按估算大小动态设置 connect/read/write 超时（如 &lt;1MB 短超时，1–11MB 中等，&gt;11MB 长超时），避免大文件上传因默认超时失败。
- **验收**：常规接口不因超时过短失败；大文件上传在弱网下仍能完成或得到明确超时错误。

#### 3.4.5 日志与调试

- **需求描述**：开发/排查时可查看请求与响应内容，生产可关闭或降级。
- **实现要点**：通过 `HttpLoggingInterceptor` 等输出请求/响应；通过 `ApiManager.setLoggingOpen(boolean)` 或 `debug(boolean)` 控制级别（如 BODY / NONE），避免生产环境打印敏感信息。
- **验收**：开发环境可看到完整请求响应；生产环境可关闭或仅保留简要日志。

#### 3.4.6 扩展新接口与新服务

- **需求描述**：支持在现有 Service 中新增方法，也支持新增一整块 Service（新业务域）及对应域名。
- **实现要点**：
  - **新增单接口**：在 `repository/bean/req`、`repository/bean/rep` 增加请求/响应 Bean；在对应 IXxxService 增加方法（含 Domain-Name）；在 ApiRepository 增加对外方法并 enqueue CommonCallbackWrapper。
  - **新增整块服务**：在 URLDomain 增加 DOMAIN_KEY_XXX；在 FjdCloud.configureUrlDomains 中 putDomain；新建 IXxxService；在 ApiRepository 中声明 mXxxService、在 checkAndCreateService 中 getService(hostUrl, IXxxService.class)，并暴露业务方法。
- **验收**：按上述步骤即可接入新接口或新服务，且风格与现有代码一致（详见《FjdCloud 网络库开发 Skill》）。

---

## 4. 非功能需求

### 4.1 安全

- 不跳过服务器证书校验；双向认证仅使用安全模块提供的证书与 TrustManager。
- 请求签名、token、租户等逻辑可配置且不硬编码敏感信息。
- 生产环境默认关闭或限制请求/响应体日志。

### 4.2 兼容性

- 支持 Android 5.0 及以下通过显式启用 TLS 1.2 访问 HTTPS。
- 依赖 OkHttp、Retrofit、RetrofitUrlManager、Gson 等通用组件，版本与工程统一。

### 4.3 可维护与可扩展

- 证书、域名、环境配置与业务接口分层清晰；新增域名或证书时尽量只改配置与安全模块。
- 接口接入方式统一（Service + Repository + ApiResp + Callback），便于通过开发 Skill 或规范文档快速扩展。

---

## 5. 依赖与约束

- **安全模块**：提供按域名/环境的 `SSLSocketFactory` 与 `TrustManager`，以及 TSC 响应解密等能力（如 SafeDelegate）。
- **TSC 与配置**：服务器配置（TscBaseModel）来源由上层或库内 TSC 接口保证；FjdCloud 需在合适的时机（如 TSC 刷新成功、首次启动）调用 `ApiRepository.checkAndCreateService()`。
- **运行环境**：依赖 Application Context、用户 token/租户/平台 ID 等由上层在初始化时或 TSC 回调中设置。

---

## 6. 附录

### 6.1 现有 URLDomain 常量（逻辑域名）

| 常量 | 说明 |
|------|------|
| DOMAIN_KEY_HOST | 认证/用户门户等 |
| DOMAIN_KEY_DEVICE | 设备管理服务 |
| DOMAIN_KEY_IOT_FARMLAND | 农田 IoT 服务 |
| DOMAIN_KEY_DP | DP 服务 |
| DOMAIN_KEY_NOT_DP | 非 DP 的独立 base |
| DOMAIN_KEY_PLAT_FORM | 平台 DP 服务 |

### 6.2 现有 HostSuffix（证书选择）

| 常量 | 说明 |
|------|------|
| HOST_DEFAULT | 默认，可不挂自定义证书 |
| HOST_FJDAC_CN / HOST_FJDAC_COM | 测试/生产 TSC 等 |
| HOST_NAVMOPO | Navmopo 域名 |
| HOST_FJDYNAMICS_CN / HOST_FJDYNAMICS_COM | 主站域名 |
| HOST_SVEA_CN / HOST_SVEA_COM | Svea 域名 |

### 6.3 现有 Service 与职责

| Service | 职责概要 |
|---------|----------|
| IHostService | 用户信息、SIM/星基、昵称等 |
| IDeviceService | 设备登录/激活/解绑、用户关系、验证码等 |
| IFarmlandService | 登录/注册/验证码/隐私协议/农田业务等 |
| IDpService | 板卡版本、登录限制、上传日志/记亩/高频文件、车辆/农具同步等 |
| IPlatformService | 用户数据上传/查询等平台接口 |

### 6.4 相关文档

- 接入与开发规范：`docs/skills/fjdcloud-network-dev/SKILL.md`
- api调用规范：`docs/skills/fjdcloud-api-usage/SKILL.md`
- 模块更新日志：`core/README.md`

---

*文档版本：1.0 | 基于当前 fjdcloud 实现整理*
