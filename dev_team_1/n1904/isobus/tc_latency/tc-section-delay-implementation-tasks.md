# TC区段延时机制实施拆单

## 1. 实施目标

将 V3 方案落成可执行的代码任务，核心目标是：

- 建立区段“有效状态”统一口径
- 去掉 ACWS 上报后的二次延迟
- 自动/手动/UI/计亩/上传统一读取有效状态
- `DeviceElementObject.secStatus` 仅保留为对象池原始上报状态

## 2. 总体实施顺序

建议按下面顺序改，避免中途状态口径分裂：

1. `SectionModel`
2. `ISOBUSTCMode`
3. `TCObjectPoolManager`
4. `TCViewManager`
5. `IsobusTcPanel`
6. `TCSectionItemView`
7. `WorkJiMuManager`
8. `TCDataUploadManager`
9. `HomeViewModel`
10. `TcSectionAdapter`
11. `VirtualTCMode` / `VirtualTcPanel` 兼容

## 3. 文件级任务拆分

## 3.1 `SectionModel.java`

### 任务 1：增加状态机字段

新增字段：

- `confirmedSecStatus`
- `latestReportedSecStatus`
- `targetSecStatus`
- `targetSetElapsedTime`
- `targetDelayMs`
- `lastReportedElapsedTime`
- `targetVersion`
- `hasPendingTarget`

保留：

- `sectionObject`
- `rateFrom/rateTo/currentRate`
- `changeCount`

删除：

- `modifyTime`

### 任务 2：补初始化方法

新增：

- `private void initStateMachineFromObject()`

逻辑：

- 从 `sectionObject.getSecStatus()` 初始化 `confirmedSecStatus`
- `latestReportedSecStatus = confirmedSecStatus`
- `targetSecStatus = confirmedSecStatus`
- 清空 pending 状态

调用时机：

- 构造函数
- `setSectionObject()`

### 任务 3：补状态机方法

新增：

- `public synchronized void setTargetStatus(int targetStatus, long now, long delayMs)`
- `public synchronized void onReportedStatus(int reportedStatus, long now)`
- `public synchronized void resolveStatus(long now)`
- `public synchronized int getEffectiveSecStatus(long now)`
- `public synchronized boolean isEffectiveRunning(long now)`
- `public synchronized void clearPendingTarget()`

关键规则：

- `setTargetStatus()` 先 `resolveStatus(now)`
- 相同目标且窗口未结束，不重置时间窗
- `onReportedStatus()` 立即写入 `latestReportedSecStatus`
- `resolveStatus()` 到窗口再结算 `confirmedSecStatus`

### 任务 4：调整现有 getter

修改：

- `isRunning()`
  - 改成 `return isEffectiveRunning(SystemClock.elapsedRealtime());`
- `isEnabled()`
  - 保持读 `sectionObject.getControlType()`

### 任务 5：调整 change 标记逻辑

要求：

- `confirmedSecStatus` 变化时 `markChanged()`
- `controlType` 变化时 `markChanged()`
- `currentRate` 变化时 `markChanged()`
- 仅缓存上报但未影响有效状态时，不强制 `markChanged()`

## 3.2 `ISOBUSTCMode.java`

### 任务 1：新增 `SectionModel` 主存储

新增字段：

- `private final List<SectionModel> allSectionModels = new ArrayList<>();`
- `private final Map<Integer, SectionModel> sectionModelByObjectId = new ConcurrentHashMap<>();`
- `private final Map<Integer, List<SectionModel>> sectionModelByBoomId = new ConcurrentHashMap<>();`

### 任务 2：新增构建/清理方法

新增：

- `private void rebuildSectionModels()`
- `private void clearSectionModels()`
- `private void appendSectionModel(DeviceElementObject det)`
- `private void rebuildSectionModelByBoomMap()`

`rebuildSectionModels()` 建议逻辑：

1. 清空旧 map/list
2. 遍历 `TCObjectPoolManager.getInstance().getBoomMap()`
3. 为每个 `DeviceElementObject` 创建一个 `SectionModel`
4. 放入 `allSectionModels`
5. 放入 `sectionModelByObjectId`
6. 按 `boomId` 聚合放入 `sectionModelByBoomId`

### 任务 3：新增查询方法

新增：

- `public List<SectionModel> getSectionModelsByBoom(DeviceElementObject boomDet)`
- `public List<SectionModel> getFirstBoomSectionModels()`
- `public List<SectionModel> getAllSectionModels()`
- `public List<Integer> getAllEffectiveSectionStates()`
- `private SectionModel findSectionModelByObjectId(int objectId)`
- `private long getDelayForStatus(int status)`
- `private void resolveAllSectionModels(long now)`

### 任务 4：调整对象池同步完成流程

修改 `onObjectPoolSyncComplete()` 或 `initBoom()` 后续流程：

1. `initBoom()`
2. `rebuildSectionModels()`
3. `onTcConnectStatusChanged(true)`
4. `sectionStatusUpdate()`

要求：

- panel 刷新前，`SectionModel` 必须已准备好

### 任务 5：改自动模式 `onTCUpdate()`

新增辅助方法：

- `private void applyAutoTargetStates(int[] states, long now)`

逻辑：

1. 获取当前 boom 对应 `SectionModel` 列表
2. 校验 `states.length`
3. 对每个 section 调 `setTargetStatus(states[i], now, getDelayForStatus(states[i]))`
4. 再下发 `sendCWSMessage(states, boomId)`

### 任务 6：改手动单区段 `changeSectionStatus()`

重写逻辑：

1. `long now = SystemClock.elapsedRealtime()`
2. 对目标 `sectionModel` 调 `setTargetStatus(nextStatus, now, getDelayForStatus(nextStatus))`
3. 遍历当前 `sectionModels`
4. 对每个 section 取 `getEffectiveSecStatus(now)` 作为组包状态
5. 对点击区段同步处理 `controlType`
6. 下发 `sectionControl.changeSectionValue(...)`

删除旧逻辑：

- `getModifyTime()`
- `getTargetSecStatus()`
- `setModifyTime()`

### 任务 7：改手动全开/全关 `changeAllSectionStatus()`

重写逻辑：

1. `long now = SystemClock.elapsedRealtime()`
2. 遍历每个 `SectionModel`
3. 若 `controlType == -1`，目标状态固定 0
4. 否则按 `open ? 1 : 0`
5. 调 `setTargetStatus(status, now, getDelayForStatus(status))`
6. 再统一按 `getEffectiveSecStatus(now)` 组包下发

### 任务 8：删除 section 上报 delayed 机制

删除字段：

- `mSectionDelayedHandler`
- `mPendingSectionDelayedTasks`
- `lastSectionDpd`

删除方法：

- `handleSectionControlDDIDelayed()`

### 任务 9：改 ACWS 上报即时处理

新增方法：

- `private void handleSectionControlDDIImmediately(DeviceElementObject det, DeviceProcessDataObject dpd, int newValue)`
- `private void applyReportedStatesToModels(int elementNumber, int ddi, int[] finalStatus, long now)`

建议逻辑：

1. `dpd.setValue(newValue)`
2. `int[] finalStatus = TCObjectPoolManager.getInstance().parseSectionStatusByDpd(dpd)`
3. `TCObjectPoolManager.getInstance().updateSectionStatus(elementNumber, ddi, finalStatus, allSectionList)`
4. `applyReportedStatesToModels(elementNumber, ddi, finalStatus, now)`
5. `sectionStatusUpdate()`

### 任务 10：改 `showSomeDDIValue()`

ACWS DDI 分支改为：

- `sectionControl.receiveSectionActualValue()`
- `handleSectionControlDDIImmediately(det, dpd, newValue)`

### 任务 11：改收尾流程

这些方法里补 `SectionModel` 收口：

- `pauseTask()`
- `clearData()`
- `changeAutoFlag()`

建议动作：

- `resolveAllSectionModels(now)`
- 清除 pending target
- 对象池重建/断连时 `clearSectionModels()`

## 3.3 `TCObjectPoolManager.java`

### 任务 1：抽出 ACWS 位图解析

新增：

- `public int[] parseSectionStatusByDpd(DeviceProcessDataObject dpd)`

逻辑：

- 把 `updateSectionByDpd()` 里位图解析部分提出来

### 任务 2：复用解析结果

调整：

- `updateSectionByDpd()` 内部调用 `parseSectionStatusByDpd()`

保持职责：

- 继续更新对象池里的 `DeviceElementObject.secStatus`

## 3.4 `TCViewManager.java`

### 任务 1：新增转发方法

新增：

- `public List<SectionModel> getSectionModelsByBoom(DeviceElementObject boomDet)`
- `public List<SectionModel> getFirstBoomSectionModels()`
- `public List<SectionModel> getAllSectionModels()`
- `public List<Integer> getAllEffectiveSectionStates()`

逻辑：

- 若 `tcMode instanceof ISOBUSTCMode`，则转发给 `ISOBUSTCMode`
- 否则返回空列表

目的：

- UI
- `WorkJiMuManager`
- `TCDataUploadManager`
- `HomeViewModel`

统一通过 `TCViewManager` 读取有效状态

## 3.5 `IsobusTcPanel.java`

### 任务 1：改 `initSections()`

当前：

- 直接从 `TCObjectPoolManager` 拿 `DeviceElementObject`
- `new SectionModel(deviceElementObject)`

改为：

1. 从 `TCViewManager.getInstance().getSectionModelsByBoom(mCurrentChannel)` 获取列表
2. 直接赋给 `mCurrentSectionList`
3. adapter 刷新

### 任务 2：改 `updateSections()`

原则：

- 不再负责状态同步
- 只负责 rate 更新和 adapter 刷新

### 任务 3：改 `clickSection()`

重写核心判断：

1. `long now = SystemClock.elapsedRealtime()`
2. 自动/手动两种模式都基于 `sectionModel.getEffectiveSecStatus(now)` 计算状态
3. 不再使用 `modifyTime/targetSecStatus`
4. 调 `TCViewManager.changeSectionStatus(...)`

### 任务 4：删除旧延时字段

删除：

- `mSectionUpdateDelayTime`

废弃实现：

- `setSectionUpdateDelayTime()`

## 3.6 `TCSectionItemView.java`

### 任务 1：切展示状态到有效状态

要求：

- 运行态展示读取 `SectionModel` 的有效状态
- 禁用态仍由 `controlType` 决定
- 百分比条仅在有效运行态绘制

## 3.7 `WorkJiMuManager.java`

这是本次新增必须纳入的任务。

### 任务 1：替换区段状态读取口径

当前问题：

- `WorkJiMuManager` 通过 `TCViewManager.getInstance().getAllSectionList()`
- 在 `createSectionPoint(...)` 中直接使用 `allSectionList.get(index).getSecStatus()`

改造要求：

- 计亩点状态必须改为读取“有效状态”
- 不允许继续直接使用对象池原始 `secStatus`

### 任务 2：调整 section 输入来源

建议改法：

1. 保留 `getAllSectionList()` 用于宽度、经纬度、底层对象同步
2. 同时获取：
   - `TCViewManager.getAllSectionModels()` 或
   - `TCViewManager.getAllEffectiveSectionStates()`
3. 在 `createSectionPoint(...)` 中：
   - `controlType == -1` 时 `state = -1`
   - 否则 `state = effectiveStatus`

### 任务 3：核对 section 顺序一致性

必须确认以下顺序一致：

- `TCViewManager.getSectionList()`
- `TCViewManager.getAllSectionList()`
- `TCViewManager.getAllSectionModels()` / `getAllEffectiveSectionStates()`

否则 `createSectionPoint(...)` 会把状态绑错区段。

### 任务 4：root child 数量维护保留原逻辑

`WorkJiMuManager` 中 root child 数量和 section 宽度相关的逻辑可以继续基于底层 section 列表。

只需要改：

- 状态读取口径

## 3.8 `TCDataUploadManager.java`

### 任务 1：替换上传状态口径

当前问题：

- 上传时使用 `det.getControlType() == -1 ? 0 : det.getSecStatus()`

改造要求：

- 上传状态必须改成有效状态

建议改法：

1. 保留底层 `DeviceElementObject` 用于宽度、经纬度
2. 通过 `TCViewManager` 获取对应 index/objectId 的有效状态
3. `controlType == -1` 时仍按关闭或业务约定处理

## 3.9 `HomeViewModel.java`

### 任务 1：排查并替换直接读取 `secStatus`

当前存在直接读取：

- `TCViewManager.getInstance().getAllSectionList()`
- `getSecStatus()`

改造要求：

- 改成统一有效状态接口

### 任务 2：做全局同类排查

除 `HomeViewModel` 外，继续全局检索：

- `getAllSectionList()`
- `getSecStatus()`

确认是否还有其他旁路消费者没有纳入。

## 3.10 `TcSectionAdapter.java`

### 任务 1：确认 diff 刷新机制兼容

验证：

- `SectionModel.confirmedSecStatus` 变化后能触发 `notifyItemChanged`
- 旧 change 标记不会漏掉状态机变化

### 任务 2：确认数据源稳定引用

要求：

- 切 channel 时只切引用列表
- 不在 adapter 层 new 新模型

## 3.11 `VirtualTCMode.java` / `VirtualTcPanel.java`

### 最低兼容任务

如果 `SectionModel` 删除了旧字段/方法，必须同步改编译错误：

- `getModifyTime()`
- `setModifyTime()`
- `getTargetSecStatus()`

### 建议做法

- 先让虚拟模式也改用 `getEffectiveSecStatus()`
- 至少统一 UI 读取口径

## 4. 实施后的关键调用链

## 4.1 自动模式

1. `TCViewManager.onTCUpdate()`
2. `ISOBUSTCMode.onTCUpdate()`
3. `SectionModel.setTargetStatus(...)`
4. `sectionControl.sendCWSMessage(...)`
5. 机具 ACWS 上报
6. `showSomeDDIValue()`
7. `handleSectionControlDDIImmediately()`
8. `SectionModel.onReportedStatus(...)`
9. `sectionStatusUpdate()`
10. UI / 计亩 / 上传读取 `getEffectiveSecStatus()`

## 4.2 手动模式

1. `IsobusTcPanel.clickSection()`
2. `TCViewManager.changeSectionStatus()`
3. `ISOBUSTCMode.changeSectionStatus()`
4. `SectionModel.setTargetStatus(...)`
5. 组包下发
6. 机具上报
7. `SectionModel.onReportedStatus(...)`
8. UI / 计亩 / 上传刷新

## 5. 开发时的注意点

### 注意点 1：section 顺序必须核对

必须确认以下顺序一致：

- `onTCUpdate(states)` 顺序
- `TCObjectPoolManager.getSectionByBoom()` 顺序
- `sectionModelByBoomId` 顺序
- `WorkJiMuManager` 使用的 `SectionEntity` 顺序
- `TCViewManager.getAllSectionModels()` / `getAllEffectiveSectionStates()` 顺序

### 注意点 2：对象池重建时不能复用旧模型引用

对象池重建后：

- `DeviceElementObject` 可能整体替换
- `SectionModel` 应整体重建

### 注意点 3：不要残留旧读法

必须全局清掉旧逻辑：

- `modifyTime`
- `mSectionUpdateDelayTime`
- `targetSecStatus` 作为旧 UI 临时缓存的读法
- `WorkJiMuManager` / `TCDataUploadManager` / `HomeViewModel` 中直接读 `getSecStatus()`

### 注意点 4：先入模，再刷新外部

顺序必须固定：

1. 更新对象池原始状态
2. 更新 `SectionModel`
3. 再 `sectionStatusUpdate()` 或通知业务方

## 6. 建议的提交拆分

### Commit 1

- `SectionModel`
- `TCObjectPoolManager`

目标：

- 先补齐状态机能力和 ACWS 解析能力

### Commit 2

- `ISOBUSTCMode`
- `TCViewManager`

目标：

- 打通自动/手动/上报主链路

### Commit 3

- `IsobusTcPanel`
- `TCSectionItemView`
- `WorkJiMuManager`
- `TCDataUploadManager`
- `HomeViewModel`
- `TcSectionAdapter`
- `VirtualTCMode` / `VirtualTcPanel`

目标：

- 收口 UI、计亩、上传和兼容逻辑

## 7. 验证重点

改完后优先验证：

1. 自动模式下发后，UI 不再因本地 delayed 额外变慢
2. 机具上报早于目标延时，状态仍按目标时间窗结算
3. 连续两次目标反转时，不出现明显闪烁
4. 手动点击和自动模式读取的是同一套有效状态
5. 切 channel 不会丢状态机
6. 断连重连后不会复用脏状态
7. `WorkJiMuManager` 计亩输入状态与 UI 一致
8. `TCDataUploadManager` 上传状态与 UI 一致
## 8. 最终补充任务

### 任务 A：补 `SectionModel.getCommandSecStatus(long now)`

新增方法：

- `public synchronized int getCommandSecStatus(long now)`

规则：

1. 若 `hasPendingTarget == true`，返回 `targetSecStatus`
2. 否则返回 `getEffectiveSecStatus(now)`

目的：

- 将“下发组包状态”与“有效展示状态”解耦

### 任务 B：修手动点击下一状态计算口径

修改：

- `IsobusTcPanel.clickSection()`

要求：

- 自动/手动点击后的下一状态判断，统一基于 `sectionModel.getCommandSecStatus(now)`
- 不再只基于 `getEffectiveSecStatus(now)`

### 任务 C：修控制组包状态口径

修改：

- `ISOBUSTCMode.changeSectionStatus()`
- `ISOBUSTCMode.changeAllSectionStatus()`
- `ISOBUSTCMode.changeSectionValue()`

要求：

- 组 `CWS` 包时，统一读取 `sectionModel.getCommandSecStatus(now)`
- 不再在下发链路里读取 `getEffectiveSecStatus(now)`

### 任务 D：收敛 `resolveStatus()` 确认规则

修改：

- `SectionModel.resolveStatus(long now)`

最终规则：

1. 窗口结束前不确认
2. 窗口结束后若没有新上报，保持 `confirmedSecStatus` 不变
3. 只有 `latestReportedSecStatus == targetSecStatus` 时，才确认到 `confirmedSecStatus`
4. 若最新上报与目标不一致，则保持 `confirmedSecStatus` 不变

### 任务 E：收敛 `WorkJiMuManager` 输入模型

修改：

- `WorkJiMuManager.addSectionPoints(...)`
- `WorkJiMuManager.createSectionPoint(...)`

要求：

1. 直接读取 `TCViewManager.getAllSectionModels()`
2. `createSectionPoint(...)` 直接接收 `SectionModel`
3. 基础对象通过 `sectionModel.getSectionObject()` 获取
4. 状态通过 `sectionModel.getEffectiveSecStatus(now)` 获取

不再建议保留：

- `getAllSectionList() + getAllSectionModels()` 双列表对齐
- fallback 到 `det.getSecStatus()`
