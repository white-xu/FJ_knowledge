# TC区段延时机制代码改造方案

## 1. 改造目标

本次改造不只是给 `SectionModel` 增加状态机字段，还需要把以下几件事一起做完：

1. 所有区段目标状态都统一写入 `SectionModel`
2. 所有机具上报都即时写入 `SectionModel`
3. UI 和控制层统一读取“有效状态”，不再直接混读 `DeviceElementObject.secStatus`
4. 去掉现有“上报后再 delay 更新”的链路
5. 清理现有只服务于手动模式的临时逻辑，避免与新状态机冲突

否则会出现：

- 自动模式没有目标窗口
- UI 仍直接显示原始上报状态
- 组包下发和 UI 展示读取口径不一致
- 新状态机被旧 `modifyTime/targetSecStatus` 逻辑绕开

## 2. 涉及文件与改动点

核心涉及这些文件：

- [SectionModel.java](/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/model/SectionModel.java)
- [ISOBUSTCMode.java](/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/sc/ISOBUSTCMode.java)
- [IsobusTcPanel.java](/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/view/tc_sc/IsobusTcPanel.java)
- [TCSectionItemView.java](/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/view/TCSectionItemView.java)
- [TcSectionAdapter.java](/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/view/tc_sc/TcSectionAdapter.java)
- [TCObjectPoolManager.java](/c:/Users/luffy.lei/Documents/Code/isobus_tc/isobustc/src/main/java/com/fjdynamics/isobustc/pool/TCObjectPoolManager.java)
- [ITCPanel.java](/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/interfaces/ITCPanel.java)
- [BaseTCMode.java](/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/sc/BaseTCMode.java)

建议顺手检查兼容影响：

- [VirtualTcPanel.java](/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/view/tc_sc/VirtualTcPanel.java)
- [VirtualTCMode.java](/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/sc/VirtualTCMode.java)
- [TCViewManager.java](/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/TCViewManager.java)

## 3. 按文件拆解的修改方案

## 3.1 `SectionModel.java`

这是主改造点，要把它变成“区段状态裁决模型”。

### 新增字段

建议新增：

- `confirmedSecStatus`
- `latestReportedSecStatus`
- `targetSecStatus`
- `targetSetElapsedTime`
- `targetDelayMs`
- `lastReportedElapsedTime`
- `targetVersion`
- `hasPendingTarget`

建议保留：

- `sectionObject`
- `changeCount` 相关差量刷新逻辑

建议废弃并最终删除：

- `modifyTime`
- 仅服务旧手动点击逻辑的 `targetSecStatus` 旧用法

### 新增方法

建议新增这些方法：

- `initStatusFromSectionObject()`
  - 从 `sectionObject.getSecStatus()` 初始化 `confirmedSecStatus/latestReportedSecStatus`
- `setTargetStatus(int targetStatus, long now, long delayMs)`
  - 统一写目标状态
- `onReportedStatus(int reportedStatus, long now)`
  - 统一写上报状态
- `resolveStatus(long now)`
  - 结算有效状态
- `getEffectiveSecStatus(long now)`
  - 返回有效开关状态
- `isEffectiveRunning(long now)`
  - UI 和组包都用它
- `clearPendingTarget()`
  - 模式切换、断连、pause 时清状态
- `syncControlTypeFromObject()`
  - 可选，用于保证禁用态变更也能触发 UI 更新

### 现有方法调整

- `isRunning()`
  - 改为内部调用 `isEffectiveRunning(SystemClock.elapsedRealtime())`
- `isEnabled()`
  - 可以继续读 `sectionObject.getControlType()`
- `setSectionObject()`
  - 除原有 change 标记外，首次绑定/重绑时要同步初始化状态机字段
- `checkDeviceElementObjectChanged()`
  - 除了原来的 `secStatus/controlType` 变化检测，最好改成：
    - `secStatus` 不再直接作为展示依据
    - 但控制类型变化仍需打标

### 关键实现规则

- `confirmedSecStatus` 是对外状态主口径
- `sectionObject.secStatus` 只保留为对象池原始状态
- `setTargetStatus()` 内部先 `resolveStatus(now)`，再决定是否覆盖旧目标
- 相同目标且窗口未结束，不重置窗口起点
- `onReportedStatus()` 必须即时写入，不允许 delay

## 3.2 `ISOBUSTCMode.java`

这是第二个大改造点，核心是把“延时调度器”删掉，改成“即时入模 + 即时上报 + 状态机裁决”。

### 需要删除/废弃的字段

建议删除：

- `mSectionDelayedHandler`
- `mPendingSectionDelayedTasks`
- `lastSectionDpd`
- `mSectionUpdateDelayTime` 在区段上报延时里的用途

可以保留：

- `sectionPhysicalTurnOnTime`
- `sectionPhysicalTurnOffTime`

但语义改为：

- 仅用于给 `SectionModel.setTargetStatus(..., delayMs)` 传参
- 不再用于 `postDelayed`

### 需要新增的辅助方法

建议新增：

- `private long getSectionDelayByTargetStatus(int targetStatus)`
  - `1 -> sectionPhysicalTurnOnTime`
  - `0 -> sectionPhysicalTurnOffTime`
- `private void applyTargetStatusToModels(List<SectionModel> sectionModels, List<Integer> targetStates, long now)`
  - 批量写目标状态
- `private void applyReportedStatusToModels(int elementNumber, int ddi, int[] finalStatus, long now)`
  - 上报拆位后，逐个写入 `SectionModel.onReportedStatus()`
- `private List<Integer> buildEffectiveStatusList(List<SectionModel> sectionModels, long now)`
  - 下发组包时统一按有效状态取值

### 自动模式 `onTCUpdate()`

当前问题：

- 只下发 `states`
- 没有同步写 `SectionModel` 目标状态

建议改法：

1. `onTCUpdate()` 里在 `sendCWSMessage()` 前，把 `states` 按 section 顺序写入当前 `SectionModel`
2. 每个区段调用 `setTargetStatus(state, now, delayMs)`
3. 然后再下发给机具

注意点：

- 自动模式下需要有“当前可见 sectionModels 列表”或“按 boom 拿到的 sectionModels 映射”
- 如果 `ISOBUSTCMode` 当前拿不到 `SectionModel` 列表，需要补一层映射管理

### 手动单区段 `changeSectionStatus()`

当前问题：

- 读取其他区段状态时依赖 `modifyTime/targetSecStatus`

建议改法：

1. 先对点击的 `SectionModel` 调用 `setTargetStatus(nextStatus, now, delayMs)`
2. 其他区段统一调用 `getEffectiveSecStatus(now)` 取值
3. 再组包 `getBoomSectionValue(secStatusList)` 下发

这样可以彻底删掉：

- `getModifyTime()`
- `setModifyTime()`
- `getTargetSecStatus()` 旧判断

### 手动全开/全关 `changeAllSectionStatus()`

当前问题：

- 只简单写 `targetSecStatus/modifyTime`

建议改法：

1. 遍历每个 `SectionModel`
2. 根据 `controlType` 算出目标状态
3. 调用 `setTargetStatus(status, now, delayMs)`
4. 再统一组包下发

### 上报入口 `showSomeDDIValue()`

建议改法：

- 对 ACWS DDI：
  - 保留 `sectionControl.receiveSectionActualValue()`
  - 删除 `handleSectionControlDDIDelayed()`
  - 改为直接调用新方法，例如 `handleSectionControlDDIImmediately(det, dpd, newValue)`

### 上报处理 `handleSectionControlDDI()`

建议拆成两步：

1. 更新对象池原始状态
   - `TCObjectPoolManager.updateSectionByDpd(...)`
2. 更新 `SectionModel`
   - 把 DDI 拆位后的每个区段状态喂给 `SectionModel.onReportedStatus()`
3. `sectionStatusUpdate()`

注意：

- 不能只更新 `DeviceElementObject`
- 否则状态机不知道上报到了什么

### `pauseTask()` / `clearData()` / `changeAutoFlag()`

都要补状态机收口：

- `pauseTask()`
  - 清所有 `SectionModel` 的 pending target
- `clearData()`
  - 清状态机临时态
- `changeAutoFlag()`
  - 模式切换前先 `resolveStatus(now)`，再清 pending target

## 3.3 `TCObjectPoolManager.java`

这个类不一定必须大改，但最好补一个“返回拆位结果”的能力，避免 `ISOBUSTCMode` 重复解析 ACWS 位图。

### 当前问题

- `updateSectionByDpd()` 只负责把位图写回 `DeviceElementObject`
- 没有把解析后的单区段状态返回给调用方

### 建议改法

新增一个非侵入式方法：

- `public int[] parseSectionStatusByDpd(DeviceProcessDataObject dpd)`

逻辑：

- 把当前 `updateSectionByDpd()` 里的位图解析部分抽出来
- 返回 `int[16]` 或按 section 顺序返回 list

然后：

- `updateSectionByDpd()` 继续负责对象池更新
- `ISOBUSTCMode` 复用同一份解析结果去更新 `SectionModel`

这样可以避免：

- DDI 位图解析写两份
- 以后维护时状态顺序不一致

## 3.4 `IsobusTcPanel.java`

这个类需要把旧的“页面级延时控制”清掉。

### 需要删除/调整的点

- `mSectionUpdateDelayTime`
  - 页面不再持有这个字段
- `setSectionUpdateDelayTime(long)`
  - 可以删除接口实现，或保留空实现作为兼容
- `clickSection()` 中对 `modifyTime/targetSecStatus` 的判断
  - 要完全移除

### `clickSection()` 新逻辑

只负责：

1. 根据当前模式、禁用态、当前有效状态计算 `nextStatus`
2. 调 `TCViewManager.changeSectionStatus(...)`

其中“当前状态”的读取应改成：

- `sectionModel.getEffectiveSecStatus(SystemClock.elapsedRealtime())`

而不是：

- `sectionObject.getSecStatus()`
- `modifyTime/targetSecStatus`

### `initSections()`

建议增加初始化动作：

- 新建 `SectionModel(deviceElementObject)` 时，内部要完成状态机初始化

### `updateSections()`

可保持现状为主，只要 `SectionModel` 内部的 change 标记逻辑能覆盖状态机变化即可。

## 3.5 `TCSectionItemView.java`

这个类必须改，否则 UI 会绕过状态机。

### 当前问题

- `drawNormalState()` 用 `sectionModel.isRunning()`
- `isRunning()` 目前直接读 `sectionObject.secStatus`

### 建议改法

把所有展示判断统一切到有效状态：

- `boolean running = sectionModel.isEffectiveRunning(SystemClock.elapsedRealtime())`
- 若想避免 View 层取时间，也可以让 `SectionModel.isRunning()` 内部改成有效状态

建议同时检查：

- 禁用态仍优先于运行态
- percent 条只在“有效运行态”下绘制

## 3.6 `TcSectionAdapter.java`

这个类逻辑不用大改，但要确保状态机字段变化能触发 diff 刷新。

### 建议调整点

- `notifySectionChanged()` 保持不变
- `executeUpdate()` 依赖 `SectionModel.resetIfChanged()` 的逻辑可以继续用
- 但要确认以下变化都会 `markChanged()`：
  - `confirmedSecStatus` 变化
  - `latestReportedSecStatus` 变化是否需要刷新
  - `controlType` 变化

建议原则：

- 只有会影响展示或交互判断的状态变化才 `markChanged()`
- 单纯缓存 `latestReportedSecStatus` 但未导致 `confirmedSecStatus` 变化时，可以不强制刷新

## 3.7 `ITCPanel.java` / `BaseTCMode.java`

### `ITCPanel`

建议删除或废弃：

- `default void setSectionUpdateDelayTime(long sectionUpdateDelayTime)`

原因：

- 新方案里延时已经是 `SectionModel` 区段级状态，不需要由 mode 回灌给 panel

### `BaseTCMode`

建议删除或废弃：

- `protected long mSectionUpdateDelayTime`

原因同上。

如果考虑兼容性，可以先保留字段，但不再使用。

## 3.8 `VirtualTCMode` / `VirtualTcPanel`

这两个类不一定要同步改成完整状态机，但至少要处理编译和语义兼容。

### 最低要求

- 如果 `SectionModel` 删掉了 `modifyTime/getTargetSecStatus` 等旧接口
- `VirtualTCMode` 和 `VirtualTcPanel` 里引用这些字段的方法必须同步迁移到新接口

### 建议

- 统一让虚拟机具也走 `setTargetStatus()/onReportedStatus()/getEffectiveSecStatus()`
- 这样 UI 逻辑就不用区分虚拟和 ISOBUS 两套状态口径

## 4. 关键结构性问题：`ISOBUSTCMode` 如何拿到 `SectionModel`

这是落地时必须先解决的一点。

当前 `ISOBUSTCMode` 的很多方法只拿到了：

- `List<DeviceElementObject> allSectionList`

但状态机放在：

- `List<SectionModel>`

### 推荐方案 A，优先

在 `ISOBUSTCMode` 内维护一份区段模型索引：

- `Map<Integer, SectionModel> sectionModelMap`
  - key 用 `sectionObject.getObjectId()`

初始化来源：

- `IsobusTcPanel.initSections()` 创建完 `mCurrentSectionList` 后，向 `TCViewManager/ISOBUSTCMode` 注册当前区段模型

需要新增类似方法：

- `TCViewManager.registerSectionModels(List<SectionModel> sectionModels)`
- `ISOBUSTCMode.registerSectionModels(List<SectionModel> sectionModels)`

优点：

- `ISOBUSTCMode` 可直接按 objectId 找到对应 `SectionModel`
- 自动模式和上报模式都能统一入模

### 备选方案 B

把状态机放到 `DeviceElementObject` 扩展层或者单独 manager 中。

不推荐：

- 改动面更大
- 容易污染对象池层

## 5. 推荐改造顺序

建议按下面顺序落地，避免中途口径混乱。

### 第一阶段：建状态机能力

1. 改 `SectionModel`
2. 补 `registerSectionModels()` 机制
3. 让 `ISOBUSTCMode` 能通过 objectId 拿到 `SectionModel`

### 第二阶段：改下发链路

1. 改 `onTCUpdate()`
2. 改 `changeSectionStatus()`
3. 改 `changeAllSectionStatus()`
4. 统一组包读取 `getEffectiveSecStatus(now)`

### 第三阶段：改上报链路

1. 去掉 `handleSectionControlDDIDelayed()`
2. 改为即时解析 ACWS
3. 同步更新对象池和 `SectionModel`

### 第四阶段：改 UI 读取口径

1. 改 `IsobusTcPanel.clickSection()`
2. 改 `TCSectionItemView`
3. 验证 `TcSectionAdapter` diff 刷新是否正常

### 第五阶段：清理旧逻辑

1. 删除 `setSectionUpdateDelayTime()`
2. 删除 `modifyTime` 相关逻辑
3. 删除旧的 delay handler/task 代码

## 6. 测试场景清单

代码改造必须配套验证这些场景：

### 自动模式

- 自动模式下单次 `onTCUpdate()`，上报早于目标延时
- 自动模式下单次 `onTCUpdate()`，上报晚于目标延时
- 自动模式下连续两次目标反转 `开 -> 关`
- 自动模式下连续多次同值目标 `开 -> 开 -> 开`

### 手动模式

- 单区段点击开/关
- 全开/全关
- 禁用区段点击
- 快速连续点击同一区段

### 上报异常

- 窗口内多次抖动上报
- 窗口结束无上报
- 断连重连后重新建模
- 切自动/手动模式时存在 pending target

### UI

- 区段色块状态是否按有效状态显示
- Diff 刷新是否会漏刷
- 高速上报下 RecyclerView 是否抖动

## 7. 最终建议

从代码实现层面看，除了 `SectionModel` 状态机本身，必须一起改的最关键三件事是：

1. 在 `ISOBUSTCMode` 建立 `SectionModel` 索引，确保自动下发和机具上报都能命中状态机。
2. 删除 `handleSectionControlDDIDelayed()` 这一层延迟调度，改成“即时入模”。
3. 把 `IsobusTcPanel` 和 `TCSectionItemView` 的读取口径统一切到有效状态。

如果只改 `SectionModel` 而不改这三件事，最终效果基本不会稳定。
