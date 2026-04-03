# TC区段延时机制终版修改方案

## 1. 目标

本次修改的核心目标只有一个：

- 将“区段开关目标延时”从当前的“上报后二次延迟处理”，改造成“基于状态机的目标时间窗裁决”

要求是：

- 机具上报一到，立即入模，不再额外 `postDelayed`
- 目标延时只表示“目标状态的确认窗口”
- 当 `下发 -> 上报` 实际延时小于等于目标延时时，最终状态表现满足目标延时语义
- 自动模式、手动模式、UI 展示、组包下发统一读取同一套有效状态

## 2. 总体改造思路

当前问题的根因是：

- `sectionPhysicalTurnOnTime/sectionPhysicalTurnOffTime` 被加在 ACWS 上报处理链路里
- 机具本身已有不确定上报延迟
- 本地再额外 delay 一次，导致总延迟被放大

终版方案改为：

1. 下发目标状态时，记录目标状态和目标时间窗
2. 机具上报状态时，立即写入最新上报状态
3. 对外读取区段状态时，由状态机根据目标时间窗裁决“当前有效状态”
4. 删除现有 ACWS 上报 delayed 机制

## 3. 最终职责划分

### `TCObjectPoolManager`

职责：

- 维护对象池
- 维护 `DeviceElementObject` / `DeviceProcessDataObject`
- 解析 ACWS DDI 并更新底层 section 原始状态

不负责：

- 目标延时
- 区段状态机
- UI 展示状态

### `ISOBUSTCMode`

职责：

- 持有区段状态机模型
- 统一处理自动下发、手动下发、机具上报
- 裁决区段有效状态

### `SectionModel`

职责：

- 关联对应 `DeviceElementObject`
- 保存区段状态机字段
- 提供有效状态读取能力

### `IsobusTcPanel`

职责：

- 展示当前 boom/channel 的 `SectionModel`
- 响应点击
- 不再持有区段主状态，不再负责延时逻辑

## 4. 数据模型修改

## 4.1 `SectionModel`

保留：

- `DeviceElementObject sectionObject`
- `rateFrom`
- `rateTo`
- `currentRate`
- `changeCount` 相关差量刷新逻辑

新增状态机字段：

- `confirmedSecStatus`
- `latestReportedSecStatus`
- `targetSecStatus`
- `targetSetElapsedTime`
- `targetDelayMs`
- `lastReportedElapsedTime`
- `hasPendingTarget`

删除旧字段：

- `modifyTime`

状态定义：

- `confirmedSecStatus`
  - 当前确定状态，对外统一读取它
- `latestReportedSecStatus`
  - 最近一次机具上报状态
- `targetSecStatus`
  - 最近一次下发目标状态
- `targetSetElapsedTime + targetDelayMs`
  - 本次目标状态的确认窗口

## 4.2 `SectionModel` 新增方法

必须新增：

- `initFromSectionObject()`
- `setTargetStatus(int targetStatus, long now, long delayMs)`
- `onReportedStatus(int reportedStatus, long now)`
- `resolveStatus(long now)`
- `getEffectiveSecStatus(long now)`
- `isEffectiveRunning(long now)`
- `clearPendingTarget()`

要求：

- `setTargetStatus()` 先结算旧状态，再写入新目标
- `onReportedStatus()` 立即更新最新上报状态，不做延迟
- `getEffectiveSecStatus()` 先结算，再返回有效状态
- `confirmedSecStatus` 变化时必须触发 `markChanged()`

## 5. 上下行链路改造

## 5.1 自动模式下发

修改点：

- [ISOBUSTCMode.java](/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/sc/ISOBUSTCMode.java) 的 `onTCUpdate()`

改法：

1. 在下发 `sendCWSMessage()` 之前，先将算法给出的每个区段目标状态写入对应 `SectionModel`
2. 写入方式为：
   - `setTargetStatus(state, now, turnOn/turnOffDelay)`
3. 然后再调用 `sectionControl.sendCWSMessage()`

目的：

- 自动模式也进入统一状态机
- 不能再只有手动模式才有目标状态缓存

## 5.2 手动单区段控制

修改点：

- [IsobusTcPanel.java](/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/view/tc_sc/IsobusTcPanel.java) 的 `clickSection()`
- [ISOBUSTCMode.java](/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/sc/ISOBUSTCMode.java) 的 `changeSectionStatus()`

改法：

### `clickSection()`

只负责：

- 根据当前模式、禁用状态、当前有效状态计算 `nextStatus`
- 调 `TCViewManager.changeSectionStatus(...)`

删除：

- `modifyTime`
- `targetSecStatus` 旧手动缓存逻辑
- 页面级延时判断

### `changeSectionStatus()`

负责：

1. 对目标 `SectionModel` 调 `setTargetStatus(nextStatus, now, delayMs)`
2. 对当前 boom 的所有区段统一读取 `getEffectiveSecStatus(now)` 组包
3. 下发给机具

## 5.3 手动全开/全关

修改点：

- `ISOBUSTCMode.changeAllSectionStatus()`

改法：

1. 遍历当前 boom 的所有 `SectionModel`
2. 根据 `controlType` 和 `open` 计算目标状态
3. 对每个区段调用 `setTargetStatus(status, now, delayMs)`
4. 再统一按有效状态组包下发

## 5.4 机具上报处理

修改点：

- `ISOBUSTCMode.showSomeDDIValue()`
- `ISOBUSTCMode.handleSectionControlDDI()`
- `TCObjectPoolManager.updateSectionByDpd()`

改法：

1. ACWS DDI 上报到来后，立即更新 `dpd.setValue(newValue)`
2. 立即解析 ACWS 位图
3. 立即更新对象池底层 `DeviceElementObject.secStatus`
4. 立即把解析后的单区段状态写入对应 `SectionModel.onReportedStatus(...)`
5. 最后调用 `sectionStatusUpdate()`

关键点：

- 不再对 ACWS 上报做二次延迟
- 上报入模和 UI 刷新之间不允许再插延时任务

## 6. 必须删除的旧机制

以下逻辑必须整体下线，否则会和新状态机冲突。

### `ISOBUSTCMode`

删除：

- `handleSectionControlDDIDelayed()`
- `mSectionDelayedHandler`
- `mPendingSectionDelayedTasks`
- `lastSectionDpd`
- `cancelAllSectionDelayedTasks()` 中与 delayed task 相关的逻辑

### `IsobusTcPanel`

删除：

- `mSectionUpdateDelayTime`
- `setSectionUpdateDelayTime()` 的实际用途
- 点击时基于 `modifyTime` 的状态判断

### `SectionModel`

删除：

- `modifyTime`
- 旧的手动模式目标状态临时缓存语义

## 7. 模型持有位置调整

为了让自动下发、手动下发、上报处理都能命中同一套状态机，`SectionModel` 需要由 `ISOBUSTCMode` 持有。

最终结构：

- `ISOBUSTCMode`
  - 持有全量 `SectionModel`
- `SectionModel`
  - 内部继续关联 `DeviceElementObject`
- `IsobusTcPanel`
  - 只拿当前 boom 的 `SectionModel` 列表进行展示

这里的重点不是“为了迁移而迁移”，而是为了保证：

- 自动模式入口 `onTCUpdate()` 能直接写状态机
- 上报入口 `showSomeDDIValue()` 能直接写状态机
- panel 不再反向承担业务状态

## 8. `ISOBUSTCMode` 需要新增的模型管理能力

建议新增：

- `allSectionModels`
- `sectionModelByObjectId`
- `sectionModelByBoomId`

建议新增方法：

- `rebuildSectionModels()`
- `clearSectionModels()`
- `getSectionModelsByBoom(DeviceElementObject boomDet)`
- `getFirstBoomSectionModels()`
- `findSectionModelByObjectId(int objectId)`
- `getDelayForStatus(int status)`

使用时机：

- 对象池同步完成后构建
- 断连、清空数据时销毁
- panel 初始化 section 列表时按 boom 获取

## 9. `IsobusTcPanel` 最终修改点

### `initSections()`

改为：

- 不再 `new SectionModel(deviceElementObject)`
- 改成从 `TCViewManager/ISOBUSTCMode` 获取当前 boom 的 `SectionModel` 列表

### `updateSections()`

继续负责：

- 更新 rate
- adapter 刷新

不再负责：

- 区段状态同步
- 延时缓存

### `clickSection()`

改为基于有效状态计算下一状态：

- `sectionModel.getEffectiveSecStatus(now)`

不再使用：

- `sectionObject.getSecStatus()` 直接判断
- `modifyTime`
- `targetSecStatus` 旧逻辑

## 10. UI 展示修改点

### `TCSectionItemView`

要求：

- 展示运行态时读取 `SectionModel` 的有效状态
- 禁用态仍由 `controlType` 决定，且优先级高于运行态

### `TcSectionAdapter`

要求：

- 继续基于 `SectionModel` 差量刷新
- `confirmedSecStatus` 变化时必须能触发 item 刷新

## 11. `TCObjectPoolManager` 修改点

建议新增：

- `parseSectionStatusByDpd(DeviceProcessDataObject dpd)`

用途：

- 统一 ACWS 位图解析逻辑
- `ISOBUSTCMode` 复用解析结果更新 `SectionModel`
- 避免两边各写一套位图拆解代码

## 12. 生命周期处理

以下场景必须补状态机收口：

### `pauseTask()`

- 结算当前状态
- 清空 pending target

### `clearData()`

- 清空 `SectionModel` 列表和索引
- 清空状态机临时字段

### 对象池重建 / 断连重连

- 重建 `SectionModel`
- 不复用旧 pending 状态

### 自动/手动模式切换

- 先结算当前状态
- 清空 pending target

## 13. 实施顺序

建议按下面顺序直接改：

1. `SectionModel`
2. `ISOBUSTCMode`
3. `TCObjectPoolManager`
4. `TCViewManager`
5. `IsobusTcPanel`
6. `TCSectionItemView`
7. `TcSectionAdapter`
8. `VirtualTCMode` / `VirtualTcPanel` 兼容处理

## 14. 验证重点

改完后重点验证：

1. 自动模式下发后，UI 不再因为本地 delayed 机制额外变慢
2. 机具上报早于目标延时时，状态仍在目标窗口结束后才生效
3. 连续两次目标反转时，不出现明显状态闪烁
4. 手动模式和自动模式读取的是同一套有效状态
5. 切 channel 不丢状态机
6. 断连重连后不会带入旧 pending 状态

## 15. 结论

这次改造的重点始终是：

- 去掉 ACWS 上报后的二次延迟
- 建立区段目标状态确认窗口
- 统一自动、手动、上报、UI 的状态口径

`SectionModel` 从 panel 侧收敛到 `ISOBUSTCMode`，只是为了让这套延时机制真正落地，不是本次改造的主目标本身。
