# Home 包路径说明汇总

## `com.fj.smartkit.app.business.home.manager`

Home 首页业务编排层。

职责说明：
- 该包只放跨模块流程编排类，统一使用 `Manager` 命名，例如 `HomeInteractionManager`、`WirelessGnssManager`、`MarkerManager`、`GuideLineManager`、`FunctionPanelManager`
- 不直接承载 `View` 组件
- 不直接作为页面状态源
- 负责协调多个 `Repository` / 单例能力，并向 `ViewModel` 提供可消费结果

## `com.fj.smartkit.app.dataaccess.home`

Home 首页数据访问层。

职责说明：
- 该包只放首页域的数据访问封装，统一使用 `Repository` 命名，例如 `GuideLineRepository`、`MarkerRepository`、`WirelessRepository`、`HomeDeviceRepository`、`HomeRouteRepository`
- 封装 `DAO`、协议状态、设备状态、单例管理器读取
- 不直接处理页面事件
- 不直接依赖 `ViewModel` 或 `View`

## `com.fj.smartkit.app.visual.home.event`

Home 首页展示层事件定义。

职责说明：
- 该包只放页面事件、回调接口等展示层契约，例如 `IHomePageCallback`、`HomePageEvent`

## `com.fj.smartkit.app.visual.home.guideline`

Home 首页展示层中的基准线相关模块。

职责说明：
- 该包只放基准线相关 `ViewModel`、`UIState` 等展示层对象，例如 `GuidelineViewModel`

## `com.fj.smartkit.app.visual.home.marker`

Home 首页展示层中的 Marker 覆盖物模块。

职责说明：
- 该包只放 marker 相关 `ViewModel`、`UIState` 等展示层对象，例如 `MarkerOverlayViewModel`

## `com.fj.smartkit.app.visual.home.panel`

Home 首页展示层中的功能面板模块。

职责说明：
- 该包预留给功能面板相关 `View`、`UIState` 等展示层对象

## `com.fj.smartkit.app.visual.home.repository`

Home 首页展示层共享状态仓库。

职责说明：
- 该包只放展示层共享 `Repository`，例如 `HomeUiRepository`
- 用于多个首页 `ViewModel` 之间共享页面状态
- 不直接承担底层数据访问职责

## `com.fj.smartkit.app.visual.home.wireless`

Home 首页展示层中的无线 / GNSS 模块。

职责说明：
- 该包只放无线状态相关 `ViewModel`、`UIState` 等展示层对象，例如 `WirelessStatusViewModel`
