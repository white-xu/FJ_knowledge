# TC区段延时机制终版修改方案 V3

## 1. 目标

本次修改的目标是统一 TC 区段状态的唯一口径，彻底消除“原始上报状态”和“延时裁决后的有效状态”混读问题。

最终要求：

- ACWS 上报到达后立即入模，不再额外 `postDelayed`
- 目标延时只作为区段目标状态的确认窗口
- 自动模式、手动模式、UI 展示、计亩输入、TC 数据上传统一读取“有效状态”
- `DeviceElementObject.secStatus` 只保留为对象池原始上报状态，不再作为业务最终状态直接使用

## 2. 核心改造点

## 2.1 状态机化

将区段状态拆成：

- `confirmedSecStatus`
- `latestReportedSecStatus`
- `targetSecStatus`
- `targetSetElapsedTime`
- `targetDelayMs`

通过 `SectionModel` 统一裁决“当前有效状态”。

## 2.2 去掉上报侧二次延迟

删除当前 ACWS 上报处理中的 delayed 机制：

- 不再对 `showSomeDDIValue -> handleSectionControlDDI` 这条链路做 `postDelayed`
- 上报立即更新对象池、立即更新 `SectionModel`

## 2.3 统一外部消费口径

除了 UI 和区段控制链路，本次必须把以下外部消费点一起纳入：

- [WorkJiMuManager.java](/c:/Users/luffy.lei/Documents/Code/n1904-25.1/app/src/main/java/com/fj/smartkit/manager/jimu/WorkJiMuManager.java)
- [TCDataUploadManager.java](/c:/Users/luffy.lei/Documents/Code/n1904-25.1/app/src/main/java/com/fj/smartkit/manager/datamanager/TCDataUploadManager.java)
- [HomeViewModel.java](/c:/Users/luffy.lei/Documents/Code/n1904-25.1/app/src/main/java/com/fj/smartkit/business/viewmodel/HomeViewModel.java)

原因：

- 这些地方当前仍直接读取 `DeviceElementObject.secStatus`
- 如果只改 UI 和 mode，不改这些旁路消费者，状态口径仍会分裂

## 3. 职责划分

### `TCObjectPoolManager`

负责：

- 对象池
- ACWS 位图解析
- 底层 `DeviceElementObject.secStatus` 更新

不负责：

- 延时状态机
- 最终业务有效状态

### `ISOBUSTCMode`

负责：

- 持有全量 `SectionModel`
- 处理自动下发、手动下发、机具上报
- 对外提供区段有效状态读取接口

### `SectionModel`

负责：

- 关联 `DeviceElementObject`
- 保存状态机字段
- 输出 `getEffectiveSecStatus()`

### 外部业务方

包括：

- `IsobusTcPanel`
- `WorkJiMuManager`
- `TCDataUploadManager`
- `HomeViewModel`

都应改为读取：

- `SectionModel` 的有效状态

而不是：

- 直接读 `DeviceElementObject.secStatus`

## 4. `SectionModel` 修改

保留：

- `DeviceElementObject sectionObject`
- `rateFrom/rateTo/currentRate`
- `changeCount`

新增：

- `confirmedSecStatus`
- `latestReportedSecStatus`
- `targetSecStatus`
- `targetSetElapsedTime`
- `targetDelayMs`
- `lastReportedElapsedTime`
- `hasPendingTarget`

删除：

- `modifyTime`

新增方法：

- `initFromSectionObject()`
- `setTargetStatus(int targetStatus, long now, long delayMs)`
- `onReportedStatus(int reportedStatus, long now)`
- `resolveStatus(long now)`
- `getEffectiveSecStatus(long now)`
- `isEffectiveRunning(long now)`
- `clearPendingTarget()`

要求：

- `confirmedSecStatus` 是唯一有效状态口径
- `DeviceElementObject.secStatus` 不再作为外部主读取来源

## 5. `ISOBUSTCMode` 修改

## 5.1 持有全量 `SectionModel`

新增：

- `allSectionModels`
- `sectionModelByObjectId`
- `sectionModelByBoomId`

新增方法：

- `rebuildSectionModels()`
- `clearSectionModels()`
- `getSectionModelsByBoom(DeviceElementObject boomDet)`
- `getFirstBoomSectionModels()`
- `findSectionModelByObjectId(int objectId)`
- `getDelayForStatus(int status)`

## 5.2 自动模式

`onTCUpdate()` 改为：

1. 先把算法输出写入对应 `SectionModel.setTargetStatus(...)`
2. 再下发给机具

## 5.3 手动模式

`changeSectionStatus()` / `changeAllSectionStatus()` 改为：

1. 对目标区段写入 `setTargetStatus(...)`
2. 按 `getEffectiveSecStatus(now)` 统一组包

## 5.4 上报处理

ACWS 上报改为：

1. 立即更新 `dpd`
2. 立即解析 ACWS 位图
3. 立即更新对象池原始 section 状态
4. 立即更新 `SectionModel.onReportedStatus(...)`
5. 再刷新 UI/通知外部

## 5.5 对外提供统一读取接口

这次必须由 `TCViewManager/ISOBUSTCMode` 对外提供“有效状态读取接口”，供业务层统一使用。

建议新增：

- `TCViewManager.getAllSectionModels()`
- `TCViewManager.getSectionModelsByBoom(DeviceElementObject boomDet)`
- `TCViewManager.getSectionEffectiveStatusList()`

如果业务方只需要状态，不需要完整 model，可继续补：

- `TCViewManager.getAllEffectiveSectionStates()`

## 6. `TCObjectPoolManager` 修改

新增：

- `parseSectionStatusByDpd(DeviceProcessDataObject dpd)`

目的：

- 提供统一 ACWS 拆位能力
- `ISOBUSTCMode` 复用解析结果更新 `SectionModel`

## 7. `IsobusTcPanel` / `TCSectionItemView` 修改

### `IsobusTcPanel`

修改：

- `initSections()` 不再自己 new `SectionModel`
- 从 `TCViewManager` 获取当前 boom 对应的 `SectionModel`
- `clickSection()` 基于 `getEffectiveSecStatus(now)` 判断下一状态

删除：

- `mSectionUpdateDelayTime`
- `modifyTime` 相关逻辑

### `TCSectionItemView`

运行态展示统一读取：

- `SectionModel.isEffectiveRunning()`

## 8. `WorkJiMuManager` 必须纳入改造

这是本次 V3 新增的重点。

当前 `WorkJiMuManager` 的问题有两类：

### 8.1 root/section 数量维护

它当前通过：

- `TCViewManager.getInstance().getAllSectionList()`

来维护算法 root child 数量。  
这里主要依赖 section 数量和宽度，问题不大，可以继续使用 section 对象列表。

### 8.2 计亩点状态赋值

在 `createSectionPoint(...)` 中，当前逻辑是：

- 禁用区段：`state = -1`
- 否则：`state = allSectionList.get(index).getSecStatus()`

这会直接把对象池原始上报状态作为计亩输入。  
改造后必须改成：

- 通过 `SectionModel` 或统一有效状态接口取值

建议改法：

1. `WorkJiMuManager` 不再只取 `getAllSectionList()`
2. 同时获取：
   - `TCViewManager.getSectionList()`
   - `TCViewManager.getAllSectionModels()` 或 `getAllEffectiveSectionStates()`
3. 在 `createSectionPoint(...)` 里：
   - 若禁用：`state = -1`
   - 否则：`state = sectionModel.getEffectiveSecStatus(now)` 或状态列表对应值

这样计亩使用的是“有效状态”，不会再被原始上报状态绕开。

## 9. 其他同类消费点

### `TCDataUploadManager`

当前上传状态取的是：

- `det.getControlType() == -1 ? 0 : det.getSecStatus()`

建议改成：

- `effectiveStatus`

否则上传链路和 UI/计亩链路仍不一致。

### `HomeViewModel`

当前存在直接拿：

- `TCViewManager.getInstance().getAllSectionList()`
- 再读 `getSecStatus()`

建议同步替换成有效状态接口。

## 10. 必须删除的旧机制

删除：

- `ISOBUSTCMode.handleSectionControlDDIDelayed()`
- `mSectionDelayedHandler`
- `mPendingSectionDelayedTasks`
- `lastSectionDpd`
- `SectionModel.modifyTime`
- `IsobusTcPanel` 页面级延时判断

## 11. 生命周期处理

以下场景都要收口状态机：

- `pauseTask()`
- `clearData()`
- 对象池重建
- 自动/手动模式切换

动作：

- 结算状态
- 清空 pending target
- 必要时重建 `SectionModel`

## 12. 实施顺序

建议顺序：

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

## 13. 验证重点

改完后重点验证：

1. UI 状态和机具控制状态一致
2. 计亩输入状态与 UI 一致
3. TC 上传状态与 UI 一致
4. 自动模式下发后不再因本地 delayed 额外变慢
5. 连续目标反转时不闪烁
6. 断连重连不会带入旧 pending 状态

## 14. 结论

V3 的新增重点是把 `WorkJiMuManager` 以及其他直接消费 `DeviceElementObject.secStatus` 的旁路调用一起纳入改造。

这次改造的最终目标不是单纯改 UI，也不是单纯改 mode，而是建立一套统一的区段有效状态口径，并让：

- 控制
- 展示
- 计亩
- 上传

都基于同一套状态工作。
## 15. 最终补充

### 15.1 状态读取口径拆分

最终版本不再把“对外展示状态”和“下发组包状态”混为一个口径。

- `effective status`
  - 对应 `confirmedSecStatus`
  - 用于 UI、计亩、外部消费
- `command status`
  - 用于控制指令组包
  - 当 `hasPendingTarget == true` 时返回 `targetSecStatus`
  - 否则返回 `confirmedSecStatus`

因此最终需要在 `SectionModel` 中增加：

- `getCommandSecStatus(long now)`

### 15.2 手动模式修改点

最终需要同步改两处：

1. `IsobusTcPanel.clickSection()`
   - 手动点击后的下一状态，应基于 `getCommandSecStatus(now)` 判定
2. `ISOBUSTCMode.changeSectionStatus()` / `changeAllSectionStatus()`
   - `CWS` 组包时，应基于 `getCommandSecStatus(now)` 取每个区段状态

原因是：

- 若仍然基于 `getEffectiveSecStatus(now)` 组包
- 在延时窗口内拿到的仍是旧 `confirmedSecStatus`
- 会导致手动点击后实际发给机具的仍然是旧状态

### 15.3 状态确认规则最终收敛

最终 `resolveStatus(now)` 规则收敛为：

1. 只在窗口结束后进行确认
2. 若窗口结束前没有新上报，保持 `confirmedSecStatus` 不变
3. 只有 `latestReportedSecStatus == targetSecStatus` 时，才确认到 `confirmedSecStatus`
4. 若最新上报和目标不一致，则保持 `confirmedSecStatus` 不变

这条规则用于避免：

- 连续多次设置目标状态后
- 旧命令迟到上报在新窗口结束时误确认到当前目标

### 15.4 `WorkJiMuManager` 终态

最终 `WorkJiMuManager` 的目标形态应进一步收敛为：

1. 直接读取 `TCViewManager.getAllSectionModels()`
2. `createSectionPoint(...)` 直接接收 `SectionModel`
3. 基础区段对象通过 `sectionModel.getSectionObject()` 获取
4. 状态通过 `sectionModel.getEffectiveSecStatus(now)` 获取

不再建议保留：

- `getAllSectionList() + getAllSectionModels()` 双列表对齐
- 按 index fallback 到 `det.getSecStatus()`
