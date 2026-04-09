# TC 对象池多 CF 混淆屏蔽代码修改方案计划

## 1. 目标

针对 CAN 总线上多个 CF 同时发送 TC 对象池时，当前 TC 子应用未按来源 SA 区分，可能误解析异常对象池的问题，增加一套短期止血方案：

- 当识别到某个 CF 发送的 TC 对象池无有效区段信息时，支持用户将该设备加入屏蔽列表
- 被屏蔽设备的后续 TC 消息不再进入 TC 子应用处理链路
- 屏蔽运行时按 `SA` 生效
- 通过 `ISO Name` 维护设备身份，在 `SA` 漂移后自动刷新到新的待屏蔽地址
- 设置页提供屏蔽列表查看和取消屏蔽能力

## 2. 当前最终实现

### 2.1 屏蔽入口

最终屏蔽入口收口在：

- `isobustc/src/main/java/com/fjdynamics/isobustc/config/TcConfig.java`

实现方式：

- 覆写 `sendToHere(CanId canId)`
- 先复用原有 TC 消息是否发往本地的判断
- 再根据 `canId.getSa()` 判断该来源 `SA` 是否已被屏蔽
- 命中后直接返回 `false`，使该消息不再进入 TC 子应用后续处理链路

这样可以保证：

- 只影响 TC 子应用
- 不需要改 `CanMessageHandler`
- 不需要在多个 TC handler 中重复加拦截逻辑

### 2.2 屏蔽数据模型

新增模型：

- `isobustc/src/main/java/com/fjdynamics/isobustc/model/TCBlockedDevice.java`
- `isobustc/src/main/java/com/fjdynamics/isobustc/model/TCObjectPoolBlockCandidate.java`

说明：

- `TCBlockedDevice` 用于持久化和设置页列表展示
- `TCObjectPoolBlockCandidate` 用于对象池异常候选上报和弹框展示

### 2.3 屏蔽配置与管理

新增：

- `isobustc/src/main/java/com/fjdynamics/isobustc/config/TCBlockedSaConfig.java`
- `isobustc/src/main/java/com/fjdynamics/isobustc/manager/TCBlockedSaManager.java`

当前实现约束：

- 配置基于 `BaseConfig`
- 仅持久化最小必要字段
- 使用 JSON 字符串保存屏蔽列表

当前持久化字段：

- `nameKey`
  - `Name.toJsonString()` 结果
- `blockedSa`
  - 当前生效的屏蔽 SA
- `blockTime`
  - 加入屏蔽时间

当前管理职责：

- 查询 `SA` 是否被屏蔽
- 新增屏蔽设备
- 取消屏蔽设备
- 提供屏蔽列表
- 监听地址变化并更新 `nameKey -> blockedSa`

## 3. 异常对象池识别与上报链路

### 3.1 触发条件

在以下场景触发异常候选上报：

- 对象池中存在 DVC
- 但未解析出有效区段信息

实现位置：

- `isobustc/src/main/java/com/fjdynamics/isobustc/pool/TCObjectPool.java`

### 3.2 上报内容

当前候选对象包含：

- `sa`
- `nameKey`
- `manufacturer`
- `functionName`
- `objectPoolName`
- `structureLabel`
- `uniqueLabel`

这些信息仅用于弹框展示，不做冗余持久化。

### 3.3 回调链路

当前完整链路如下：

1. `TCObjectPool.updateObject(...)`
2. 识别“对象池没有区段信息”
3. 生成 `TCObjectPoolBlockCandidate`
4. `TCObjectPoolManager.notifyBlockedCandidateDetected(...)`
5. `TCObjectPoolListener.onBlockedCandidateDetected(...)`
6. `ISOBUSTCMode` 接收候选并触发弹框

相关文件：

- `isobustc/src/main/java/com/fjdynamics/isobustc/pool/TCObjectPool.java`
- `isobustc/src/main/java/com/fjdynamics/isobustc/pool/TCObjectPoolManager.java`
- `isobustc/src/main/java/com/fjdynamics/isobustc/pool/callback/TCObjectPoolListener.java`

## 4. UI 实现

### 4.1 TC 模式层

文件：

- `isobusui/src/main/java/com/fjdynamics/isobus/ui/sc/ISOBUSTCMode.java`

当前实现：

- 监听 `onBlockedCandidateDetected(...)`
- 基于 `nameKey` 或 `sa` 做会话内去重
- 调用 `TCBlockedSaManager.isBlocked(sa)` 避免重复弹框
- 确认后调用 `TCBlockedSaManager.addBlockedDevice(new Name(nameKey), sa)`

### 4.2 弹框统一入口

文件：

- `isobusui/src/main/java/com/fjdynamics/isobus/ui/utils/TcDialogUtil.java`

当前实现：

- 新增 `showBlockedCandidateDialog(TCObjectPoolBlockCandidate candidate, Runnable confirmAction)`
- 弹框 UI 统一收口到 `TcDialogUtil`
- `ISOBUSTCMode` 不再自己拼装对话框内容

### 4.3 设置页屏蔽列表

文件：

- `isobusui/src/main/java/com/fjdynamics/isobus/ui/activity/IsobusSettingsActivity.java`
- `isobusui/src/main/res/layout/item_tc_blocked_cf.xml`
- `isobusui/src/main/res/values/strings.xml`

当前实现：

- 设置页增加 TC 屏蔽列表
- 数据直接来自 `TCBlockedSaManager.getBlockedList()`
- 每个屏蔽项提供取消屏蔽按钮
- 空列表时不展示该区块

当前展示信息：

- 当前 `SA`
- 功能描述
- 厂商信息

## 5. SA 与 Name 的关联策略

运行时屏蔽依据：

- `SA`

身份关联依据：

- `ISO Name`

设计理由：

- TC 消息入口天然可直接获取 `SA`
- 运行时按 `SA` 判断成本最低
- 仅依赖 `SA` 会在地址漂移后失效
- 因此持久化按 `nameKey` 存储，同时维护当前有效 `blockedSa`

地址变化联动文件：

- `isobustc/src/main/java/com/fjdynamics/isobustc/manager/TCBlockedSaManager.java`

当前处理策略：

- 初始化时注册 `AddressManager` 地址更新回调
- 地址变化后更新运行态 `blockedSaSet`
- 同步刷新 `nameKey -> blockedSa`
- 重新持久化

## 6. 实际改动文件

### 6.1 isobustc

已修改：

- `isobustc/src/main/java/com/fjdynamics/isobustc/config/TcConfig.java`
- `isobustc/src/main/java/com/fjdynamics/isobustc/config/TCBlockedSaConfig.java`
- `isobustc/src/main/java/com/fjdynamics/isobustc/manager/TCBlockedSaManager.java`
- `isobustc/src/main/java/com/fjdynamics/isobustc/pool/TCObjectPool.java`
- `isobustc/src/main/java/com/fjdynamics/isobustc/pool/TCObjectPoolManager.java`
- `isobustc/src/main/java/com/fjdynamics/isobustc/pool/callback/TCObjectPoolListener.java`
- `isobustc/src/main/java/com/fjdynamics/isobustc/model/TCBlockedDevice.java`
- `isobustc/src/main/java/com/fjdynamics/isobustc/model/TCObjectPoolBlockCandidate.java`

### 6.2 isobusui

已修改：

- `isobusui/src/main/java/com/fjdynamics/isobus/ui/sc/ISOBUSTCMode.java`
- `isobusui/src/main/java/com/fjdynamics/isobus/ui/utils/TcDialogUtil.java`
- `isobusui/src/main/java/com/fjdynamics/isobus/ui/activity/IsobusSettingsActivity.java`
- `isobusui/src/main/res/layout/item_tc_blocked_cf.xml`
- `isobusui/src/main/res/values/strings.xml`
- `isobusui/build.gradle`
- `settings.gradle`

说明：

- `isobusui` 已调整为优先接本地 `:isobustc` 工程
- 已移除早期临时兼容层 `TCBlockedSaCompat`

## 7. 编译验证

当前已验证命令：

- `isobus_tc`: `./gradlew --no-daemon :isobustc:assembleDebug`
- `isobus_ui`: `./gradlew --no-daemon :isobusui:assembleDebug`

说明：

- 由于仓库默认 `org.gradle.jvmargs` 偏大，实际本地验证时通过 `GRADLE_OPTS` 临时覆盖 JVM 参数执行
- 未再使用 `DEBUG_LOCAL_ISOBUS_BASIC` / `DEBUG_LOCAL_ISOBUS_TC` 之类的本地依赖开关

## 8. 当前遗留问题与后续建议

### 8.1 弹框显示时机

当前需重点关注：

- `showBlockedCandidateDialog(...)` 虽已统一收口到 `TcDialogUtil`
- 但若对象池刷新链路中后续又触发清理逻辑，存在弹框被立即关闭的风险

建议：

- 避免在同一轮对象池刷新过程中无条件关闭 blocked candidate 弹框
- 将关闭时机收敛到页面退出或模式真正销毁时

### 8.2 设置页视觉样式

当前屏蔽列表功能已具备，但样式仍可继续收敛：

- 与对象池管理列表的容器背景统一
- 行高、删除按钮样式统一

### 8.3 混淆与发布

当前 `isobustc` 的 consumer proguard 已是大范围 keep：

- `-keep class com.fjdynamics.isobustc.** {*;}`

因此本次新增对外类默认不会被混淆裁剪。

## 9. 验收标准

- 异常 CF 发送无有效区段对象池时，能够弹出屏蔽确认框
- 用户确认后，该设备后续 TC 消息不再进入 TC 子应用处理
- 被屏蔽设备 `SA` 变化后，屏蔽仍然生效
- 设置页可以查看和取消屏蔽
- 取消屏蔽后，该设备可重新进入 TC 处理链路
- 未屏蔽设备的对象池加载、区段同步、DDI 更新逻辑不受影响
