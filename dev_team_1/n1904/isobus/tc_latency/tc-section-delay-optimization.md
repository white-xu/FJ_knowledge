# TC区段状态延时机制优化方案

## 1. 背景与问题定义

当前 ISOBUS TC 区段状态链路可简化为：

1. 算法在自动模式下通过 `ISOBUSTCMode.onTCUpdate()` 给出各区段目标开关状态。
2. `sectionControl.sendCWSMessage()` 将目标状态下发给机具。
3. 机具物理动作完成后，通过 ACWS DDI 上报区段实际状态。
4. `showSomeDDIValue()` -> `handleSectionControlDDIDelayed()` -> `handleSectionControlDDI()` -> `TCObjectPoolManager.updateSectionByDpd()` 更新对象池区段状态。
5. `sectionStatusUpdate()` 通知 `IsobusTcPanel` / `TcSectionAdapter` / `TCSectionItemView` 刷新 UI。

当前缺陷在于：

- `sectionPhysicalTurnOnTime` / `sectionPhysicalTurnOffTime` 是加在“上报处理”这一侧。
- 真实链路里已经天然存在 `下发 -> 机具动作 -> 上报` 的不确定延迟。
- 现有方案又把上报后的模型更新继续延后，导致总延迟 = 机具真实延迟 + 本地补偿延迟。
- 一旦机具上报延迟与经验值不一致，UI、内部状态、后续控制决策都会进一步滞后。

目标不是“再推迟上报生效”，而是：

- 将“目标延时”定义为从目标状态设置开始，到该目标状态可被视为确定生效的最短等待窗口。
- 只要机具实际上报延迟 `<=` 目标延时，就由本地状态机兜底，保证外部读取到的区段状态满足目标延时语义。
- 不再因为上报晚处理而叠加额外延迟。

## 2. 当前实现梳理

### 2.1 下行控制路径

- 自动模式：`TCViewManager.onTCUpdate()` -> `ISOBUSTCMode.onTCUpdate()` -> `sectionControl.sendCWSMessage(states, boomId)`
- 手动单区段：`IsobusTcPanel.clickSection()` -> `TCViewManager.changeSectionStatus()` -> `ISOBUSTCMode.changeSectionStatus()`
- 手动全开/全关：`IsobusTcPanel.oneKeyTurnAll()` -> `TCViewManager.changeAllSectionStatus()` -> `ISOBUSTCMode.changeAllSectionStatus()`

### 2.2 上行状态路径

- `TCObjectPoolListener.onObjectUpdate()` -> `ISOBUSTCMode.updateDeviceObj()`
- `updateDeviceObj()` 找到对应 `DeviceProcessDataObject`
- `showSomeDDIValue()` 识别 ACWS DDI
- `handleSectionControlDDIDelayed()` 根据开/关延迟做 `postDelayed`
- 延迟到点后进入 `handleSectionControlDDI()`
- `TCObjectPoolManager.updateSectionByDpd()` 将 ACWS 位图拆成每个 `DeviceElementObject.secStatus`
- `sectionStatusUpdate()` 触发 UI 刷新

### 2.3 现有 `SectionModel` 的角色

当前 `SectionModel` 主要承担两类职责：

- UI 展示数据封装：`rateFrom/rateTo/currentRate/sectionObject`
- 手动模式过渡态：`targetSecStatus`、`modifyTime`

其中：

- `isRunning()` 直接读 `sectionObject.getSecStatus()`
- `IsobusTcPanel.clickSection()` 在手动模式下，如果 `modifyTime` 尚未超时，会优先沿用 `targetSecStatus`
- `ISOBUSTCMode.changeSectionStatus()` 在组包下发时，也会参考 `modifyTime/targetSecStatus`

这说明当前“目标状态缓存”只覆盖了手动点击场景，且没有统一接管自动模式、上报状态、确定状态之间的关系。

## 3. 现有延时方案的根因问题

### 3.1 延时加错位置

当前延时加在 `handleSectionControlDDIDelayed()`，即“机具已经上报之后，本地再延后更新模型”。  
这会直接放大链路延迟。

### 3.2 延时粒度过粗

当前是以 `dpd/ddi` 组为单位统一延时，不是以单个区段为单位建模。  
一个 ACWS DDI 内 16 个区段，只能共享同一批处理时机，难以精确表达某个区段的目标状态窗口。

### 3.3 目标状态与上报状态没有分层

当前模型里缺少以下明确分层：

- 当前“确定状态”
- 当前“目标状态”
- 当前“最新上报状态”
- 目标状态的生效截止时间

因此无法可靠处理：

- 连续多次下发
- 在等待窗口内连续收到多次上报
- 旧目标尚未完成时又来了新目标

### 3.4 UI 状态来源不稳定

`TCSectionItemView` 的运行态直接使用 `SectionModel.isRunning()`，而 `isRunning()` 当前直接读 `sectionObject.getSecStatus()`。  
这意味着 UI 绑定的是“对象池当前值”，没有一个统一的“经过延时语义裁决后的有效状态”。

## 4. 建议的核心设计

## 4.1 设计原则

新方案建议把“延时控制”从 `ISOBUSTCMode.handleSectionControlDDIDelayed()` 挪到 `SectionModel` 的状态裁决层：

- 上报一到，立即写入“最新上报状态”，不再额外 `postDelayed`。
- 外部需要读取区段状态时，由 `SectionModel` 根据“目标状态时间窗”裁决应该返回什么。
- “目标延时”只作为状态确认窗口，不作为额外排队延迟。

这样可保证：

- 不额外恶化真实链路延迟。
- 当真实上报延迟小于等于目标延时，外部看到的状态与目标延时语义一致。
- 当真实上报延迟超过目标延时，也能明确暴露为“机具超时未按期反馈”，不会被本地再二次延后掩盖。

## 4.2 `SectionModel` 建议新增字段

建议将 `SectionModel` 扩展为“区段状态机”：

- `confirmedSecStatus`
  - 当前确定状态，对外最稳定、可用于算法/UI/组包回读。
- `targetSecStatus`
  - 最近一次下发的目标状态。
- `latestReportedSecStatus`
  - 最近一次收到的机具上报状态。
- `targetSetElapsedTime`
  - 最近一次设置目标状态的时间戳，建议统一使用 `SystemClock.elapsedRealtime()`。
- `targetDelayMs`
  - 本次目标状态对应的期望延时，开用 `turnOn`，关用 `turnOff`。
- `targetVersion`
  - 每次设置新目标状态时自增，用于识别旧上报/旧窗口是否已过期。
- `lastReportedElapsedTime`
  - 最近一次收到上报的时间。

可选辅助字段：

- `hasPendingTarget`
  - 是否存在尚未完成确认的目标状态。
- `lastResolvedVersion`
  - 最近一次已经完成结算的目标版本。

说明：

- `sectionObject.secStatus` 建议继续保留为“对象池原始上报状态”。
- 新增的 `confirmedSecStatus` 才是本地状态机认定后的“有效状态”。

## 5. 推荐状态机语义

### 5.1 设置目标状态

统一入口处理自动/手动目标更新，伪逻辑：

1. 如果新目标与当前目标相同，且仍在等待窗口内：
   - 不重置起始时间。
   - 仅保留现有等待窗口，避免抖动时窗口被无限后移。
2. 如果新目标与当前目标不同：
   - 先执行一次 `resolve(now)`，把旧目标在当前时刻应结算的状态落地。
   - 写入新的 `targetSecStatus`
   - 写入新的 `targetSetElapsedTime = now`
   - 写入新的 `targetDelayMs`
   - `targetVersion++`
   - 标记 `hasPendingTarget = true`

这里最重要的原则是：

- 新目标必须覆盖旧目标。
- 覆盖前先结算旧状态，避免状态机丢历史。

### 5.2 收到机具上报

上报到来时：

1. 立即更新 `latestReportedSecStatus`
2. 记录 `lastReportedElapsedTime`
3. 调用 `resolve(now)`

`resolve(now)` 的核心逻辑：

1. 如果没有待确认目标：
   - `confirmedSecStatus = latestReportedSecStatus`
   - 结束
2. 计算 `deadline = targetSetElapsedTime + targetDelayMs`
3. 如果 `now < deadline`：
   - 仍在等待窗口内
   - 只缓存上报，不修改 `confirmedSecStatus`
4. 如果 `now >= deadline`：
   - 窗口已到
   - 以“窗口到点时可见的最新状态”进行结算
   - `confirmedSecStatus = latestReportedSecStatus`
   - 清除待确认目标

### 5.3 外部读取区段状态

任何外部想读取“最新有效状态”时，不应再直接读 `sectionObject.getSecStatus()`，而是：

1. 先调用 `resolve(now)`
2. 返回 `confirmedSecStatus`

这样才能保证：

- 窗口内仍返回旧的确定状态
- 窗口超时后自动推进为最新上报状态

## 6. 推荐的状态裁决规则

建议明确以下规则，避免歧义。

### 6.1 窗口内收到目标一致上报

场景：

- 目标为开
- 延时窗口 500ms
- 200ms 时已收到“开”的上报

处理：

- 只更新 `latestReportedSecStatus = 开`
- `confirmedSecStatus` 仍保持旧值
- 到 500ms 后，外部首次读状态时再将 `confirmedSecStatus` 结算为“开”

效果：

- 目标延时语义得到保证，不会因为机具提前上报而提前切状态。

### 6.2 窗口内收到目标不一致上报

场景：

- 目标为开
- 但窗口内持续收到“关”

处理：

- 同样只缓存，不改 `confirmedSecStatus`
- 到窗口结束时：
  - 若最后上报还是“关”，则 `confirmedSecStatus = 关`
  - 说明机具未在目标时间内达到目标状态

效果：

- 系统不会伪造成功状态
- 但也不会额外再等一轮

### 6.3 窗口结束前没有任何新上报

处理建议分两档：

- 保守方案，推荐：
  - 到窗口结束后仍保持 `confirmedSecStatus` 不变
  - 直到收到新上报再更新
  - 同时记录一次“目标超时未确认”
- 激进方案，不推荐作为默认：
  - 到窗口结束后若没有上报，直接把 `confirmedSecStatus` 置为 `targetSecStatus`

建议默认采用保守方案，因为你这里明确强调的是“确保目标延时能够涵盖下发到上报延时，仅小于等于场景”，不是要在无上报时强行认定成功。

### 6.4 连续多次更新目标状态

这是必须重点处理的异常场景。

场景 A：

- `t0` 目标 = 开，延时 500ms
- `t0 + 150ms` 新目标 = 关，延时 300ms

处理：

1. 在写入“关”之前先 `resolve(t0 + 150ms)`
2. 因为旧窗口未到，旧目标“开”不会结算到 `confirmedSecStatus`
3. 新目标“关”覆盖旧目标，版本号递增
4. 后续所有上报都归属新目标窗口

结果：

- 不会出现先被旧目标结算成“开”，又立刻被新目标改回“关”的闪烁

场景 B：

- 连续多次收到相同目标，例如一直下发“开”

处理：

- 若目标值相同且窗口未结束，不重置窗口起点
- 否则会导致抖动场景下目标窗口永远无法结束

### 6.5 连续多次上报

场景：

- 窗口内依次上报 `关 -> 开 -> 关 -> 开`

处理：

- 每次只更新 `latestReportedSecStatus`
- `confirmedSecStatus` 仍按 `resolve(now)` 的时间规则结算

窗口结束时取最后一份可见上报作为结算依据。  
这符合“机具最终实际状态才是结论”的原则。

## 7. 对现有代码的落点建议

## 7.1 `SectionModel`

建议把它从“UI 包装对象”提升为“区段状态机对象”，新增核心方法：

- `setTargetStatus(int targetStatus, long now, long delayMs)`
- `onReportedStatus(int reportedStatus, long now)`
- `int getEffectiveStatus(long now)`
- `boolean isEffectiveRunning(long now)`
- `void resolve(long now)`

同时保留现有变更标记逻辑，用于 `TcSectionAdapter` 差量刷新。

## 7.2 `ISOBUSTCMode`

### 下发侧

自动模式 `onTCUpdate()`、手动 `changeSectionStatus()`、全开关 `changeAllSectionStatus()` 在真正发送命令前，应先同步更新对应 `SectionModel.setTargetStatus(...)`。

注意：

- 自动模式现在直接下发 `states`，但没有逐个更新 `SectionModel`
- 这会导致自动模式下本地没有目标窗口语义
- 新方案里必须补上

### 上报侧

`showSomeDDIValue()` / `handleSectionControlDDI()` 不应再做 `postDelayed`。

建议改为：

1. ACWS DDI 上来后立即解析位图
2. 对每个 section：
   - 更新 `DeviceElementObject.secStatus`
   - 同步调用 `SectionModel.onReportedStatus(status, now)`
3. 再 `sectionStatusUpdate()`

也就是说：

- `TCObjectPoolManager.updateSectionByDpd()` 仍可保留，用于更新对象池
- 但 `SectionModel` 也必须同步吃到每个区段的“最新上报状态”

## 7.3 `IsobusTcPanel`

当前 `mSectionUpdateDelayTime` 是为手动点击逻辑服务的页面级字段，语义偏弱。

建议后续收敛：

- 不再由 `ISOBUSTCMode` 通过 `tcPanel.setSectionUpdateDelayTime()` 向 UI 面板回灌延时
- 延时应成为 `SectionModel` 的区段级状态
- 页面层仅负责展示，不持有“当前全局区段延时”

## 7.4 `TCSectionItemView`

`isRunning()` / `isEnabled()` 的展示应优先读取 `SectionModel` 的有效状态，而不是直接读 `DeviceElementObject.secStatus`。

否则即使状态机设计正确，UI 仍可能直接绕过状态机，展示原始上报值。

## 8. 异常场景与处理建议

### 8.1 旧上报晚到

严格来说 ACWS 是状态上报，不带命令序号，无法从协议层判断“这是旧命令对应的上报”还是“当前真实状态”。

因此建议采用现实可落地的规则：

- 不按“命令归属”识别旧上报
- 只按“当前最新上报” + “当前目标窗口”进行裁决

也就是说：

- 旧上报如果晚到，本质上也只是“当前时刻机具报告自己是这个状态”
- 是否纳入 `confirmedSecStatus`，由当前窗口是否结束决定

### 8.2 多个区段共用一个 ACWS DDI 组

一个 DDI 包含 16 个区段，可能只有部分区段目标变化。

建议：

- DDI 解析后按单区段拆开，逐个喂给对应 `SectionModel.onReportedStatus()`
- 不要继续在 DDI 组级别做统一延时结算

### 8.3 切自动/手动模式

切模式时建议：

- 先对所有 `SectionModel.resolve(now)`
- 保留 `confirmedSecStatus`
- 清空待确认目标窗口

原因：

- 模式切换不应把旧窗口直接带入新模式，避免状态语义混乱

### 8.4 暂停任务 / 断连 / 重建对象池

建议在以下时机清空状态机临时态：

- `pauseTask()`
- `clearData()`
- `onObjectPoolUpdate()` / `onObjectPoolSyncComplete()` 触发重建后

需要清空的内容包括：

- `targetSecStatus`
- `latestReportedSecStatus`
- `targetSetElapsedTime`
- `targetDelayMs`
- `hasPendingTarget`

但可以保留或重新初始化：

- `confirmedSecStatus` 以对象池当前状态为准重新初始化

### 8.5 禁用区段

当前 `controlType == -1` 表示禁用。  
建议禁用逻辑与运行状态逻辑分离：

- 禁用态优先级高于开关态展示
- 对禁用区段若仍收到开关上报，只更新原始上报，不作为 UI 运行态主依据
- 若取消禁用，再按当前有效状态展示

## 9. 推荐伪代码

```java
class SectionModel {
    int confirmedSecStatus;
    int targetSecStatus;
    int latestReportedSecStatus;
    long targetSetElapsedTime;
    long targetDelayMs;
    long lastReportedElapsedTime;
    long targetVersion;
    boolean hasPendingTarget;

    void setTargetStatus(int targetStatus, long now, long delayMs) {
        resolve(now);
        if (hasPendingTarget && this.targetSecStatus == targetStatus && now < targetSetElapsedTime + targetDelayMs) {
            return;
        }
        this.targetSecStatus = targetStatus;
        this.targetSetElapsedTime = now;
        this.targetDelayMs = Math.max(delayMs, 0);
        this.targetVersion++;
        this.hasPendingTarget = true;
        markChanged();
    }

    void onReportedStatus(int reportedStatus, long now) {
        this.latestReportedSecStatus = reportedStatus;
        this.lastReportedElapsedTime = now;
        resolve(now);
    }

    int getEffectiveStatus(long now) {
        resolve(now);
        return confirmedSecStatus;
    }

    void resolve(long now) {
        if (!hasPendingTarget) {
            if (confirmedSecStatus != latestReportedSecStatus) {
                confirmedSecStatus = latestReportedSecStatus;
                markChanged();
            }
            return;
        }
        long deadline = targetSetElapsedTime + targetDelayMs;
        if (now < deadline) {
            return;
        }
        if (lastReportedElapsedTime >= targetSetElapsedTime) {
            if (confirmedSecStatus != latestReportedSecStatus) {
                confirmedSecStatus = latestReportedSecStatus;
                markChanged();
            }
        }
        hasPendingTarget = false;
    }
}
```

说明：

- 这里默认采用“保守结算”：若窗口结束时没有任何新上报，则不强行把 `confirmedSecStatus` 切到目标值。
- 如果后续业务想支持“超时后乐观认定成功”，可以再加策略开关，不建议先混在第一版里。

## 10. 实施建议

建议分两步走。

### 第一步：只做状态机重构，不改 UI 展示策略之外的业务

- 在 `SectionModel` 中补齐状态机字段和方法
- 自动/手动/全开关统一走 `setTargetStatus()`
- ACWS 上报即时写入 `onReportedStatus()`
- 去掉 `handleSectionControlDDIDelayed()` 的 `postDelayed`

这一阶段先达成：

- 不再叠加额外延迟
- 目标延时只作为确认窗口

### 第二步：统一外部读取口径

- `SectionModel.isRunning()` 改为使用 `getEffectiveStatus(now)`
- 下发组包时对其他区段状态的读取，也改用有效状态而不是原始 `secStatus`
- UI、手动点击、自动控制三处都收敛到同一套状态语义

这一阶段能进一步消除：

- 自动和手动状态口径不一致
- UI 和内部控制状态不一致

## 11. 结论

你的设想方向是对的，关键点不是“继续在上报侧做延时”，而是：

- 用 `SectionModel` 持有“确定状态 / 目标状态 / 最新上报状态 / 目标时间窗”
- 上报立即入模，不再额外排队
- 读取状态时才按时间窗裁决有效状态

这样才能正确覆盖“下发到上报延时 <= 目标延时”的场景，同时把以下复杂情况纳入统一规则：

- 连续多次目标更新
- 连续多次上报
- 上报提前、延后、抖动
- 自动/手动模式共存

如果后续继续推进，下一轮建议先讨论两个实现决策：

1. 窗口结束但没有任何新上报时，是否保持旧确定状态不变。
2. `confirmedSecStatus` 是否要完全替代当前 `DeviceElementObject.secStatus` 作为 UI 和控制读取口径。
## 补充修正

### 1. 下发链路需要单独的 command status

最终实现里，不能只保留 `effective status` 一个读口径。

- `effective status`
  - 用于 UI 展示、计亩、外部消费
  - 对应 `confirmedSecStatus`
- `command status`
  - 用于本次 CWS 组包下发
  - 有 pending target 时优先返回 `targetSecStatus`
  - 没有 pending target 时再退回 `confirmedSecStatus`

否则会出现一个实际问题：

1. 手动点击后，`SectionModel.setTargetStatus(...)` 已经写入新目标
2. 但延时窗口内 `confirmedSecStatus` 仍是旧值
3. 如果组包仍读 `getEffectiveSecStatus(now)`，发给机具的还是旧状态

因此最终需要增加类似下面的读取口径：

```java
int getCommandSecStatus(long now)
```

### 2. 手动点击和组包都应读 command status

最终收敛后的规则是：

- `IsobusTcPanel.clickSection()` 计算下一状态时，基于 `getCommandSecStatus(now)` 判定
- `ISOBUSTCMode.changeSectionStatus()` / `changeAllSectionStatus()` 组包时，也基于 `getCommandSecStatus(now)` 取每个区段状态

也就是说：

- 显示和计亩继续读 `getEffectiveSecStatus(now)`
- 下发给机具的控制指令读 `getCommandSecStatus(now)`

### 3. 连续目标更新后的确认规则

最终确认规则进一步收敛为：

1. `onReportedStatus(...)` 只缓存最新上报值和上报时间
2. `resolveStatus(now)` 到窗口结束时：
   - 若没有新上报，保持 `confirmedSecStatus` 不变
   - 只有 `latestReportedSecStatus == targetSecStatus` 时，才把目标确认到 `confirmedSecStatus`
   - 若最新上报与目标不一致，则保持 `confirmedSecStatus` 不变

这样可以避免旧命令的迟到上报在新窗口结束时误确认到当前目标。

### 4. `WorkJiMuManager` 终态应直接消费 `SectionModel`

最终设计里，`WorkJiMuManager` 不再建议走：

- `getAllSectionList() + getAllSectionModels()` 双列表对齐
- 再按 index fallback 到 `det.getSecStatus()`

更合理的终态是：

1. 直接读取 `TCViewManager.getAllSectionModels()`
2. `createSectionPoint(...)` 直接接收 `SectionModel`
3. 基础对象通过 `sectionModel.getSectionObject()` 获取
4. 状态通过 `sectionModel.getEffectiveSecStatus(now)` 获取

这样可以避免双列表错位，也避免计亩链路重新混入对象池原始 `secStatus`。
