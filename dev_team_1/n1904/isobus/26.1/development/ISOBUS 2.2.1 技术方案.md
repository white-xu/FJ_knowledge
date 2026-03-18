# ISOBUS 2.2.1 TC多通道与面板缩放技术方案

## 1. 文档目的

- 基于《ISOBUS 2.2.1 需求文档》与《ISOBUS功能定义文档》，沉淀本轮需求的技术落地方案。
- 方案覆盖 `isobustc` 与 `isobusui` 两个模块的职责拆分、数据流、状态约束、改造点与测试口径。
- 本文档仅保留当前确认后的最终方案口径。

## 2. 本轮范围

本轮需求包含 4 个点：

1. 多 TC 场景下新增机具切换按钮。
2. 过滤空的 TC 对象池。
3. TC 面板增加缩放按钮，支持展开/收起。
4. 多通道/多料箱处方图设置。

不在本轮范围：

- 切换中加载态、切换失败、权限异常等异常分支。
- 历史通道口径、优先通道规则、大小屏规则的重写。
- 虚拟机具现有业务语义调整。
- 收起态的视觉稿、按钮位置等纯设计细节。
- 大小屏阈值参数本身的管理与维护。
- 处方图管理页的整体交互重做，以及多份处方图同时叠加展示的视觉方案。

## 3. 现状理解

### 3.1 isobusui 现状

- `TCViewManager` 是 UI 层 TC 能力统一入口，负责根据机具类型绑定 `ISOBUSTCMode` 或 `VirtualTCMode`。
- `IsobusTcPanel` 是当前真实 ISOBUS 机具的 TC 面板实现。
- 当前面板已具备：
  - 自动/手动模式切换。
  - 单通道 / ALL 视图切换。
  - 区段视图 / 速率视图切换。
  - 优先通道默认选中。
- 当前“多通道”是单个 TC 内部的 channel/boom 维度，不是“多 TC 对象池”维度。
- 当前 `rv_tc_channel` 的 tab 语义是“ALL + 通道列表”，数据来源于 `ImplementStatusManager` 中当前选中机具的 `channelEntityList`。
- 当前布局 `layout_isobus_tc_panel.xml` 没有面板缩放入口，也没有“多 TC 切换”独立区域。
- `PrescriptionActivity` 当前只围绕单个 `previewBean + geoInfo` 提交处方图，提交后通过 `TCViewManager.setGeoParam(...)` 写入单个 `GeoParamInfo`。
- `PrescriptionDataManager` 当前只缓存一个全局 `IGeoInfo`，地图色阶与地图处方图展示也默认只有一份处方图。
- `OverviewActivity` 已经可以从 `ImplementStatusManager.getMaterialBinMap()` 读取 `channel -> materialBinList`，说明通道和料箱基础数据已存在，但尚未进入处方图设置链路。

### 3.2 isobustc 现状

- `ISOBUSTCMode` 的 channel/section 数据直接来自 `TCObjectPoolManager`：
  - `getBoomDetList()` 作为 channel 列表。
  - `getBoomMap()` 作为 channel -> section 列表。
- `ISOBUSTCMode.initBoom()` 会基于当前对象池生成 `mChannelList`、`mSectionModelMap`、`mChannelRateList`。
- `ImplementStatusManager` 保存“当前选中机具”的配置态，包括：
  - `channelEntityList`
  - `sectionEntityMap`
  - `materialBinMap`
  - priority channel / priority boom 规则
- 当前架构默认“同时只消费一个 TC 对象池的展示态”，缺少多 TC 有效对象池集合、当前激活 TC 索引、空 TC 过滤结果等能力。
- `WorkJiMuManager.getOrCreateChannelNode()` 当前创建 channel node 后，会直接构造一个新的 `GrdGeo` 并调用 `channelNode.setGeo(grdGeo)`，默认一个通道只挂一份处方图。
- `WorkJiMuManager.changeGeo()` 当前从 `TCViewManager.getGeoParamInfo()` 读取单个 `GeoParamInfo`，再把同一个 `grdGeo` 广播给所有 channel node。
- `WorkJiMuManager.checkOverlapParams()` 当前也只读取单个 `GeoParamInfo.defaultRate / rateLatencyTime / leavingTreatmentType`，没有区分 channel 与 bin 维度。

### 3.3 已确认业务前提

- 当前多 TC 仅支持 `2` 个非空 TC。
- 多 TC 场景来自“机具库机具列表”中连续应用两个 TC Client 对应的机具文件。
- 机具信息当前由 `IsoBusToolEntity` 记录，其中 `ecuUniqueLabel` 来自 `DeviceObject.getUniqueLabel()`。
- 外部项目存在 `ToolBean`，通过其 `id` 与 `IsoBusToolEntity.toolID` 建立关联。
- 外部项目可以拿到当前选中的 `ToolBean` 列表，再映射得到对应的 `IsoBusToolEntity` 列表。
- 多 TC 的编号不是对象池自带编号，而是外部项目里机具文件的应用顺序号：先应用为 `1`，后应用为 `2`。
- 编号为 `1` 的机具为首要机具，其优先通道为该机具工作组的优先通道。
- 优先 TC 的判定依赖外部项目的 `ToolBean -> IsoBusToolEntity(toolID)` 顺序。

### 3.4 当前问题

1. 真实多 TC 接入时，UI 仍按单一对象池建模，无法在不同机具文件之间切换展示。
2. 空 TC 若完成接入，可能占用展示位并干扰多 TC 数量判断。
3. TC 面板只有一种展开态，不能满足收起后弱展示、展开后强交互的需求。
4. 现有空 TC 不能仅依据“是否有对象”判断，因为有些机具虽然会上报 `DET type = 2/4` 等对象和 DDI 状态，但仍不具备完整 TC 控制能力。
5. 当前处方图配置链路是“单处方图 -> 单 `GeoParamInfo` -> 广播到所有 channel”，无法支撑多通道分别配置不同处方图。
6. 当前单通道多料箱虽然已有 `materialBinMap` 和 `binId` 基础数据，但处方图状态没有 `binId` 维度，无法做到一个通道下多个料箱各自绑定不同 `GrdGeo`。
7. `getOrCreateChannelNode()` 每次都会重新执行 `channelNode.setGeo(new GrdGeo())`，如果不调整初始化语义，后续多料箱处方图容易在节点重建时被覆盖。

## 4. 总体设计原则

### 4.1 分层原则

- `isobustc` 负责“对象池有效性判定、当前激活 TC 数据集切换、底层对象池状态同步”。
- `isobusui` 负责“按钮显隐、面板缩放、当前展示态切换、交互约束”。
- `ImplementStatusManager` 继续负责“当前激活机具配置态”的缓存与派发，不承担对象池解析逻辑。
- `PrescriptionDataManager` / `TCViewManager` 负责维护 `channel/bin -> GeoParamInfo` 的绑定关系，不直接操作 JITC 节点树。
- `WorkJiMuManager` 负责把处方图绑定关系下沉到 `IPointPartitionTreeNode`，并在 root 重建、通道重建后重新回放。
- 多 TC 的顺序、编号和首要机具判定依赖外部项目当前选中的 `ToolBean` 列表顺序，ISOBUS 库只消费结果。

### 4.2 兼容原则

- 单 TC 场景行为保持不变。
- 虚拟机具路径保持原逻辑，不纳入多 TC 切换。
- 优先通道、ALL 逻辑、区段/速率逻辑尽量复用现有实现。
- 当前多 TC 能力按“最多 2 个有效 TC”设计，先满足现网场景，不额外为 N 路 TC 做抽象优化。
- 单通道单料箱场景继续兼容现有单 `GeoParamInfo` 语义，旧 `setGeo(grdGeo)` 保留并内部兼容到默认 bin。
- 单通道多料箱优先采用“同一 channel node 下按 `binId` 维护多份 `GrdGeo`”的实现，不复制虚拟 channel node，避免影响现有 `boomId`、section、重叠率与上报逻辑。

### 4.3 状态原则

- “当前激活 TC” 与 “当前展示 channel” 必须分层管理，禁止混用。
- 算法通道主键继续沿用 `ChannelEntity.boomId`；料箱主键沿用 `MaterialBin.binId`，两者不能混成一个 id。
- “当前激活 TC”“当前选中 channel”“当前选中 bin”必须三层解耦。
- 面板缩放只影响展示能力，不改变当前激活 TC，也不改变当前选中通道。
- 收起态不允许切换 TC，也不允许切换 channel；展开态恢复完整交互。
- TC 编号与优先级必须稳定，不能因对象池重载而交换顺序，除非外部项目重建了 `ToolBean` 选中顺序。

## 5. 核心方案

## 5.1 空 TC 过滤

### 5.1.1 定义

空 TC：对象池解析完成后，虽然可能存在部分设备元素对象或 DDI 上报能力，但不包含完整的 TC 控制结构，不能形成可展示、可控制的 channel-section 面板。

本轮判定口径：

- `boom/channel` 数量为 0，判空。
- 存在 channel，但所有 channel 下 section 总数为 0，判空。
- 仅存在用于状态上报的对象池残缺结构，不存在完整控制链路，判空。
- 仅出现 `DET type = 2`、`DET type = 4` 这类对象，且未形成完整 channel-section 关系，不视为有效 TC。

### 5.1.2 落点

空 TC 过滤在 `isobustc` 的对象池管理层落地。

原因：

- 空 TC 属于对象池语义，不是界面规则。
- 多 TC 数量、默认激活 TC、切换按钮显隐都依赖同一口径。
- `DET type = 2/4` 这类结构识别需要结合对象池解析结果，放在 `isobustc` 更合理。

### 5.1.3 设计方案

在 `TCObjectPoolManager` 或其配套管理层补充以下能力：

- 获取当前总线中所有已解析 TC 对象池。
- 过滤得到当前有效 TC 对象池集合。
- 按外部项目传入的 `ToolBean -> IsoBusToolEntity(toolID)` 顺序，匹配出当前有效 TC 的展示顺序 `1/2`。
- 提供当前激活 TC 的切换能力。

建议接口：

```java
List<DeviceObject> getValidTcDeviceObjects();
DeviceObject getCurrentActiveTcDeviceObject();
void switchActiveTc(String uniqueLabel);
boolean isEmptyTc(DeviceObject deviceObject);
void syncAppliedToolOrder(List<IsoBusToolEntity> appliedToolList);
```

说明：

- `syncAppliedToolOrder(...)` 的输入顺序直接来自外部项目当前选中的 `ToolBean` 列表映射结果。
- ISOBUS 库只保存“当前应用顺序结果”，不负责生成该顺序。

### 5.1.4 生效时机

- TC 对象池同步完成时。
- 对象池重载时。
- 机具切换 / ECU 重连时。
- 外部项目重新应用机具文件时。

## 5.2 多 TC 机具切换

### 5.2.1 UI 语义

- 切换按钮是“TC 维度”的切换，不是“channel 维度”的切换。
- 展示名称以 `IsoBusToolEntity.ecuUniqueLabel` 为基础标识来源。
- 按钮主编号按外部项目中的机具文件应用顺序生成，仅支持 `1`、`2`。
- 编号 `1` 表示首要机具，编号 `2` 表示次机具。
- 如需展示辅助文案，可采用“编号 + ecuUniqueLabel”组合，但技术方案不限定最终视觉表现。
- 展示位置建议放在现有 channel tab 区域之上或左侧独立区域，避免与 channel/ALL 语义混淆。

### 5.2.2 显示规则

- 先过滤空 TC。
- 有效 TC 数量 `<= 1`：不显示 TC 切换按钮。
- 有效 TC 数量 `= 2`：显示两个切换按钮。
- 收起态：不显示 TC 切换按钮。
- 展开态：按当前有效 TC 列表展示。

### 5.2.3 默认选中规则

- 默认激活编号 `1` 的首要机具。
- 编号 `1` 的 TC 即优先 TC。
- 优先 TC 的优先通道，沿用该机具工作组现有优先通道规则。
- 若仅剩 1 个有效 TC，则该 TC 自动成为当前激活 TC。

### 5.2.4 切换行为

点击 TC 切换按钮后：

1. 更新当前激活 TC。
2. `ImplementStatusManager` 刷新对应机具配置态。
3. `ISOBUSTCMode` 重建当前 `mChannelList`、`mSectionModelMap`、`mChannelRateList`。
4. `IsobusTcPanel` 刷新 channel tab、section 视图、rate 视图。
5. 当前 channel 默认回到新 TC 的优先通道。
6. TC 编号 `1/2` 保持不变，不因切换而重排。

本轮不处理：

- 切换中 loading。
- 切换失败回退。
- 权限或激活异常。

## 5.3 TC 面板缩放

### 5.3.1 状态定义

新增两态：

- `EXPANDED`：当前默认态，保留现有完整能力。
- `COLLAPSED`：收起态，只保留最小必要信息展示。

### 5.3.2 展开态能力

- 显示 TC 切换按钮。
- 显示 channel tab（含 ALL）。
- 允许切换 channel。
- 保留区段/速率现有交互。

### 5.3.3 收起态能力

- 不显示 TC 切换按钮。
- 不显示 channel tab。
- 不允许切换 channel。
- 展示当前通道的区段状态与速率摘要。
- 如果当前是 `ALL`，则降级展示优先通道。
- 虚拟机具或无料箱 ISOBUS 机具隐藏速率区。

### 5.3.4 收起态展示规则

- 区段状态：
  - 展示当前通道所有区段。
  - 状态包含开 / 关 / 过渡 / 禁用。
  - 小于 `6` 个区段时，自适应拉宽。
  - 超过 `6` 个后进入最小区段宽度策略。
  - “最小区段宽度下最多展示多少个区段”统一读取外部配置 `CommonConfig.sMaxSectionCountWithMinSectionWidth`。
  - 当前大屏 `24`、其他设备 `17` 的差异属于外部配置结果，不在 ISOBUS 库内单独判断。
  - 超过配置阈值后，区段使用固定宽度，并支持左右滑动显示。
- 速率：
  - 展示目标速率、实时速率。
  - 无料箱或虚拟机具不展示。

### 5.3.5 切换保持规则

- 展开/收起前后保持“当前激活 TC”不变。
- 展开/收起前后保持“当前单通道索引”不变。
- 若收起前处于 `ALL`，收起态展示优先通道；重新展开后恢复原 tab 选中状态。

建议引入两个状态：

- `selectedChannelTabIndex`：真实 UI tab 选中项，可为 ALL。
- `collapsedDisplayChannelIndex`：收起态用于渲染的通道索引，固定取优先通道或当前单通道。

## 5.4 多通道/多料箱处方图设置

### 5.4.1 设计目标

- 多通道机具下，每个 channel 都可以独立绑定自己的处方图、默认速率和处方参数。
- 单通道多料箱机具下，同一个 channel 可以按 `binId` 绑定多份 `GrdGeo`，支持一个通道下多个料箱分别使用不同处方图。
- 算法侧、APP 侧、机具 ECU 侧都必须以同一组 `channelId + binId` 绑定关系识别处方图与速率，避免串料箱或串通道。

### 5.4.2 实现口径

- 需求文档中的“单通道多料箱转换成多通道结构”，本方案解释为“逻辑多通道化”：
  - UI 与配置态按 `channelId + binId` 拆分独立绑定关系。
  - JITC 根节点仍保留真实 channel 树，不复制虚拟 `channelNode` 和 section 子树。
  - 真正的多料箱能力通过 `channelNode.setGeo(binId, grdGeo)` 落到通道节点内部。
- 这样可以复用当前 `boomId` 对应的 section/重叠率/速率通道口径，减少对现有 TC 数据结构的破坏。

### 5.4.3 状态模型

建议新增通道/料箱维度的处方图绑定模型：

```java
class ChannelBinGeoBinding {
    int channelId;              // 沿用 ChannelEntity.boomId
    long binId;                 // 沿用 MaterialBin.binId
    long prescriptionId;
    GrdGeo grdGeo;
    double defaultRate;
    long rateLatencyTime;
    int leavingTreatmentType;
    boolean selected;
}
```

建议缓存结构：

```java
Map<Integer, Map<Long, ChannelBinGeoBinding>> channelBinGeoBindingMap;
```

说明：

- 单通道单料箱：`channelId` 下只存在一个 bin 绑定，可继续兼容旧逻辑。
- 多通道单料箱：每个 channel 下各有一个 bin 绑定。
- 单通道多料箱：同一个 `channelId` 下存在多个 `binId` 绑定。
- 后续若算法层需要缓存比较，可按 `(channelId, binId, prescriptionId)` 构造 key，而不是继续复用单个 `mGeoParamInfo`。

### 5.4.4 核心改造

1. 处方图选择态从“全局单处方图”升级为“按 channel/bin 绑定处方图”。
2. `TCViewManager` 不再只保存一个 `GeoParamInfo`，而是保存当前激活 TC 下所有 channel/bin 的绑定关系。
3. `WorkJiMuManager.changeGeo()` 不再把同一个 `grdGeo` 广播到所有通道，而是按 `channelId -> binId -> grdGeo` 精确下发。
4. `WorkJiMuManager.getOrCreateChannelNode()` 只负责确保 channel node 存在，并初始化多 bin geo 容器；不能每次重建时覆盖已有 bin 绑定。
5. `checkOverlapParams()` 与 `changeOverlapParams()` 需要从单个 `GeoParamInfo` 读取，升级为按 `channelId + binId` 解析 `defaultRate / rateLatencyTime / leavingTreatmentType`。

### 5.4.5 接口建议

建议在 `IPointPartitionTreeNode` 增加重载接口：

```java
void setGeo(GrdGeo grdGeo);
void setGeo(long binId, GrdGeo grdGeo);
GrdGeo getGeo();
GrdGeo getGeo(long binId);
void clearGeo(long binId);
```

建议在 `TCViewManager` 增加通道/料箱维度接口：

```java
void setGeoParam(int channelId, long binId, long prescriptionId,
        double defaultRate, long rateLatencyTime, int leavingTreatmentType, GrdGeo grdGeo);
ChannelBinGeoBinding getGeoParamInfo(int channelId, long binId);
Map<Integer, Map<Long, ChannelBinGeoBinding>> getAllGeoParamInfo();
boolean isSameGeo(int channelId, long binId, long prescriptionId);
```

兼容策略：

- 旧 `setGeoParam(...)`、`setGeo(grdGeo)`、`getGeoParamInfo()` 可以先保留，内部转调到默认 bin。
- 默认 bin 可直接使用真实 `binId`；若底层未返回料箱 id，再用内部常量兜底，但不建议作为长期方案。

### 5.4.6 生效与回放时机

- 用户在处方图设置页确认某个 channel/bin 的处方图时，立即更新绑定关系并下发到算法树。
- 当前激活 TC 切换时，只回放当前激活 TC 对应的 channel/bin 绑定关系。
- 对象池重建、JITC root 重置、channel 节点重建时，需要重新遍历绑定关系回放 `setGeo(binId, grdGeo)`。
- 某个 bin 解绑处方图或处方图被删除时，需要清理对应 bin 的 geo，而不是清空整个 channel。

## 6. 模块改造设计

## 6.1 isobustc 改造

### 6.1.1 对象池管理层

新增能力：

- 多 TC 对象池列表管理。
- 空 TC 判定与过滤。
- 当前激活 TC 切换。
- 对外派发“有效 TC 列表变化”和“当前激活 TC 变化”事件。
- 接收外部项目传入的机具应用顺序，并据此确定当前优先 TC。

建议接口：

```java
List<DeviceObject> getValidTcDeviceObjects();
DeviceObject getCurrentActiveTcDeviceObject();
void switchActiveTc(String uniqueLabel);
boolean isEmptyTc(DeviceObject deviceObject);
void syncAppliedToolOrder(List<IsoBusToolEntity> appliedToolList);
int getAppliedToolOrder(String uniqueLabel);
```

说明：

- `appliedToolList` 的顺序由外部项目当前选中的 `ToolBean` 列表决定。
- `IsoBusToolEntity.toolID` 用于和外部 `ToolBean.id` 建立关联。

### 6.1.2 ImplementStatusManager

新增或调整职责：

- 支持基于“当前激活 TC”刷新配置态，而不是默认全局唯一 TC。
- 保持 `IsoBusToolEntity.ecuUniqueLabel` 与当前对象池 `uniqueLabel` 的稳定映射。
- 对外暴露：
  - 当前激活 TC 标识
  - 当前有效 TC 数量
  - 当前激活 TC 的 `ecuUniqueLabel`
  - 当前激活 TC 的外部应用顺序 `1/2`
  - 当前激活 TC 是否首要机具

### 6.1.3 ISOBUSTCMode

改造重点：

- `initBoom()` 由“读默认对象池”改为“读当前激活 TC 对象池”。
- 监听对象池同步完成后，先判断有效 TC 列表，再刷新当前面板。
- 切换激活 TC 后，重建面板数据。
- 当前只支持 2 路有效 TC，不做通用多路分页或滚动切换方案。

伪流程：

```text
对象池同步完成
-> 过滤空 TC
-> 获取当前有效 TC 集合
-> 读取外部项目已同步的 appliedToolList 顺序
-> 匹配出当前有效 TC 的顺序(1/2)
-> 选中顺序 = 1 的 activeTc
-> initBoom(activeTc)
-> updateAllChannelsRate()
-> panel.updateView()
```

## 6.2 isobusui 改造

### 6.2.1 TCViewManager

新增职责：

- 持有当前面板展示态 `EXPANDED/COLLAPSED`。
- 持有当前激活 TC 标识。
- 提供 TC 切换与面板缩放统一入口。
- 向 UI 暴露“编号 1/2 + ecuUniqueLabel”对应的按钮数据。

建议新增方法：

```java
List<TcSwitchItem> getValidTcSwitchItems();
void switchTc(String uniqueLabel);
void setPanelDisplayMode(int mode);
boolean isPanelCollapsed();
```

### 6.2.2 IsobusTcPanel

改造重点：

- 新增顶部“TC 切换按钮组”。
- 新增缩放按钮。
- 调整 `updateShowLayout()`，接入 expanded/collapsed 两态。
- 收起态下禁用：
  - TC 切换
  - channel 切换
  - ALL 视图
- 扩展 `selectPriorityChannel()` / `updateChannelSelection()`，兼容收起态展示逻辑。

建议拆分渲染方法：

- `updateExpandedLayout()`
- `updateCollapsedLayout()`
- `updateTcSwitchBar()`
- `resolveCollapsedDisplayChannel()`

### 6.2.3 布局层

`layout_isobus_tc_panel.xml` 建议调整：

- 顶部增加 `rv_tc_switch` 或 `Flexbox/LinearLayout` 容器用于多 TC 切换。
- 右上角或右侧控制区增加缩放按钮。
- 中部区段容器增加收起态尺寸与滚动约束。
- 尽量复用现有 `rv_sections`，避免收起态另造一套 section 组件。
- 具体视觉布局不在本方案强约束，只要求满足状态显隐与交互禁用规则。

### 6.2.4 适配器与展示模型

新增展示模型：

```java
class TcSwitchItem {
    String uniqueLabel;
    String ecuUniqueLabel;
    int displayOrder;
    boolean isPrimaryTc;
    boolean selected;
}
```

说明：

- `displayOrder` 直接对应按钮编号 `1/2`，来源于外部项目的 `ToolBean` 选中顺序。
- `isPrimaryTc` 用于标记首要机具。
- 可复用 `TcChannelNameAdapter` 的选中样式逻辑，但建议独立适配器，避免“TC 切换”和“channel 切换”共用一个数据结构导致语义耦合。

## 6.3 多通道/多料箱处方图改造

### 6.3.1 PrescriptionActivity / PrescriptionDataManager

改造重点：

- `PrescriptionActivity.doSubmitPrescription()` 由“提交当前全局处方图”改为“提交当前 `channelId + binId` 对应的处方图”。
- `PrescriptionDataManager` 由单 `geoInfo` 缓存升级为“当前编辑上下文 + 当前预览 geoInfo + 全量绑定关系”。
- 地图层如果本轮仍只允许展示一份处方图，则默认展示当前正在编辑或预览的 `channel/bin` 处方图，不要求同时叠加所有 bin 的地图渲染。

建议新增上下文字段：

```java
int currentEditingChannelId;
long currentEditingBinId;
Map<Integer, Map<Long, IGeoInfo>> channelBinGeoInfoMap;
```

### 6.3.2 TCViewManager / ImplementStatusManager

改造重点：

- `TCViewManager` 的单 `GeoParamInfo` 缓存升级为 `channel/bin` 维度缓存。
- `TCViewManager.isSameGeo(...)` 从“只比较处方图 id”升级为“比较指定 `channelId + binId` 下的处方图是否变化”。
- `ImplementStatusManager` 继续提供 `materialBinMap`，并补充“channel 默认 bin / 当前选中 bin”的解析能力，供 `WorkJiMuManager` 和设置页复用。

建议新增方法：

```java
List<MaterialBin> getMaterialBinsByChannel(int channelId);
long getDefaultBinId(int channelId);
long getCurrentSelectedBinId(int channelId);
Map<Integer, Map<Long, ChannelBinGeoBinding>> getAllGeoParamInfo();
```

### 6.3.3 WorkJiMuManager / IPointPartitionTreeNode

改造重点：

- `getOrCreateChannelNode()`：
  - 保留当前 channel node 创建逻辑。
  - 不再无条件覆盖 `channelNode.setGeo(new GrdGeo())`。
  - channel node 首次创建时只做多 bin geo 容器初始化。
- `changeGeo()`：
  - 输入从单个 `GeoParamInfo` 升级为当前激活 TC 的全量 `channel/bin` 绑定集合。
  - 逐个 channelNode 调用 `setGeo(binId, grdGeo)`。
  - 需要支持“只更新某个 bin”“清除某个 bin”“root 重建后全量回放”三种模式。
- `geoParamInfoEquals(...)`：
  - 由单对象比较升级为 channel/bin 粒度的比较，或直接改成版本号/hash 比较。
- `checkOverlapParams()`：
  - 当前通过 `getChannelMaterialBean(channelEntity)` 只取一个料箱，不足以覆盖多 bin 场景。
  - 后续应按当前绑定的 `binId` 读取 `defaultRate / rateLatencyTime / leavingTreatmentType`。

### 6.3.4 关键方法清单

- `app/src/main/java/com/fj/smartkit/manager/jimu/WorkJiMuManager.java`
  - `getOrCreateChannelNode(...)`
  - `changeGeo(...)`
  - `checkOverlapParams()`
  - `checkOverlapParams(int boomId, ...)`
  - `getGeoParamInfo()`
  - `geoParamInfoEquals(...)`
- `app/src/main/java/com/fj/smartkit/ui/activity/setting/PrescriptionActivity.java`
  - `doSubmitPrescription()`
- `app/src/main/java/com/fj/smartkit/production/field/manager/PrescriptionDataManager.java`
  - `setGeoInfo(...)`
  - `getGeoInfo()`
- 外部依赖：
  - `TCViewManager`
  - `IPointPartitionTreeNode`
  - `ImplementStatusManager`

## 7. 关键状态流转

## 7.1 对象池同步完成

```text
isobustc 对象池同步完成
-> 计算当前总线中的有效 TC 集合
-> 过滤空 TC（排除仅含 DET type=2/4 等不完整对象池）
-> 读取外部项目已同步的 ToolBean -> IsoBusToolEntity(toolID) 顺序
-> 匹配出当前有效 TC 的显示顺序 1/2
-> 选定顺序=1 的 activeTc
-> 刷新 ImplementStatusManager 当前机具配置
-> ISOBUSTCMode.initBoom(activeTc)
-> IsobusTcPanel.updateView()
-> UI 根据 validTcCount 决定是否显示切换按钮
```

## 7.2 切换 TC

```text
用户点击 TC 切换按钮
-> TCViewManager.switchTc(uniqueLabel)
-> isobustc 切换 activeTc
-> ImplementStatusManager.refreshIsobusToolParam()
-> ISOBUSTCMode 重建 channel/section/rate 数据
-> IsobusTcPanel 默认选中新 TC 的优先通道
-> 刷新区段与速率展示
-> displayOrder(1/2) 不变
```

## 7.3 缩放切换

```text
用户点击缩放按钮
-> TCViewManager 更新 panelDisplayMode
-> IsobusTcPanel.updateShowLayout()
-> collapsed:
   - 隐藏 TC 切换
   - 隐藏 channel tab
   - 如果当前是 ALL，则展示优先通道
   - 区段阈值读取 CommonConfig.sMaxSectionCountWithMinSectionWidth
-> expanded:
   - 恢复原 channel tab 选中态
   - 恢复 TC 切换能力
```

## 7.4 处方图设置与算法回放

```text
用户在处方图页选择 channel/bin 并点击确认
-> PrescriptionActivity 带着 channelId + binId 提交 previewBean + geoInfo
-> TCViewManager 更新 channelBinGeoBindingMap
-> WorkJiMuManager.resetGeoInfo()
-> WorkJiMuManager.changeGeo(...)
-> 遍历当前激活 TC 的 channel/bin 绑定关系
-> getOrCreateChannelNode(channelId)
-> channelNode.setGeo(binId, grdGeo)
-> checkOverlapParams(channelId, binId 对应参数)
-> 后续算法按 channelId + binId 输出/消费速率

对象池重建或 channelNode 重建
-> 重新创建 root/channelNode
-> 从 TCViewManager 读取当前激活 TC 的 channelBinGeoBindingMap
-> 逐个回放 setGeo(binId, grdGeo)
```

## 8. 兼容性与风险

### 8.1 兼容点

- 单 TC 场景必须不感知本次改造。
- 虚拟机具不接入多 TC 切换，只接入面板缩放能力。
- 现有 `ALL + channel` 逻辑保留，不与“多 TC 切换”复用同一列表。
- 区段阈值配置继续由外部 `CommonConfig` 提供，ISOBUS 库只消费结果。
- TC 顺序规则继续留在外部项目，ISOBUS 库不额外维护平行业务模型。
- 单通道单料箱继续兼容当前处方图设置方式，不要求业务层一次性迁移全部调用点。
- 当前 `OverviewActivity` 已有的 `materialBinMap`、`binId` 结构可直接复用，不需要为多料箱重新定义一套料箱模型。

### 8.2 风险点

1. 当前 `ImplementStatusManager` 默认围绕“当前单机具配置”建模，若 `ecuUniqueLabel` 与对象池 `uniqueLabel` 映射不稳定，切换后可能出现配置态串用。
2. `ISOBUSTCMode` 当前大量逻辑默认直接读 `TCObjectPoolManager` 单实例数据，需要确认对象池是否已具备多实例切换基础。
3. 空 TC 判定若只看 DET 数量会误伤实际存在 DDI 上报但不具备完整控制结构的对象池，必须按完整 channel-section 结构识别。
4. 收起态展示优先通道时，如果当前处于 ALL，存在“展示通道”与“真实 tab 选中项”不一致，需要单独状态管理，不能直接复用 `mChannelTabIndex`。
5. 当前 `updateChannelNames()` 使用 `ImplementStatusManager.getChannelEntityList()`，若切换 TC 后配置态刷新晚于面板刷新，可能出现 tab 数量和 section 数量不一致。
6. 当前方案依赖外部项目及时同步 `ToolBean -> IsoBusToolEntity(toolID)` 顺序；若外部顺序未先同步，库内无法正确判定优先 TC。
7. 当前方案按最多 2 个有效 TC 设计，若后续出现 3 个及以上有效 TC，需要重新评估按钮容器与状态模型。
8. 当前手头的多个有效模拟器或机具 VCU 对象池均为有效对象池，缺少真实“无效 TC / 空 TC”样本，空 TC 过滤规则当前主要基于对象池结构分析，缺少实机回归验证。
9. `PrescriptionDataManager`、`TCViewManager` 当前都是单实例单状态缓存，若直接堆叠多 channel/bin 数据而不做上下文拆分，容易出现预览态与生效态串用。
10. `WorkJiMuManager.getOrCreateChannelNode()` 当前会在通道重建时重新设置空 `GrdGeo`，若 SDK 没有增量接口，root 重建后可能丢失已绑定的 bin 处方图。
11. `checkOverlapParams()` 目前只按单料箱读取处方参数，若默认速率、延时、离开处理类型在不同 bin 下不同，则需要同步改成 bin 维度，否则算法参数和处方图会不一致。
12. 地图处方图展示当前只有单份 `IGeoInfo` 口径，如果产品后续要求概览页同时看到多个 bin 的处方图叠加，需要另行设计地图渲染策略。
## 9. 测试建议

## 9.1 功能用例

1. 单 TC + 单通道：不显示 TC 切换按钮，缩放前后展示正常。
2. 单 TC + 多通道：不显示 TC 切换按钮，channel/ALL 行为保持原样。
3. 多 TC，含 1 个空 TC：空 TC 被过滤，切换按钮数量正确。
4. 多 TC，均有效：默认选中编号 `1` 的首要机具，点击切换后区段与速率切到对应机具。
5. 多 TC 场景下，首要机具的优先通道默认被选中。
6. 外部项目调整 ToolBean 选中顺序后，重新同步顺序，优先 TC 跟随变化。
7. 展开态切到 ALL 后再收起：收起态展示优先通道；再展开恢复 ALL。
8. 收起态点击 channel/TC 区域：不响应。
9. 虚拟机具收起态：只展示区段，不展示速率。
10. 无料箱 ISOBUS 机具收起态：隐藏速率。
11. 对象池仅存在 `DET type = 2/4` 等状态对象时：不进入有效 TC 列表。
12. 多通道机具分别给 channel1/channel2 绑定不同处方图：算法节点只更新对应 channel，不互相覆盖。
13. 单通道双料箱机具分别给 `bin1/bin2` 绑定不同处方图：同一 channel node 下可同时读取到两份 `GrdGeo`。
14. 更新 `bin1` 处方图时：`bin2` 的处方图与默认速率参数保持不变。
15. root 重建、TC 重连或切换回当前机具后：已保存的 channel/bin 处方图可以自动回放。

## 9.2 回归用例

1. 自动/手动切换不受影响。
2. 区段全开/全关不受影响。
3. 处方、重叠率、控制设置按钮展开态行为不变。
4. 对象池重载后面板可正确恢复。
5. 外部修改 `CommonConfig.sMaxSectionCountWithMinSectionWidth` 后，收起态区段宽度策略跟随变化。
6. 由于当前缺少真实无效 TC 样本，需通过构造对象池样本、日志回放或后续实机补测验证空 TC 过滤逻辑。
7. 处方图页、概览页、地图色阶、作业中算法参数读取在多 channel/bin 场景下口径一致。
8. 单通道单料箱老数据、老处方图、旧接口调用在升级后仍可正常生效。

## 10. 实施建议

建议分四步落地：

1. `isobustc` 先补齐有效 TC 列表、空 TC 过滤与“外部应用顺序同步”能力。
2. `isobusui` 接入 TC 切换条，先完成展开态多 TC 切换。
3. 增加 `channel/bin` 维度的处方图绑定状态，并同步扩展 `IPointPartitionTreeNode.setGeo(binId, grdGeo)`、`TCViewManager`、`WorkJiMuManager` 的处方图下发链路。
4. 最后补面板缩放与收起态展示约束，并联调整处方图回放、回归测试与外部区段阈值配置。

这样可以降低一次性改造风险，且便于单步验证。

## 11. 当前已明确结论

- TC 机具标识来源：`IsoBusToolEntity.ecuUniqueLabel`，底层来自 `DeviceObject.getUniqueLabel()`。
- 外部项目存在 `ToolBean`，通过 `ToolBean.id -> IsoBusToolEntity.toolID` 建立关联。
- 当前多 TC 仅支持 2 个非空 TC。
- TC 编号来源：外部项目里机具文件应用顺序，先应用为 `1`，后应用为 `2`。
- 优先 TC：外部项目当前选中 `ToolBean` 顺序中的第一个有效机具，即编号 `1` 的首要机具。
- 优先通道：首要机具工作组的优先通道。
- 空 TC 判定：不能仅按是否存在 DET 对象判断，需排除只有 `DET type = 2/4` 等状态对象、但无完整控制结构的对象池。
- 收起态视觉稿：本轮技术方案不约束。
- 区段阈值来源：外部 `CommonConfig.sMaxSectionCountWithMinSectionWidth`，不在 ISOBUS 库内管理。
- 算法通道主键：沿用 `ChannelEntity.boomId`。
- 料箱主键：沿用 `MaterialBin.binId`。
- 单通道多料箱：优先采用“同一 channel node 下按 `binId` 绑定多份 `GrdGeo`”的落地方式。
- 旧 `setGeo(grdGeo)` 接口保留，用于兼容单料箱场景。

## 12. 结论

本轮需求的核心不是单纯加按钮，而是把现有“单对象池 + 单面板展开态 + 单处方图广播”的 TC 展示模型，升级为“有效 TC 集合 + 当前激活 TC + 面板展开/收起双态 + channel/bin 维度处方图绑定”的状态模型。

推荐把“空 TC 过滤、当前激活 TC 管理、外部顺序消费”放在 `isobustc`，把“切换按钮显隐、编号展示、缩放态展示”放在 `isobusui`，把“channel/bin 处方图绑定关系与回放”放在 `PrescriptionDataManager + TCViewManager + WorkJiMuManager` 这一条链路中实现。这样分层清晰，也能在不破坏现有 channel/section 结构的前提下，把单通道多料箱需求落到 `channelNode.setGeo(binId, grdGeo)` 的增强能力上。

