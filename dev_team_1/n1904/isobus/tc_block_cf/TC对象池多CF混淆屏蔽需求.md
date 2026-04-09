# TC 对象池多 CF 混淆屏蔽需求

## 1. 文档目的

本文档用于说明当前 ISOBUS TC 对象池加载与显示流程、现存问题，以及针对“总线上多个 CF 同时发送 TC 对象池导致对象池混淆”的短期规避方案。

本文档目标是支撑快速落地以下能力：

- 当检测到某个 CF 发送的 TC 对象池中无有效区段信息时，允许用户将该 CF 加入屏蔽列表。
- 屏蔽策略需要以 `ISO Name` 为主键，而不是单独以 `SA` 为主键，以支持设备 `SA` 变化。
- 在设置页提供屏蔽列表管理入口，支持用户取消屏蔽。

本文档不覆盖最终“多 CF 多对象池并行解析与显示”的完整架构改造，仅定义当前阶段的规避方案。

## 2. 背景与问题

### 2.1 当前对象池加载与显示链路

当前 TC 对象池的主链路如下：

1. `TCObjectPoolManager` 接收对象池数据、激活对象池、构建对象池并对外发送回调。
2. `TCObjectPool` 负责解析 DDOP、构建对象树、提取 section / boom / channel 等缓存数据。
3. `ISOBUSTCMode` 监听对象池更新与 DDI 更新，初始化区段列表并刷新 UI。
4. `IsobusTaskDataActivity` 展示已加载机具的统计信息；区段面板显示由 TC 面板侧基于对象池 section 数据刷新。

当前代码中的关键位置：

- `TCObjectPool.updateObject(...)`：`/c:/Users/luffy.lei/Documents/Code/isobus_tc/isobustc/src/main/java/com/fjdynamics/isobustc/pool/TCObjectPool.java:97`
- `TCObjectPool` 记录“对象池没有区段信息”：`/c:/Users/luffy.lei/Documents/Code/isobus_tc/isobustc/src/main/java/com/fjdynamics/isobustc/pool/TCObjectPool.java:135`
- `TCObjectPool.buildObjectPool()`：`/c:/Users/luffy.lei/Documents/Code/isobus_tc/isobustc/src/main/java/com/fjdynamics/isobustc/pool/TCObjectPool.java:158`
- `TCObjectPool.checkDDOPError()`：`/c:/Users/luffy.lei/Documents/Code/isobus_tc/isobustc/src/main/java/com/fjdynamics/isobustc/pool/TCObjectPool.java:230`
- `TCObjectPoolManager.addObjectPoolData(...)`：`/c:/Users/luffy.lei/Documents/Code/isobus_tc/isobustc/src/main/java/com/fjdynamics/isobustc/pool/TCObjectPoolManager.java:119`
- `TCObjectPoolManager.onObjectPoolActivate(...)`：`/c:/Users/luffy.lei/Documents/Code/isobus_tc/isobustc/src/main/java/com/fjdynamics/isobustc/pool/TCObjectPoolManager.java:144`
- `ISOBUSTCMode.addTCObjectPoolListener()`：`/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/sc/ISOBUSTCMode.java:423`
- `ISOBUSTCMode.updateDeviceObj(...)` 中按 `curSa` 过滤 DDI：`/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/sc/ISOBUSTCMode.java:494`

### 2.2 当前流程的关键特征

- 当前 `TCObjectPoolManager` 内部仅维护单个 `TCObjectPool` 实例。
- 对象池在激活时会根据收到的数据直接更新当前池，不区分总线上是否有多个 CF。
- `ISOBUSTCMode` 在 DDI 更新阶段会校验 `sa == tcObjectPool.getCurSa()`，但此时对象池本身已经可能被其他 CF 的对象池覆盖或干扰。
- `TCObjectPool.updateObject(...)` 在非 AEF 场景下，对“存在 DVC 但没有 section”的对象池采用了兼容策略：
  - 如果当前池为空，仍可能接受该对象池。
  - 如果当前池非空，则打印“对象池没有区段信息”并不更新。
- 该策略无法从根本上解决“多个 CF 同时发对象池”的来源混淆问题。

### 2.3 现存问题

当 CAN 总线上有多个 CF 同时发送 TC 对象池时，当前实现没有按 CF 维度隔离对象池，可能导致：

- 当前显示的对象池并非用户真正关心的机具对象池。
- 某些 CF 发送的 DDOP 无区段信息，但依然会参与当前单对象池选择逻辑。
- 后续对象池激活、同步、区段显示、DDI 映射都可能基于错误设备。
- 在 `SA` 变化场景下，简单按 `SA` 屏蔽无法稳定识别同一台设备。

### 2.4 需要优先解决的场景

优先规避以下高频问题：

- 总线上某些 CF 会发送 TC 对象池，但其对象池内没有有效区段信息。
- 这些 CF 可能干扰当前机具对象池加载。
- 用户需要在现场快速识别并屏蔽该类 CF，恢复正确机具显示与控制。

## 3. 需求目标

### 3.1 总体目标

提供一套“异常 CF 对象池识别 + 用户确认屏蔽 + 设置页取消屏蔽”的闭环方案，用于快速规避多 CF DDOP 混淆问题。

### 3.2 具体目标

- 当检测到某个 CF 发送的对象池“无有效区段信息”时，系统可发起屏蔽提示。
- 用户确认后，系统屏蔽该 CF 后续相关 CAN 消息，不再参与当前 TC 对象池链路。
- 屏蔽关系与 `ISO Name` 绑定，并自动跟随 `SA` 变化。
- 用户可在设置页查看当前屏蔽列表，并对单条记录执行取消屏蔽。

## 4. 术语说明

| 术语 | 说明 |
| :--- | :--- |
| CF | 控制功能实体，本文指总线上某个发送 TC 对象池的设备 |
| DDOP / 对象池 | TC 设备描述对象池 |
| SA | Source Address，设备当前地址，可能变化 |
| ISO Name | 设备 64-bit NAME，用于唯一标识设备身份 |
| 有效区段信息 | 对象池中存在可用于 TC 区段显示/控制的 `section` 数据 |
| 屏蔽 | 忽略某个 CF 的相关 CAN 消息，使其不参与对象池加载、激活、更新 |

## 5. 当前业务流程梳理

### 5.1 对象池加载流程

1. 总线收到 TC 对象池传输数据。
2. `TCObjectPoolManager.addObjectPoolData(sa, data)` 追加对象池字节流。
3. 收到对象池激活后，`TCObjectPoolManager.onObjectPoolActivate(sa)` 执行解析。
4. `TCObjectPool.parseObjectMessageData(...)` 解析对象。
5. `TCObjectPool.updateObject(objectList, sa)` 更新当前对象池。
6. `TCObjectPool.buildObjectPool()` 构建对象树。
7. `TCObjectPool.checkDDOPError()` 做结构校验。
8. 成功后通过 `notifyObjectPoolUpdate()` / `onObjectPoolSyncComplete()` 回调给 UI 和模式层。

### 5.2 对象池显示与区段刷新流程

1. `ISOBUSTCMode` 注册 `TCObjectPoolListener`。
2. 收到 `onObjectPoolUpdate(DeviceObject)` 后清空旧数据、显示同步进度。
3. 收到 `onObjectPoolSyncComplete(DeviceObject)` 后初始化 boom / section。
4. `initBoom()` 获取 `getFirstBoomSecList()` 作为当前区段列表。
5. 后续 DDI 更新通过 `onObjectUpdate(sa, elementNumber, ddi, value)` 进入。
6. `updateDeviceObj(...)` 内部先校验 `sa == curSa`，再刷新 section 状态、费率、累计量等信息。

### 5.3 地址与设备身份信息来源

当前可利用以下能力识别设备：

- `Name(byte[] source)` 可解析 ISO Name：`/c:/Users/luffy.lei/Documents/Code/isobusbasic/isobusbasic/src/main/java/com/fjdynamics/isobus/basic/can/bean/Name.java:29`
- `Name.toJsonString()` 可做持久化：`/c:/Users/luffy.lei/Documents/Code/isobusbasic/isobusbasic/src/main/java/com/fjdynamics/isobus/basic/can/bean/Name.java:63`
- `AddressManager.addDevice(...)` 在设备地址声明时维护 `id -> device`、`sa -> id` 映射，并在 `SA` 变化时回调：`/c:/Users/luffy.lei/Documents/Code/isobusbasic/isobusbasic/src/main/java/com/fjdynamics/isobus/basic/can/AddressManager.java:62`
- `AddressManager.AddressUpdateCallback.onUpdate(fromSa, toSa)` 可感知 `SA` 更新：`/c:/Users/luffy.lei/Documents/Code/isobusbasic/isobusbasic/src/main/java/com/fjdynamics/isobus/basic/can/AddressManager.java:314`
- `AddressManager.getFunctionItem(sa)`、`getManufacturer(sa)` 可解析设备功能与厂商：`/c:/Users/luffy.lei/Documents/Code/isobusbasic/isobusbasic/src/main/java/com/fjdynamics/isobus/basic/can/AddressManager.java:171`、`181`
- `Functions.getFunctionItem(deviceClass, function)` 可获得功能描述：`/c:/Users/luffy.lei/Documents/Code/isobusbasic/isobusbasic/src/main/java/com/fjdynamics/isobus/basic/constant/Functions.java:560`

## 6. 需求范围

### 6.1 本期范围

- 识别“无有效区段信息”的 TC 对象池来源 CF。
- 对该 CF 弹出提示，允许用户决定是否屏蔽。
- 将屏蔽关系保存到本地，并与 ISO Name 绑定。
- 设备 `SA` 变化时仍维持屏蔽状态。
- 在设置页新增“TC 对象池屏蔽列表”入口与列表管理能力。

### 6.2 非本期范围

- 同时解析和维护多个 CF 的对象池。
- 多对象池并行展示、切换、优先级仲裁。
- 自动判断“哪个对象池才是正确机具”的完整策略。
- 对所有类型异常对象池做自动化诊断。

## 7. 功能需求

### 7.1 异常对象池识别

当满足以下条件时，认为该 CF 命中“可屏蔽候选”：

- 收到某个 `sa` 的 TC 对象池激活。
- 对象池中存在 DVC 或满足当前解析入口条件。
- 对象池解析后不存在有效 section 信息。
- 该 CF 当前未在屏蔽列表中。

“无有效区段信息”的判定以当前 `TCObjectPool.updateObject(...)` 中“对象池没有区段信息”这一路径为基准，并可结合以下补充信息描述给用户：

- `sa`
- 设备地址声明原始信息
- ISO Name 解析结果
- 厂商名
- 功能描述
- 对象池基础信息，如 `clientName`、`designator`、`structureLabel`、`uniqueLabel`

### 7.2 屏蔽提示弹框

当命中可屏蔽候选时，系统弹出确认框。

弹框需包含以下内容：

- 标题：提示发现可能干扰当前 TC 对象池的设备
- CF 地址：当前 `sa`
- 地址信息：地址声明原始值 / ISO Name 核心字段
- 设备信息：
  - 厂商
  - 功能类别与功能描述
  - 对象池机具名或设计名
  - `Structure Label`
  - `Unique Label`
- 提示文案：
  - 说明该 CF 发送了 TC 对象池，但对象池中无有效区段信息
  - 说明该设备可能干扰当前区段识别与显示
  - 询问是否屏蔽该设备 CAN 消息
- 按钮：
  - 确认：屏蔽
  - 取消：本次不屏蔽

### 7.3 弹框触发规则

- 同一设备在未被屏蔽前，可提示，但需要防止高频重复弹出。
- 建议同一 `ISO Name` 在单次连接会话中仅提示一次；用户取消后，本次连接不再重复提示。
- 若用户确认屏蔽，则后续不再弹出。
- 若设备已经在屏蔽列表中，不应再触发弹框。

### 7.4 屏蔽生效规则

用户确认屏蔽后：

- 该 CF 后续相关 CAN 消息不再参与 TC 对象池加载链路。
- 至少需覆盖：
  - 对象池数据接收
  - 对象池激活
  - 对象池相关后续更新
- 屏蔽应尽量前置，避免对象池字节流进入当前单例 `TCObjectPool`。

### 7.5 屏蔽主键规则

屏蔽关系不能仅使用 `SA`，必须使用设备 `ISO Name` 作为稳定标识。

原因：

- `SA` 会变化。
- 同一设备地址冲突后可能重新声明为新的 `SA`。
- `AddressManager` 已具备 `SA -> 设备` 与 `SA` 变化跟踪能力，可以支撑按 `ISO Name` 维护屏蔽状态。

本期建议的屏蔽主键：

- 优先使用 `Name.toJsonString()` 对应的完整 Name 结构作为持久化主键。
- 运行态可同时维护当前 `ISO Name -> sa` 的映射，便于快速判断消息是否需要过滤。

### 7.6 设置页入口

在 `IsobusSettingsActivity` 中增加“TC 对象池屏蔽列表”入口。

参考现有设置页初始化位置：

- `initView(...)`：`/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/activity/IsobusSettingsActivity.java:77`
- 当前对象池列表初始化：`/c:/Users/luffy.lei/Documents/Code/isobus_ui/isobusui/src/main/java/com/fjdynamics/isobus/ui/activity/IsobusSettingsActivity.java:141`

入口要求：

- 可从设置页明显进入。
- 入口应显示当前屏蔽数量，若无则显示 0 或“无”。

### 7.7 屏蔽列表页面/区域

屏蔽列表应展示每个屏蔽项的核心信息：

- 当前 `sa`（若当前在线且可解析）
- 厂商名
- 功能描述
- Name 关键信息
- 最近一次识别到的对象池信息
- 屏蔽时间
- 操作按钮：取消屏蔽

若设备当前不在线或 `sa` 不可解析，也要保留该条记录，至少展示：

- 历史 ISO Name
- 历史设备描述信息
- 当前状态：离线 / 未发现

### 7.8 取消屏蔽

用户在设置页点击“取消屏蔽”后：

- 删除该屏蔽关系。
- 后续该设备重新发送对象池时，可再次进入识别与弹框流程。
- 若当前总线上该设备在线，系统应按最新 `sa` 立即解除过滤。

## 8. 业务规则

### 8.1 对象池有效性规则

本期用于屏蔽提示的核心规则是：

- 对象池无有效 section 信息，且有可能干扰当前机具识别。

其中“有效 section 信息”的判断以当前 `TCObjectPool.getSectionList()` 解析结果为空为基础。

### 8.2 提示节流规则

- 同一 `ISO Name` 单次连接会话最多提示一次。
- 用户取消后，本次会话不再重复提示。
- 应避免对象池反复激活造成弹框风暴。

### 8.3 屏蔽优先级规则

- 一旦某设备命中屏蔽列表，过滤优先级高于对象池解析。
- 屏蔽规则只针对目标 CF，不影响其他设备正常通信。

### 8.4 SA 变更规则

- 若已屏蔽设备发生 `SA` 变化，只要 `ISO Name` 不变，屏蔽状态保持不变。
- `AddressManager` 收到 `onUpdate(fromSa, toSa)` 后，需要同步更新运行态屏蔽索引。

### 8.5 持久化规则

- 屏蔽列表需要本地持久化。
- 应在应用重启后仍然生效。
- 持久化内容至少包括：
  - `ISO Name`
  - 最近 `sa`
  - 厂商
  - 功能描述
  - 对象池摘要信息
  - 屏蔽时间

## 9. 交互要求

### 9.1 弹框文案建议

标题：

- 检测到异常 TC 设备

正文建议：

- 检测到地址为 `SA xx` 的 CF 正在发送 TC 对象池，但该对象池未解析到有效区段信息。
- 该设备可能干扰当前机具对象池加载与区段显示。
- 是否屏蔽该设备的 CAN 消息？

按钮：

- 左按钮：取消
- 右按钮：确认屏蔽

### 9.2 列表交互要求

- 每个屏蔽项单独显示。
- 每个屏蔽项提供“取消屏蔽”按钮。
- 取消屏蔽前建议有二次确认，避免误触。

## 10. 数据需求

### 10.1 屏蔽记录字段建议

| 字段 | 说明 |
| :--- | :--- |
| nameKey | 由 `ISO Name` 序列化得到的稳定主键 |
| lastSa | 最近一次识别到的 SA |
| addressClaim | 最近一次地址声明原始信息 |
| manufacturerCode | 厂商编码 |
| manufacturerName | 厂商名称 |
| deviceClass | 设备类 |
| functionCode | 功能码 |
| functionDesc | 功能描述 |
| objectPoolDesignator | 对象池设计名 |
| structureLabel | 结构标签 |
| uniqueLabel | 唯一标签 |
| reason | 屏蔽原因，固定为“对象池无有效区段信息” |
| blockedAt | 屏蔽时间 |
| lastSeenAt | 最近在线时间 |

### 10.2 数据来源

- `AddressManager.getDeviceBySa(sa)`：获取设备与 Name
- `AddressManager.getManufacturer(sa)`：获取厂商
- `AddressManager.getFunctionItem(sa)`：获取功能描述
- `TCObjectPoolManager.getDeviceObject()` 或待解析对象池摘要：获取对象池信息

## 11. 影响范围

### 11.1 TC 解析链路

需要在 TC 对象池相关消息入口增加屏蔽判断，避免被屏蔽设备继续污染当前单对象池流程。

### 11.2 UI 层

需要新增：

- 异常对象池提示弹框
- 设置页屏蔽列表入口
- 屏蔽列表展示与解禁交互

### 11.3 地址管理联动

需要与 `AddressManager` 联动，处理 `SA` 变化带来的运行态映射更新。

## 12. 风险与边界

### 12.1 已知边界

- 本方案是“黑名单规避”，不是“多对象池并行管理”的根治方案。
- 如果错误 CF 的对象池中也带有 section，则本方案不一定能自动识别。
- 如果用户错误屏蔽了真实机具，可能导致对象池无法加载，因此需要保留取消屏蔽入口。

### 12.2 实施风险

- 若屏蔽时机过晚，错误对象池可能已进入单例池并触发一次错误显示。
- 若只过滤对象池数据、不过滤相关激活或后续消息，可能出现状态不一致。
- 若 `ISO Name` 获取失败，需要定义降级策略；降级时不得仅长期依赖 `SA` 做持久屏蔽。

## 13. 验收标准

### 13.1 主流程验收

1. 当总线上存在某个发送 DDOP 但无有效 section 的 CF 时，系统能识别并弹出屏蔽提示。
2. 弹框中能展示 `SA`、地址信息、厂商/功能、对象池信息。
3. 用户点击“确认屏蔽”后，该 CF 不再参与后续 TC 对象池加载。
4. 正常机具对象池能恢复正常加载与显示。

### 13.2 屏蔽持久化验收

1. 用户确认屏蔽后，重启应用，屏蔽状态仍然有效。
2. 同一设备 `SA` 发生变化后，屏蔽仍然生效。
3. 未屏蔽设备不受影响。

### 13.3 设置页验收

1. 设置页存在“TC 对象池屏蔽列表”入口。
2. 能看到全部已屏蔽项。
3. 每个屏蔽项可单独取消屏蔽。
4. 取消屏蔽后，该设备再次发送对象池时可以重新参与流程，并可再次触发识别提示。

### 13.4 稳定性验收

1. 同一设备不会在一次连接过程中反复弹框。
2. 不会因屏蔽逻辑引入明显卡顿或高频日志刷屏。
3. 不会错误影响其他 CF 的正常对象池和 DDI 更新。

## 14. 后续建议

本期上线后，建议后续继续推进正式方案：

- 将 `TCObjectPoolManager` 从单对象池改为“按 CF / Name 维度管理多对象池”。
- 将对象池选择策略从“覆盖式更新”改为“候选池评估 + 当前激活池选择”。
- 将当前黑名单能力保留为兜底工具，而不是主路径依赖。

