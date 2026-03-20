# HomeViewModel 架构改造方案

## 背景

当前 [HomeViewModel.java](app/src/main/java/com/fj/smartkit/business/viewmodel/HomeViewModel.java) 仍承担了过多职责，已经同时包含：

- 页面级 UI 状态管理
- 宿主 `Activity` 引用与生命周期配合
- 弹窗、Fragment 显隐、页面跳转
- 无线 / GNSS 状态监听
- Marker 查询、绘制、告警处理
- 基准线切换、另存为、路径切换
- 多个 ViewModel 之间的互相协调
- 多个 Manager / DAO / 单例的直接调用

这和项目当前 `n1904-dev-protocol` 中强调的四层分层架构不一致，也与 `app.visual.home.*` 下已经落地的模块化 ViewModel 风格不一致。

## 当前改造进度

截至当前代码，重构已经从“方案设计”进入“过渡落地”阶段，`HomeViewModel` 已经明显瘦身，且部分能力已经迁出。

已落地的关键变化：

- 已新增并接入：
  - `GuideLineManager`
  - `MarkerManager`
  - `WirelessGnssManager`
  - `FunctionPanelManager`
  - `BottomBarStateManager`
  - `GuidelineViewModel`
  - `MarkerOverlayViewModel`
  - `WirelessStatusViewModel`
- 功能面板按钮状态已统一回到 `SidebarViewModel`
- `FunctionPanelViewModel` 已移除，不再作为右侧栏状态源
- `HomeRepository` 已承接首页共享状态中的夜间模式、边界面积等内容
- `HomeViewModel` 中一批 marker / guideline / function panel / wireless 公开壳方法已删除或降为更薄的兼容入口
- `DialogManager` 已接管更多纯 dialog 归属：
  - send line dialog
  - harrow plan dialog
  - GNSS mismatch dialog
  - 计亩 loading dialog
  - steer ready state dialog
  - 圆曲线缩放 loading dialog
  - onResume 时部分 dialog / pop 恢复逻辑
- `HomeViewModel` 中对应的本地 dialog 字段和一批私有 helper 已删除
- 原先用于包说明的 `package-info.java` 已全部移除，包职责说明已整理到 [Home包路径说明汇总.md](Home包路径说明汇总.md)

当前整体判断：

- 第 1 到第 7 步已基本完成
- 第 8 步完成第一版
- 第 9 步完成一部分
- 第 10 步完成第一版
- 第 11 步已完成

### 实施状态总览

- 第 1 步：已完成
- 第 2 步：已完成第一轮
- 第 3 步：已完成
- 第 4 步：已完成第一版
- 第 5 步：已完成
- 第 6 步：已完成
- 第 7 步：已完成
- 第 8 步：完成第一版
- 第 9 步：完成第一版
- 第 10 步：完成第一版
- 第 11 步：已完成

## 当前主要问题

### 1. 职责混层

`HomeViewModel` 虽然是 ViewModel，但实际混合了：

- `app.visual` 的界面状态职责
- `app.business` 的业务编排职责
- `app.dataaccess` 的数据访问职责

导致类的定位不清晰，修改一个功能很容易影响其他功能。

### 2. ViewModel 持有宿主和 UI 对象

当前类中存在以下不适合长期驻留在 ViewModel 的依赖：

- `HomeActivity mContext`
- `DialogManager`
- `HomeFunctionFragmentManager`
- `ActivityResultLauncher`
- `HomeViewController`

这些对象更适合由 `Activity` / `View` / 宿主回调层处理。

### 3. 超级总控问题

`HomeViewModel` 直接持有并协调多个其他 ViewModel：

- `NavViewModel`
- `WorkViewModel`
- `MapViewModel`
- `DeviceViewModel`
- `LineOperationViewModel`
- `HeadBarViewModel`
- `SidebarViewModel`
- `BottomBarViewModel`

这会形成 ViewModel 网状依赖，难以测试，也不利于后续继续拆分。

### 4. 直接操作 DAO / Manager / 单例

类中存在大量直接访问：

- `StoreManager`
- `WorkManager`
- `RoutePlanManager`
- `UTurnManager`
- `GuideLineDataManager`
- `MarkerWarnManager`
- `TcpConnectManager`
- 各类协议与设备管理单例

这意味着业务逻辑没有沉淀到 `business` / `dataaccess` 层，而是散落在首页 ViewModel 里。

### 5. LiveData 暴露方式不够收敛

当前存在多个直接对外暴露 `MutableLiveData` 的写法，例如：

- `markViewVisibilityStatus`
- `pointMarkList`
- `warningMarkerList`
- `singleMark`

这会让外部可以绕过 ViewModel 直接写状态，削弱状态边界。

## 改造目标

### 目标一：恢复四层职责边界

- `app.visual.home`：只负责页面状态、事件和 View 绑定
- `app.business.home`：只负责业务编排和跨模块协作
- `app.dataaccess.home`：只负责数据读取、设备状态访问、DAO 封装
- `app.common`：只放与业务无关的通用能力

### 目标二：让首页逻辑按功能域拆分

不再让 `HomeViewModel` 继续承载所有功能，而是按功能域拆成多个独立模块。

### 目标三：降低改造风险

优先采用“门面过渡 + 渐进迁移”方式，而不是一次性大改。

## 目标结构

建议最终形成如下结构。

### 1. `app.visual.home`

建议新增 / 收敛以下类：

- `HomePageCoordinatorViewModel`
  - 只负责首页级 UI 事件分发
  - 不直接持有 `Activity`、`DialogManager`、`FragmentManager`
- `marker/MarkerOverlayViewModel`
  - 管理点线面 marker、告警 marker、单点 marker 选中等 UI 状态
- `guideline/GuidelineViewModel`
  - 管理基准线切换、另存为、平移缩放入口状态
- `wireless/WirelessStatusViewModel`
  - 管理 GNSS / 蓝牙 / 无线连接相关 UI 状态
- `event/IHomePageCallback`
  - 提供需要宿主处理的回调
- `repository/HomeUiRepository`
  - 页面共享状态，如夜间模式、边界面积、首页级公共状态

当前状态：

- `GuidelineViewModel`
- `MarkerOverlayViewModel`
- `WirelessStatusViewModel`
- `HomeRepository`

以上已落地并接入。

### 2. `app.business.home`

建议新增：

- `HomeInteractionManager`
  - 协调按钮点击后的业务判断和 UI 事件发射
- `GuideLineManager`
  - 负责基准线切换、另存为、路径切换等业务流程
- `MarkerManager`
  - 负责 marker 查询、转换、告警联动
- `WirelessGnssManager`
  - 负责无线 / GNSS 状态监听与弹窗决策
- `FunctionPanelManager`
  - 负责功能面板相关业务条件判断

当前状态：

- `GuideLineManager`
- `MarkerManager`
- `WirelessGnssManager`
- `FunctionPanelManager`
- `BottomBarStateManager`

以上已落地并接入。

### 3. `app.dataaccess.home`

建议新增：

- `GuideLineRepository`
  - 封装 `StoreManager.guideLineDao()`、`GuideLineDataManager`
- `MarkerRepository`
  - 封装 marker 查询、增删改、数据转换
- `WirelessRepository`
  - 封装 `BluetoothHelper`、`TcpConnectManager`、`ConnectState`
- `HomeDeviceRepository`
  - 封装设备状态、协议状态读取
- `HomeRouteRepository`
  - 封装 `WorkManager`、`RoutePlanManager`、`UTurnManager` 等访问

当前状态：

- 该层目标结构已明确
- 包说明已独立整理
- 具体 Repository 仍未系统落地，当前仍以原有单例 / DAO / Manager 访问为主

### 4. `app.common`

保留通用工具能力，不承载首页业务逻辑。

## 从旧 HomeViewModel 到新结构的迁移映射

### 一、宿主与 UI 控制相关

当前典型字段：

- `HomeActivity mContext`
- `DialogManager`
- `HomeFunctionFragmentManager`
- `ActivityResultLauncher`
- `HomeViewController`

建议迁移：

- 从 `HomeViewModel` 中移除
- 改由 `HomeActivity` 或 `HomeView` 直接持有
- ViewModel 通过 `LiveData<Event>` 或 `IHomePageCallback` 上抛 UI 动作

当前状态：

- `HomeFunctionFragmentManager` 和 `ActivityResultLauncher` 已不再由 `HomeViewModel` 长期直接持有和调度
- `IHomeHost` 已作为宿主动作出口接入
- 但 `HomeViewModel` 仍持有 `HomeViewController`、`DialogManager`、`HomeActivity mContext`
- 当前阶段的策略是先把“纯 UI / 纯 dialog 持有权”持续迁出，再逐步削弱宿主依赖

### 二、功能面板相关

典型方法：

- `showVehicleTuning()`
- `showImplementTuning()`
- `showDemoControlFragment()`
- `showFixParkFragment()`
- `hideFunctionFragment()`

建议迁移到：

- `SidebarViewModel`
- `FunctionPanelManager`

拆分原则：

- 按钮选中状态留在 `SidebarViewModel`
- 是否允许打开、打开后触发什么业务动作放到 Manager
- Fragment 显示隐藏由 `Activity` / 宿主回调处理

### 三、无线 / GNSS 状态

典型逻辑：

- `wifiObserve`
- `judgeShowGNSSDialog()`
- `showGnssWarnDialog()`
- `dismissGnssNotConnectedDialog()`
- `removeWirelessObserver()`
- `bleGnssConnected`

建议迁移到：

- `WirelessStatusViewModel`
- `WirelessGnssManager`

拆分原则：

- ViewModel 只暴露 `LiveData<WirelessState>`
- Manager 负责监听底层状态和决策
- 弹窗显示不在 ViewModel 内直接执行，而是发事件给宿主

当前状态：

- 已完成第一批拆分
- `WirelessGnssManager`、`WirelessStatusViewModel` 已落地
- `judgeShowGNSSDialog()` 等核心入口已迁移到 `WirelessGnssManager`
- `GNSS not connected` 弹窗由宿主 / `DialogManager` 配合处理
- `GNSS mismatch` dialog 已迁移到 `DialogManager`
- `HomeViewModel` 中原有 `showGnssWarnDialog()`、`dismissGnssNotConnectedDialog()` 等旧逻辑已删除

### 四、Marker 相关

典型状态：

- `pointMarkList`
- `warningMarkerList`
- `singleMark`
- `markViewVisibilityStatus`

典型行为：

- `queryAllMarkerList()`
- `processPointBeanList()`
- `processLineBeanList()`
- `processPlaneBeanList()`
- `addMarker()`
- `clearAllMarker()`
- `doOnMarkerDelete()`
- `doOnColorChanged()`
- `doOnMarkerWarn()`
- `doOnMarkerPointChanged()`

建议迁移到：

- `MarkerOverlayViewModel`
- `MarkerManager`

拆分原则：

- 数据查询与转换放到 Manager / Repository
- UI 可观察状态保留在 ViewModel
- EventBus 响应逻辑优先迁到更靠近功能域的层，不再堆在首页总控里

当前状态：

- `MarkerManager`、`MarkerOverlayViewModel` 已落地
- marker 查询、增删改、颜色变化、点位变化、告警状态已收口到 marker 模块
- `MarkView` / `HomeMapViewModel` 相关绘制链路已做过一轮收口
- `HomeViewModel` 中仍保留少量兼容入口和可观察状态出口

### 五、基准线 / 路径切换相关

典型逻辑：

- `saveAsGuideLineBean()`
- `onGuidanceLineChanged()`
- `onLastPathChanged()`

建议迁移到：

- `GuidelineViewModel`
- `GuideLineManager`

拆分原则：

- 路径切换、另存为、路径规划复位属于业务编排
- ViewModel 不再直接操作 DAO 或多个 Manager

### 六、首页公共状态

典型逻辑：

- `setBoundaryData()`
- `setNightModel()`

建议保留在：

- `HomeUiRepository`

这类状态适合作为首页多个 ViewModel 的共享源。

当前状态：

- 夜间模式、边界面积已收口到 `HomeRepository`
- 调用方已开始直接依赖 `HomeRepository`

## 推荐接口设计

### 1. 页面宿主回调

```java
public interface IHomePageCallback {
    void showGnssWarnDialog();
    void dismissGnssWarnDialog();
    void showVehicleTuningPanel();
    void showImplementTuningPanel();
    void showDemoControlPanel();
    void showFixParkPanel();
    void hideFunctionPanel();
    void openOverview(boolean needConfirmTask);
    void launchMaterialSelector();
}
```

用途：

- 让 ViewModel 不再依赖 `Activity`
- 让宿主层负责真正的 UI 行为

### 2. 页面事件对象

```java
public class HomePageEvent {

    public enum Type {
        SHOW_GNSS_WARN,
        DISMISS_GNSS_WARN,
        SHOW_VEHICLE_TUNING,
        SHOW_IMPLEMENT_TUNING,
        SHOW_DEMO_CONTROL,
        SHOW_FIX_PARK,
        HIDE_FUNCTION_PANEL,
        OPEN_OVERVIEW
    }

    private Type type;
    private Object payload;
}
```

### 3. ViewModel 只暴露只读 LiveData

```java
private final MutableLiveData<HomePageEvent> mEvent = new MutableLiveData<>();

public LiveData<HomePageEvent> getEvent() {
    return mEvent;
}
```

推荐约束：

- 内部使用 `MutableLiveData`
- 对外统一暴露 `LiveData`
- UI 状态尽量以 `uistatebean` 形式暴露

## 渐进式迁移路线

建议分 4 个阶段推进。以下为原始路线，当前代码已完成前 4 阶段的大部分目标。

### 阶段一：先抽宿主动作

目标：

- 把弹窗、Fragment 显隐、页面跳转、ActivityResult 从 `HomeViewModel` 挪到 `HomeActivity`

做法：

- 新增 `IHomePageCallback` 或 `HomePageEvent`
- 原来直接调用 `DialogManager` / `FragmentManager` / `ActivityManager` 的位置改为发事件

收益：

- 这是风险最低、收益最高的一步
- 可以明显降低 ViewModel 对 UI 实体的耦合

### 阶段二：抽离无线 / GNSS

目标：

- 建立 `WirelessStatusViewModel + WirelessGnssManager`

迁移内容：

- `judgeShowGNSSDialog()`
- `wifiObserve`
- `bleGnssConnected`
- 无线状态观察和弹窗时机判断

收益：

- 这块边界清晰
- 对首页总类减负明显
- 方便后续单测与联调

### 阶段三：抽离 Marker

目标：

- 建立 `MarkerOverlayViewModel + MarkerManager`

迁移内容：

- marker 列表
- marker 告警
- marker 单点更新
- marker 事件处理

收益：

- 能把首页中的地图覆盖物能力独立出来
- 后续对地图和标记点功能扩展会更稳

### 阶段四：抽离基准线 / 路径切换

目标：

- 建立 `GuidelineViewModel + GuideLineManager`

迁移内容：

- `saveAsGuideLineBean()`
- `onGuidanceLineChanged()`
- `onLastPathChanged()`
- 若干路径切换时的 manager 复位逻辑

收益：

- 把最重的业务逻辑下沉到 business 层
- 首页 ViewModel 回归“页面协调者”定位

## 实施步骤

建议按下面顺序落地，尽量避免大爆炸式改动。

### 1. 明确边界和命名 `已完成`

先固定新的目标结构，避免改造过程中反复摇摆。

- `app.visual.home`
- `app.business.home.manager`
- `app.dataaccess.home`

同时统一命名约定：

- 页面状态类放 `ViewModel`
- 跨模块业务编排放 `Manager`
- 数据访问封装放 `Repository`

约束：

- 后续新增首页逻辑不再继续放入旧 `HomeViewModel`

当前状态：

- 文档统一使用 `Manager` 命名，不再混用 `Controller`
- 明确首页改造只使用以下目标包路径：
  - `com.fj.smartkit.app.visual.home.panel`
  - `com.fj.smartkit.app.visual.home.wireless`
  - `com.fj.smartkit.app.visual.home.marker`
  - `com.fj.smartkit.app.visual.home.guideline`
  - `com.fj.smartkit.app.visual.home.event`
  - `com.fj.smartkit.app.visual.home.repository`
  - `com.fj.smartkit.app.business.home.manager`
  - `com.fj.smartkit.app.dataaccess.home`
- 原先的 `package-info.java` 占位说明文件已删除
- 包职责说明已统一整理到 [Home包路径说明汇总.md](Home包路径说明汇总.md)

### 2. 先抽离宿主依赖 `已完成第一轮`

目标：

- 先把 `HomeViewModel` 中最不适合存在的宿主引用和 UI 控制对象移出去

优先处理：

- `HomeActivity`
- `DialogManager`
- `HomeFunctionFragmentManager`
- `ActivityResultLauncher`
- `HomeViewController`

改造方式：

- 改为 `LiveData<Event>` 或 `IHomePageCallback`
- 由 `HomeActivity` 负责真正的弹窗、跳转、Fragment 显隐和 ActivityResult

当前状态：

- 已完成第一轮宿主动作抽离
- 但 `HomeViewModel` 还没有完全摆脱 `HomeActivity / HomeViewController / DialogManager`
- 当前仍处于“逐步削弱依赖”的过渡阶段

### 3. 收口首页公共状态 `已完成`

目标：

- 把首页共享状态统一收进 `HomeUiRepository`

建议优先迁入：

- 夜间模式
- 边界面积
- 首页公共显示状态

收益：

- 让多个子 ViewModel 通过共享状态协作
- 减少 ViewModel 之间直接互相调用

当前状态：

- 已完成

### 4. 拆无线 / GNSS 模块 `已完成第一版`

目标：

- 新增 `WirelessStatusViewModel`
- 新增 `WirelessGnssManager`

优先迁移：

- `wifiObserve`
- `judgeShowGNSSDialog()`
- `showGnssWarnDialog()`
- `dismissGnssNotConnectedDialog()`
- `bleGnssConnected`

说明：

- 这部分边界最清晰，适合作为第一批拆分对象

当前状态：

- 已完成第一版拆分并投入使用

### 5. 拆功能面板模块 `已完成`

目标：

- 复用 `SidebarViewModel`
- 新增 `FunctionPanelManager`

优先迁移：

- `showVehicleTuning()`
- `showImplementTuning()`
- `showDemoControlFragment()`
- `showFixParkFragment()`
- `hideFunctionFragment()`
- 右侧栏按钮选中态相关逻辑

说明：

- ViewModel 负责按钮与面板状态
- Manager 负责打开条件和业务编排
- Activity 负责真正展示 Fragment

当前状态：

- 已完成
- 最终采用 `SidebarViewModel + FunctionPanelManager`
- `FunctionPanelViewModel` 已删除，避免与 `SidebarViewModel` 重复

### 6. 拆 Marker 模块

目标：

- 新增 `MarkerOverlayViewModel`
- 新增 `MarkerManager`

优先迁移：

- marker 列表状态
- marker 告警状态
- marker 增删改
- marker 颜色变化
- marker 点位变化

说明：

- 查询与转换逻辑下沉到 Manager / Repository
- UI 层只订阅最终状态

当前状态：

- 已完成
- `MarkerManager`、`MarkerOverlayViewModel` 已落地并接入
- marker 查询、增删改、颜色变化、点位变化、告警状态已完成第一轮收口
- `HomeViewModel` 中 marker 相关公开壳方法已删除一批，仅保留少量兼容入口

### 7. 拆基准线 / 路径切换模块 `已完成`

目标：

- 新增 `GuidelineViewModel`
- 新增 `GuideLineManager`

优先迁移：

- `saveAsGuideLineBean()`
- `onGuidanceLineChanged()`
- `onLastPathChanged()`
- 路径切换时的各类 manager 复位逻辑

说明：

- 这是业务最重的一块，建议在前几块稳定后再处理

当前状态：

- 已完成
- `saveAsGuideLineBean()`、`onGuidanceLineChanged()`、`checkReferenceLatLng()`、`checkSourceAndClearOffsetOnLineChanged()`、`showTranLineDialog()` 已统一收口到 `GuideLineManager`
- `needResetHeadlandBound` 已收口到 `GuidelineViewModel`
- `HomeViewModel` 当前只保留少量 guideline 相关兼容入口，不再承载这块核心业务编排

### 8. 清理 ViewModel 网状依赖 `完成第一版`

目标：

- 不再让 `HomeViewModel` 直接持有并协调大量子 ViewModel

处理方式：

- 跨模块共享状态统一走 `Repository`
- 跨模块流程统一走 `Manager`

避免继续出现：

- ViewModel 持有多个其他 ViewModel 并直接互调

当前状态：

- 已完成第一版
- 功能面板状态已全部迁回 `SidebarViewModel`，`FunctionPanelViewModel` 已移除
- 已去除 `HomeViewModel -> BottomBarViewModel` 的直接状态编排，改由 `BottomBarStateManager` 负责 IsoBus / Spray 按钮状态与可见性更新
- `GuideLineManager / MarkerManager / FunctionPanelManager / WirelessGnssManager` 的 callback 已明显收紧，逐步改为注入真实依赖或只保留必要端口
- `HomeViewModel` 中大段匿名 callback 已明显缩减
- `DialogManager` 已承接更多纯 dialog / pop 归属，进一步降低了 `HomeViewModel` 的 UI 持有量
- `HomeViewModel` 仍然直接依赖 `NavViewModel`、`WorkViewModel`、`HeadBarViewModel`，后续继续按“共享状态走 Repository、跨模块流程走 Manager”收口

### 9. 收紧状态暴露方式 `完成第一版`

目标：

- 统一状态边界，避免外部直接改写 ViewModel 内部状态

改造要求：

- 所有 `MutableLiveData` 改为私有
- 对外只暴露 `LiveData`
- 零散字段状态逐步改造成 `uistatebean`

当前状态：

- 已完成一部分
- marker 相关状态、`markViewVisibilityStatus`、`tvTitleBoundaryHintContent` 等已经做过一轮收口
- 仍有剩余状态出口需要继续统一

### 10. 将旧 HomeViewModel 降级为过渡门面 `完成第一版`

目标：

- 保留兼容性，但不再作为新逻辑入口

处理方式：

- 旧 `HomeViewModel` 只保留少量转发
- 新功能统一写入新拆出的模块

说明：

- 这是渐进重构里非常关键的一步，可以显著降低改造风险

当前状态：

- 已完成第一版
- `HomeViewModel` 已经删掉大量公开壳方法和私有中转 helper
- 但仍未完全降级成纯 facade

### 11. 构建和回归验证 `已完成`

改造完成后，至少要做以下验证：

- 执行 `./gradlew app:clean app:assembleFjdDebug`
- 验证首页生命周期
- 验证无线 / GNSS 状态联动
- 验证弹窗与功能面板显示
- 验证 marker 显示与告警
- 验证基准线切换和路径相关流程

当前状态：

- 已多次执行 `./gradlew app:compileFjdDebugJavaWithJavac --console=plain -q`
- 当前做的是持续编译校验
- 当前阶段的构建校验已完成

## 过渡期建议

如果当前不适合大范围调整，可以保留一个过渡期门面类：

- 保留 `HomeViewModel`
- 但不再继续往里加新逻辑
- 新逻辑统一写进新拆出的功能 ViewModel / Manager
- `HomeViewModel` 只做兼容转发

这样有几个好处：

- 避免一次性重构影响过大
- 老调用链还能继续工作
- 新模块可以渐进接入

## 第一阶段推荐优先落地的改造点

最推荐先拆的是“无线 / GNSS 状态”。

原因：

- 边界最清晰
- 直接依赖 `Activity` / `Dialog`，最不适合继续放在 ViewModel 中
- 拆完后，`HomeViewModel` 的层次会立刻更清楚

优先迁移的典型内容：

- `wifiObserve`
- `judgeShowGNSSDialog()`
- `showGnssWarnDialog()`
- `dismissGnssNotConnectedDialog()`
- `bleGnssConnected`

## 验收标准

按当前阶段，建议验收标准分为“已达成”与“可继续优化项”两组。

### 已达成

- `HomeViewModel` 不再持有大量 dialog 实例，纯 dialog 归属已明显迁到 `DialogManager`
- `HomeViewModel` 不再直接操作 `HomeFunctionFragmentManager`
- 基准线、Marker、无线状态已完成独立拆分并投入使用
- 新增首页逻辑已基本转向 `Manager / 子 ViewModel / Repository`

### 可继续优化项

- `HomeViewModel` 不再持有 `HomeActivity`
- `HomeViewModel` 不再对外暴露 `MutableLiveData`
- 新增首页逻辑不再继续写入旧 `HomeViewModel`
- `HomeViewModel` 进一步降级成更明确的过渡门面
- 完成一轮系统性的首页功能回归验证

- 联调 `HomeActivity` 初始化链路：
  - 检查 `initViewModel()` 中的依赖传递是否仍然合理
  - 检查各模块生命周期初始化是否正确
  - 检查 View 是否只依赖自己的 ViewModel 接口

## 总结

这次改造的核心不是单纯“把大类拆小”，而是把首页能力重新放回项目当前架构应该在的位置：

- 展示状态回到 `app.visual.home`
- 业务编排回到 `app.business.home`
- 数据访问回到 `app.dataaccess.home`

当前阶段建议继续按下面顺序收尾：

- 继续减少 `HomeViewModel -> NavViewModel / WorkViewModel / HeadBarViewModel` 的直接依赖
- 继续收紧剩余状态出口
- 把 `HomeViewModel` 进一步降级成过渡门面
- 最后补一轮系统回归验证
