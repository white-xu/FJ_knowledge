---
name: fjdcloud-api-usage
description: |
  FjdCloud 网络库对外 API 使用指南：外部模块/业务如何通过 ApiManager 发起 HTTP 请求。
  只要用户提到“用 FjdCloud 发请求”“外部调 FjdCloud”“ApiManager 怎么用”“通过 FjdCloud 接自己的接口”“业务层怎么用 cloud 库”，
  或要在依赖 fjdcloud 的 App 中接入自定义 HTTP 接口、获取 OkHttpClient/Retrofit/Service，就应使用本 skill，
  统一从 ApiManager 获取 OkHttpClient、Retrofit 或 getService 注册的 Service，保证证书、域名、鉴权一致。
---

# FjdCloud 对外 API 使用 Skill

本 skill 面向**依赖 fjdcloud 库的外部调用方**（如 App 模块、其他业务模块），说明如何正确通过 **ApiManager** 使用 HTTP 能力。**所有 HTTP 实现都必须从 ApiManager 获取**，不得自行 new OkHttpClient/Retrofit，以保证证书、域名切换与鉴权头统一。

## 一、入口与原则

- **单例入口**：`ApiManager.getInstance()`；host 地址来源于 `FjdCloud.getInstance().getBaseModel().getAuthHost(FjdCloud.getInstance().isHttps())`，即当前 TSC 下发的网关地址。
- **强制约定**：外部所有 HTTP 请求都必须基于 ApiManager 提供的 **OkHttpClient**、**Retrofit** 或 **getService 得到的 Service**，不能自己创建 OkHttpClient/Retrofit，否则会缺少证书、鉴权拦截器与多域名支持。
- **TSC 与 host 变化**：当服务器配置（TSC）刷新、网关地址变化时，库内会调用 `ApiManager.clearServiceMap()`，下次通过 ApiManager 获取的 Client/Retrofit/Service 会按新 host 重建。外部应在“发起请求时”用当前 `getBaseModel().getAuthHost(isHttps)` 作为 hostUrl 传入，避免长期缓存旧 host。

## 二、使用方式概览

外部有三种用法，任选其一即可：

| 方式 | 适用场景 | 获取方式 |
|------|----------|----------|
| 1. OkHttpClient | 原生 OkHttp 请求、文件上传、非 Retrofit 调用 | `ApiManager.getInstance().getOkHttpClient(hostUrl)` |
| 2. Retrofit + 自建 Service | 自己定义 Retrofit 接口，在业务层 create | `ApiManager.getInstance().getRetrofit(hostUrl)` 再 `retrofit.create(YourService.class)` |
| 3. getService 注册 | 自定义接口继承 IService，由 ApiManager 创建并缓存 | `ApiManager.getInstance().getService(hostUrl, YourService.class)` |

下面分别说明。

## 三、方式一：获取 OkHttpClient

- **API**：`ApiManager.getInstance().getOkHttpClient(String hostUrl)`
- **参数**：`hostUrl` 为当前网关 base 地址，例如 `FjdCloud.getInstance().getBaseModel().getAuthHost(FjdCloud.getInstance().isHttps())`；不可为 null，否则内部会按默认 hostSuffix 处理。
- **说明**：返回的 OkHttpClient 已带鉴权拦截器（AuthInterceptor）、日志与超时等，且按 hostUrl 对应域名挂好了证书（含双向认证）。直接用于 `newCall(Request)` 即可。
- **注意**：每次发起请求前建议用**当前** TSC 的 host 作为 hostUrl，避免 TSC 切换后仍用旧 Client（虽然按 hostSuffix 缓存，但 host 变化时 suffix 可能变，取一次即会拿到新 Client）。

示例（逻辑示意）：

```java
String hostUrl = FjdCloud.getInstance().getBaseModel().getAuthHost(FjdCloud.getInstance().isHttps());
OkHttpClient client = ApiManager.getInstance().getOkHttpClient(hostUrl);
Request request = new Request.Builder().url(fullUrl).build();
client.newCall(request).enqueue(callback);
```

## 四、方式二：获取 Retrofit，外部自建 Service

- **API**：`ApiManager.getInstance().getRetrofit(String hostUrl)`
- **参数**：同上，`hostUrl` 为当前网关地址（建议从 `getBaseModel().getAuthHost(isHttps)` 获取）。
- **说明**：返回的 Retrofit 已绑定上述 OkHttpClient，且已配置 Gson 与 RxJava2 CallAdapter。外部可**自己定义接口**（无需继承 IService），然后 `retrofit.create(MyApi.class)` 得到实现。
- **多域名**：若接口 path 需要挂到不同 base URL（如设备、DP、农田等），需使用 RetrofitUrlManager 的 Domain-Name 机制：在 FjdCloud 中已注册的域名常量（如 `URLDomain.DOMAIN_KEY_DEVICE`）可在接口方法上使用 `@Headers("Domain-Name: " + URLDomain.DOMAIN_KEY_XXX)`，请求时会替换为对应 base URL。**自定义接口若要用多域名，方法上必须加 Domain-Name 头**，且只能使用库内已通过 `configureUrlDomains` 注册的域名。

示例（逻辑示意）：

```java
String hostUrl = FjdCloud.getInstance().getBaseModel().getAuthHost(FjdCloud.getInstance().isHttps());
Retrofit retrofit = ApiManager.getInstance().getRetrofit(hostUrl);
MyApi api = retrofit.create(MyApi.class);
// 若 MyApi 方法上带了 @Headers("Domain-Name: xxx")，会请求到对应 base URL
api.getSomething().enqueue(...);
```

## 五、方式三：通过 getService 在 FjdCloud 中“注册”使用

- **API**：`ApiManager.getInstance().getService(String hostUrl, Class<?> type)`
- **含义**：由 ApiManager 根据当前 hostUrl 对应的 Retrofit 创建并**缓存** type 对应的 Service 实例；后续相同 type 再次调用会直接返回缓存实例，直到库内执行 `clearServiceMap()`（如 TSC 切换后）。
- **约束**：`type` 必须是**实现了 `IService` 的接口**（即你的接口需 `extends IService`）。IService 为无方法标记接口，位于 `com.fjdynamics.app.cloud.https.repository.services.IService`。
- **推荐用法**：外部在业务模块定义自己的接口，例如 `MyBizService extends IService`，方法返回 `Call<ApiResp<T>>`，并在方法上使用 `@Headers("Domain-Name: " + URLDomain.DOMAIN_KEY_XXX)` 指定已注册的域名；然后通过 `getService(hostUrl, MyBizService.class)` 获取实例并调用。这样即“在 FjdCloud/ApiManager 体系内注册使用”，无需在库内改代码。
- **hostUrl**：同样建议使用 `FjdCloud.getInstance().getBaseModel().getAuthHost(FjdCloud.getInstance().isHttps())`；TSC 变更后库会 `clearServiceMap()`，下次 getService 会按新 host 创建新实例。

示例（逻辑示意）：

```java
// 业务侧定义
public interface MyBizService extends IService {
    @GET("some/path")
    @Headers({"Domain-Name: " + URLDomain.DOMAIN_KEY_DP})
    Call<ApiResp<MyData>> getData();
}

// 调用处
String hostUrl = FjdCloud.getInstance().getBaseModel().getAuthHost(FjdCloud.getInstance().isHttps());
MyBizService service = (MyBizService) ApiManager.getInstance().getService(hostUrl, MyBizService.class);
service.getData().enqueue(...);
```

## 六、获取 hostUrl 与初始化

- **当前网关地址**：  
  `FjdCloud.getInstance().getBaseModel().getAuthHost(FjdCloud.getInstance().isHttps())`  
  仅在 TSC 已拉取并配置成功后有效；`getBaseModel()` 可能为 null，调用前需判空。
- **初始化**：使用 FjdCloud 前需调用 `FjdCloud.getInstance().init(tenantHeader, templateCode, isOnline, project)`，并确保在合适的时机（如启动或定位后）调用了 TSC 刷新（如 `refreshServiceIpByLocation` 等），这样 `getBaseModel()` 和 `getAuthHost()` 才有有效值。
- **Https 开关**：是否使用 HTTPS 由 `FjdCloud.getInstance().isHttps()` 决定，与 `getAuthHost(isHttps)` 一致即可。

## 七、可选能力

- **调试日志**：`ApiManager.getInstance().setLoggingOpen(true)` 或 `debug(true)` 可打开请求/响应体日志；发布环境建议关闭。
- **鉴权头**：鉴权、租户、平台 ID、语言等由 `AuthInterceptor` 统一添加，可通过 `FjdCloud.getInstance().getAuthInterceptor()` 设置 tenant、platform、language、templateCode 等（通常已在 init 或 TSC 回调中设置）。
- **内置业务接口**：若只是用设备、用户、农田、DP 等已有接口，可直接使用 `FjdCloud.getInstance().getApiRepository()` 暴露的各类方法，无需再 getService；本 skill 主要面向“需要自己接接口”的调用方。

## 八、检查清单（外部接入时）

- [ ] 所有 HTTP 均通过 ApiManager 获取 OkHttpClient / Retrofit / getService，未自行 new。
- [ ] hostUrl 使用当前 TSC 的 `getBaseModel().getAuthHost(isHttps)`，并对 getBaseModel() 做 null 判断。
- [ ] 自定义 Service 接口已 `extends IService`，且使用库内已注册的 `URLDomain.DOMAIN_KEY_XXX` 做 Domain-Name。
- [ ] 已调用 FjdCloud.init 且 TSC 已刷新，再使用 ApiManager 发起请求。

按上述方式即可在外部安全、统一地使用 FjdCloud 的 HTTPS、证书、域名与鉴权能力。
