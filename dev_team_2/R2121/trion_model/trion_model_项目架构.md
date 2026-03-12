# trion_model 项目架构

本文记录 `trion_model` 截至 2026-03-12 的真实架构。

## 1. 项目定位

- 项目是 Flutter + native hybrid iPad 应用，主平台为 iOS，Android 支持存在但通常滞后。
- 顶层业务组织采用 feature-based 结构，业务代码集中在 `lib/features/`。
- 共享基础设施集中在 `lib/core/`，公共组件和工具集中在 `lib/common/`。
- 依赖注入统一使用 `GetIt`，状态管理以 `flutter_bloc` 的 BLoC/Cubit 为主。
- Flutter 与宿主平台通信优先通过 Pigeon 生成代码，Flutter 侧生成物位于 `lib/plugins/`。

## 2. 启动链路

当前启动路径如下：

```text
lib/main.dart
  -> UmengApmService.initialize()
  -> Injection.configure()
  -> SystemChrome.setPreferredOrientations()
  -> App
  -> BlocInjection
  -> UserAboutInjection
  -> MaterialApp
```

关键职责分配：

- `lib/main.dart`
  - 负责初始化 APM。
  - 在 `appRunner` 中先执行 `Injection.configure()`，再设置横屏方向，最后返回 `App`。
  - 在 `onError` 中把未处理异常包装成 `EventUnhandledError` 并发到 `EventBus`。
- `lib/app.dart`
  - 顶层包裹 `BlocInjection` 和 `UserAboutInjection`。
  - 构建 `MaterialApp`，接入主题、国际化、路由观察器和登录态跳转。
  - 监听 `EventBus` 里的时间异常、token 失效、未捕获异常和生命周期事件。
- `lib/di/bloc_injection.dart`
  - 注入全局 Repository 和全局 BLoC。
  - 依据 `AuthBloc` 当前状态，动态重建用户态相关的 `UserBloc`、`LicenseBloc`、`ProjectsBloc`、`ProjectShareCubit`。

## 3. 顶层目录与职责

```text
lib/
├── main.dart                # 启动入口
├── app.dart                 # App 组装与 MaterialApp
├── core/                    # 环境、网络、存储、日志、事件、Toast、设备、第三方服务
├── common/                  # 公共 widgets 和 utils
├── di/                      # GetIt 注册与 BLoC 注入
├── features/                # 按业务域拆分的功能模块
├── generated/               # 生成代码，禁止手改
├── l10n/                    # 国际化源文件
├── plugins/                 # Pigeon 生成的 Flutter 侧桥接代码，禁止手改
├── theme/                   # 主题
└── assets/                  # 资源
```

`features/` 下的主要业务域：

- `account/`：登录、注册、用户信息、绑定、密码相关。
- `project/`：项目列表、项目详情、新建项目、分享。
- `setting/`：语言、日志、关于、授权、帮助等设置能力。
- `home/`、`splash/`、`webview/`、`rtk_coord/`、`debug/`、`trolls/`：入口页、调试页和特定业务功能。

## 4. 分层模型与依赖方向

当前项目的主业务链路遵循：

```text
View -> BLoC/Cubit -> Repository -> DataSource -> DioClient
```

分层职责：

- View
  - 位于 `features/**/view/`。
  - 负责页面组合、事件触发、监听状态和执行页面副作用。
  - 不直接依赖 `Dio`、静态网络工具或复杂业务流程。
- BLoC/Cubit
  - 负责状态转换和页面交互编排。
  - BLoC 适用于需要事件驱动和较复杂状态机的场景。
  - Cubit 适用于简单状态管理或需要以方法形式直接暴露操作的场景。
- Repository
  - 封装用例级业务逻辑。
  - 负责组合本地与远端数据源、收敛错误、触发状态流或事件通知。
- DataSource
  - RemoteDataSource 只负责与服务端通信。
  - LocalDataSource 只负责本地存储、缓存或文件读写。
- DioClient
  - 是网络访问的统一入口。
  - 基于 `Either<Exception, T>` 返回，负责响应码处理、解析模型、401/token 失效和统一异常。

依赖方向要求：

- View 只能消费状态与公开接口，不直接向下越层。
- Repository 可以依赖多个 DataSource，但 DataSource 不依赖 Repository。
- DataSource 只依赖基础设施，如 `DioClient`、`Storage`、`EnvManager`。
- 生成代码和平台实现通过 facade 使用，不让业务层直接散落桥接细节。

## 5. 依赖注入与对象装配

`lib/di/injection.dart` 是共享依赖的统一注册点，当前已集中注册：

- `EventBus`
- `DeviceInfo`
- `DefaultStorage`
- `AuthLocalDataSource`
- `Logger`
- `DioClient`
- `EnvManager`
- `Toast`
- `LanguageRepository` 与 `AppLanguageBloc`
- `AuthRemoteDataSource`、`AuthRepository`、`AuthBloc`
- `MappingConfigRepository`、`MappingConfigBloc`
- `LogRepository`、`LogBloc`
- `AboutAppRepository`、`AboutAppBloc`
- `BackStageRepository`
- `CosSecretRepository`

`lib/di/bloc_injection.dart` 负责把这些对象注入到 Widget 树，并补齐少数按用户态动态创建的对象：

- 全局长生命周期对象通过 `MultiRepositoryProvider` 和 `MultiBlocProvider` 注入。
- 用户态对象根据 `AuthBloc` 运行时状态动态重建，避免旧登录上下文泄漏到新用户。
- `UserRepositoryImpl`、`ProjectsRepositoryImpl`、`ProjectShareRepositoryImpl` 目前在注入层按需构造，而不是统一预注册到 `GetIt`。

实践要求：

- 新增共享依赖时，先判断它是否属于 app 级单例，再决定是否进 `Injection.configure()`。
- 与登录态强绑定、且依赖 `uid`、`authorization` 或当前环境的对象，优先放在用户态注入层创建。

## 6. 基础设施职责

### 6.1 环境管理

- 目录：`lib/core/env/`
- 关键对象：`Env`、`EnvManager`、`EnvManagerImpl`、`server_data.dart`
- 职责：
  - 解析编译期 `ENV_TYPE`
  - 管理服务器类型与环境类型
  - 基于 TSC 结果和本地缓存确定当前服务区
  - 绑定“登录名 -> 服务器类型”的映射
  - 为上层提供当前 `Env`

### 6.2 网络层

- 目录：`lib/core/network/`
- 关键对象：`DioClient`、`DioClientImpl`、`exception.dart`、`headers.dart`、`log_interceptor.dart`
- 职责：
  - 统一包装 GET/POST/PUT/DELETE/HEAD/下载
  - 将接口响应转换为 `Either<Exception, T>`
  - 处理非零业务码、401、模型解析失败
  - 注入日志拦截器和时间比较逻辑

### 6.3 存储层

- 目录：`lib/core/storage/`
- 关键对象：`DefaultStorage`、`DefaultStorageImpl`
- 职责：
  - 统一封装本地缓存的读写、删除和初始化
  - 作为 LocalDataSource 的底层能力

### 6.4 日志与第三方

- 日志目录：`lib/core/logger/`
- 第三方目录：`lib/core/third_party/`
- 实际模式：
  - Debug 使用 `PrintLogger`
  - Release 使用 `XLogLogger`
  - 第三方 SDK 的启停放在 `ThirdPartyService` 和 APM 初始化链路中

### 6.5 事件与 Toast

- 事件目录：`lib/core/event_bus/`
- Toast 目录：`lib/core/toast/`
- 使用原则：
  - 一次性的全局通知通过 `EventBus`
  - 页面级持续状态通过 BLoC/Cubit
  - 简单提示通过 `Toast`

## 7. 状态管理规则

项目同时使用 BLoC 与 Cubit，但边界明确：

- 使用 BLoC 的情况
  - 需要事件驱动
  - 需要区分初始化、加载、成功、失败等复杂状态
  - 需要全局监听和跨页面联动
  - 代表模块：`AuthBloc`、`ProjectsBloc`、`UserBloc`
- 使用 Cubit 的情况
  - 状态较简单
  - 更适合以方法形式暴露操作
  - 从 ViewModel 风格迁移成本更低
  - 代表模块：`ProjectShareCubit`
- 使用局部 UI state 的情况
  - 只影响单个组件、生命周期短、无业务意义
  - 保留在 Widget 内部的 `setState`

注入层规则：

- 全局状态放在 `BlocInjection`
- 登录态相关状态放在 `UserAboutInjection`
- 页面专属状态由页面自己 `BlocProvider`/`CubitProvider` 提供

## 8. 典型 feature 模板

`features/account/auth/` 是当前最标准的 feature 之一，可作为模板：

```text
features/<domain>/<feature>/
├── bloc/                  # 复杂状态管理
├── cubit/                 # 简单状态管理，可选
├── data_source/           # 本地/远端数据源
├── model/                 # 业务模型与表单对象
├── repository/            # 业务接口与实现
├── service/               # 少量跨层协作的辅助服务，可选
└── view/                  # 页面与局部 widgets
```

推荐使用方式：

- 新增功能优先放入已有业务域，而不是继续扩张 `common/`。
- 仅当多个 feature 共享且没有明显业务归属时，再抽到 `core/` 或 `common/`。
- `service/` 是可选层，只在单独抽出能显著减少复杂度时使用，不能替代 Repository/DataSource。

## 9. 原生桥接规则

- Pigeon 源定义位于 `pigeons/`。
- Flutter 侧生成代码位于 `lib/plugins/`。
- 生成脚本入口是 `script/run_pigeon.sh`。
- iOS/Android 平台侧实现属于宿主代码，不应把平台细节扩散到业务模块。

禁止事项：

- 不手改 `lib/plugins/**`
- 不手改 `*.g.dart`
- 不手改 `*.freezed.dart`
- 非用户明确要求时，不直接修改 `lib/generated/**`

## 10. 当前架构中的敏感区与禁区

以下区域改动时需要额外谨慎：

- `lib/core/env/`
  - 影响服务区选择、环境切换和登录相关请求路由
- `lib/core/network/`
  - 影响全局请求、异常处理和 token 失效行为
- `lib/core/third_party/umeng_const.dart`
  - 影响发布配置和第三方埋点
- `lib/plugins/`、`lib/generated/`
  - 属于生成物或派生物，不应手改
- `ios/`、`android/`
  - 属于宿主平台实现，改动前要确认是否必须同步 Flutter 层桥接声明
