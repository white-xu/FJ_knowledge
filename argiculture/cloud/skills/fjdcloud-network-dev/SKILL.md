---
name: fjdcloud-network-dev
description: |
  在 fjdcloud 这个 Android 网络库中快速接入新接口、新服务或新功能的开发指南与规范。
  只要用户提到在该项目中“加新接口”“接新 API”“新增网络服务”“按 fjdcloud 规范写接口”“core 里加一个 xxx 接口”，
  或要在 core 模块的 https/repository 下新增/修改接口、Service、请求响应 Bean，就应使用本 skill，
  按既有架构（ApiManager + ApiRepository + IXxxService + req/rep bean + Callback）完成接入。
---

# FjdCloud 网络库开发 Skill

本 skill 用于在 **fjdcloud** 的 **core** 模块中，按现有架构快速接入新的网络接口或新的接口服务，保证风格一致、少踩坑。

## 一、架构速览

- **包根路径**：`com.fjdynamics.app.cloud`，网络相关代码在 `core/src/main/java/.../https/` 下。
- **ApiManager**：单例，按 `hostUrl` 创建/缓存 Retrofit 和 OkHttpClient，通过 `getService(hostUrl, ServiceClass)` 返回 Retrofit Service 实例。Service 按类型缓存，切换 host 时需调用 `clearServiceMap()` 再按新 host 取 Service。
- **ApiRepository**：单例，持有各 `IXxxService`，对外提供业务方法；内部用 `ApiManager.getService(hostUrl, IXxxService.class)` 获取 service，调用接口后使用 `CommonCallbackWrapper` 包装回调。
- **域名 (Domain)**：使用 `RetrofitUrlManager` 多域名；每个接口方法需带 `@Headers({"Domain-Name: " + URLDomain.DOMAIN_KEY_XXX})`；域名与 base URL 在 `FjdCloud#configureUrlDomains` 中注册。
- **统一响应**：`ApiResp<T>`（`code`、`msg`、`data`），成功一般为 `code == "0"` 或 `ErrorCode.SUCCESS`。
- **回调**：业务层使用 `Callback<T>`（`onSuccess(T)` / `onError(code, msg)`），在 Repository 内用 `CommonCallbackWrapper<T>` 包装成 `retrofit2.Callback<ApiResp<T>>` 再 `enqueue`。

## 二、在已有 Service 中新增一个接口

适用于：新接口属于现有业务域（设备、Host、农田、DP、Platform 等），只需在对应 `IXxxService` 里加方法并在 `ApiRepository` 暴露。

### 2.1 定义请求/响应 Bean

- **请求**：放在 `core/.../https/repository/bean/req/`，类名建议以 `Req` 或业务含义结尾（如 `StarNavReq`）。
- **响应**：若为接口 `data` 字段的解析对象，放在 `core/.../https/repository/bean/rep/`，类名建议以 `Resp`、`Bean` 或业务含义结尾（如 `StarNavStatusBean`）。
- 字段使用 **Gson** 序列化：与 JSON 不一致时用 `@SerializedName("xxx")`；请求体建议实现 `Serializable`（按现有习惯）。
- 只包含接口文档中需要的字段，避免多余字段导致歧义。

### 2.2 在对应 Service 接口中声明方法

- Service 接口位于 `core/.../https/repository/services/`，继承 `IService`（如 `IDeviceService`、`IHostService`、`IDpService`、`IFarmlandService`、`IPlatformService`）。
- 返回类型固定为 `Call<ApiResp<T>>`，`T` 为接口返回的 `data` 类型；无 data 可用 `Object`。
- 每个方法必须带域名：`@Headers({"Domain-Name: " + URLDomain.DOMAIN_KEY_XXX})`，与当前 Service 其它方法一致。
- 路径为相对路径（相对该 Domain 的 baseUrl），如 `@POST("manager/login/v1")`、`@GET("manager/activation")`。
- 参数：Body 用 `@Body`，Query 用 `@Query`，路径用 `@Path`，请求头用 `@Header`；与后端约定一致。

示例（仅作格式参考）：

```java
@POST("sim-card/cellular-platform-service/l-band/sync")
@Headers({"Domain-Name: " + URLDomain.DOMAIN_KEY_HOST})
Call<ApiResp<Object>> starNavSync(@Body StarNavReq req);
```

### 2.3 在 ApiRepository 中暴露

- 在 `ApiRepository` 中增加对业务方调用的方法：内部取对应的 `mXxxService`，调用 2.2 中声明的方法，然后 `.enqueue(new CommonCallbackWrapper<>(callback))`。
- 若该接口使用与登录等特殊逻辑一致的回调（如需要解析 token），则使用现有的专用 Wrapper（如 `LoginNewCallbackWrapper`），否则统一用 `CommonCallbackWrapper`。

## 三、新增一整块“接口服务”（新 Service）

适用于：新后端模块或一组新接口，需要独立一个 Service 和一套域名。

### 3.1 在 URLDomain 中增加域名常量

在 `core/.../https/URLDomain.java` 中新增常量，例如：

```java
public static final String DOMAIN_KEY_XXX = "domain_key_xxx";
```

### 3.2 在 FjdCloud 中注册域名与 base URL

在 `FjdCloud#configureUrlDomains(String authHostS, ...)` 中增加一行，将上面常量映射到实际 base URL，例如：

```java
RetrofitUrlManager.getInstance().putDomain(URLDomain.DOMAIN_KEY_XXX, authHostS + "/your-service-prefix/");
```

确保末尾斜杠与现有写法一致。

### 3.3 新建 Service 接口

- 在 `core/.../https/repository/services/` 下新建 `IXxxService.java`，继承 `IService`。
- 所有方法返回 `Call<ApiResp<T>>`，并加上 `@Headers({"Domain-Name: " + URLDomain.DOMAIN_KEY_XXX})`。
- 路径相对 3.2 中的 base URL。

### 3.4 在 ApiRepository 中注册并暴露

- 在 `ApiRepository` 中增加成员：`private IXxxService mXxxService;`
- 在 `checkAndCreateService()` 中：  
  `mXxxService = (IXxxService) ApiManager.getInstance().getService(hostUrl, IXxxService.class);`
- 再按业务需要增加对外的 public 方法，内部通过 `mXxxService` 调用并 `enqueue(CommonCallbackWrapper<>(callback))`。

说明：`hostUrl` 来自 `FjdCloud.getInstance().getBaseModel().getAuthHost(...)`，与现有逻辑一致；当 TSC 返回的 host 变化时会触发 `checkAndCreateService()` 重新创建 Service（证书可能不同）。

## 四、Bean 与回调约定

- **req**：与接口文档字段一致；可参考 `StarNavReq`、`DeviceRestoreReq` 等，使用 `@SerializedName` 和 getter/setter。
- **rep**：只定义接口返回的 `data` 结构；若 `data` 为列表，则 T 用 `List<ItemBean>`，ItemBean 放在 rep 包下。
- **Callback**：使用 `com.fjdynamics.app.cloud.https.callback.Callback<T>`，不要自己再定义一套 onSuccess/onError 签名。
- **错误处理**：统一由 `CommonCallbackWrapper` 和 `ErrorCode` 处理；业务层只关心 `Callback.onSuccess` / `Callback.onError`。

## 五、常见注意点

1. **域名**：新接口务必带正确的 `Domain-Name`，否则会请求到错误 baseUrl。
2. **ApiResp**：不要新建一套通用响应类，统一用 `ApiResp<T>`。
3. **包名与路径**：新 req/rep 放在 `repository.bean.req` / `repository.bean.rep`，Service 放在 `repository.services`，与现有一致。
4. **无 data 的接口**：返回类型写 `Call<ApiResp<Object>>` 即可。
5. **文件上传等**：参考 `ApiRepository#uploadAppLog`、`uploadJuMuFile` 等，使用 `MultipartBody.Part` 和 `RequestBody`，如需可保留 `retrofit2.Callback` 不包装成 `CommonCallbackWrapper`（按现有需求而定）。

## 六、检查清单（接入完成后）

- [ ] req/rep 在正确包下，字段与接口文档一致，必要时有 `@SerializedName`。
- [ ] Service 方法返回 `Call<ApiResp<T>>`，且带 `@Headers({"Domain-Name: " + URLDomain.DOMAIN_KEY_XXX})`。
- [ ] 若为新 Service：已在 `URLDomain` 和 `FjdCloud#configureUrlDomains` 中注册域名。
- [ ] `ApiRepository` 中已注册并暴露，回调使用 `CommonCallbackWrapper` 或项目规定的 Wrapper。
- [ ] 无重复造轮子（未新增多余的响应封装或回调接口）。

按上述步骤即可在 fjdcloud 的 core 模块中快速、规范地接入新接口或新服务。
