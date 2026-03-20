# lastpath_26.1_补充说明_技术方案

## 1. 补充需求目标

为保证用户在计亩作业过程中临时开启 `lastpath` 时仍可复用当前最近一段作业轨迹，新增如下规则：

- 当用户未开启 `lastpath` 功能，但已开启计亩作业时，App 仍需在内存中持续保留“最近一段计亩轨迹”。
- 该轨迹在 `lastpath` 未开启期间仅作为临时轨迹存在，不创建 `LastPath` 数据库记录，不落盘，不参与任务恢复。
- 如果用户在计亩过程中开启了 `lastpath`，则按原流程继续创建 `lastpath` 线。
- 若用户在“切换任务”或“关闭 App”之前开启了 `lastpath`，则需将当前内存中的最近一段计亩轨迹转换为 `lastpath` 轨迹，并立即补齐持久化保存流程。
- 若用户直到切换任务、退出应用、任务结束时仍未开启 `lastpath`，则该临时轨迹直接丢弃，不做任何持久化。
- 未开启 `lastpath` 时，缓存在内存中的 `lastpath` 线也会参与曲线抽稀计算。
- 未开启 `lastpath` 时，如果用户计亩轨迹过长（抽稀后的点超过 `1w`），则会按开启 `lastpath` 的逻辑拆分成一条新的 `lastpath` 线。此时内存中缓存的 `lastpath` 轨迹数会大于 `1`，满足落盘规则时会都落盘。

## 2. 状态补充定义

建议在现有状态机基础上增加“临时计亩轨迹”概念，用于区分是否具备 `lastpath` 资格。

### 2.1 轨迹类型

- `List<List<ILatLng>> tmpLatlngList`：用户未开启 `lastpath`、但处于计亩中的最近一段轨迹，仅存在于内存，计亩轨迹过长时会存在多条。
- `List<LastPathModels.Curve>`：用户已开启 `lastpath` 后的正式轨迹，可参与算法计算、任务恢复和数据库持久化。

### 2.2 状态流转

1. 用户开始计亩，若此时 `lastpath=OFF`：
   - 创建 `List<ILatLng>`，并存入 `tmpLatlngList` 中。
   - 按 `0.3m/点` 采样写入内存缓冲区。
2. 如果 `tmpLatlngList` 点大于 `1w`，则重新创建新的 `List<ILatLng>`，并存入 `List<List<ILatLng>>` 中。
3. 用户在该段轨迹尚未失效前开启 `lastpath`：
   - 将当前 `List<List<ILatLng>>` 升级为 `LastPathModels.Curve`。
   - 补建数据库记录、文件记录，并加入 `List<LastPathModels.Curve>`。
4. 用户切换任务、关闭 App、结束任务时若 `lastpath` 仍为 `OFF`：
   - 直接释放 `tmpLatlngList` 内存数据。
5. 用户开启 `lastpath` 后的新轨迹：
   - 按既有 `LastPath` 正常录制与落盘逻辑执行。

## 3. 数据存储补充方案

### 3.1 内存模型调整

新增 `List<List<ILatLng>> tmpLatlngList`，用于存放当前计亩轨迹的 `lastpath` 线段。

### 3.2 持久化边界

- `List<List<ILatLng>> tmpLatlngList` 不写数据库，不写轨迹文件，不走 `10` 秒定时落盘。
- 只有在用户显式开启 `lastpath` 后，才将内存中的轨迹一次性转存为正式 `LastPath`。
- 转存成功后：
  - 创建 `last_path` 表记录。
  - 生成轨迹文件并写入当前完整点集。
  - 加入 `List<LastPathModels.Curve>`。
  - 后续继续按既有 `10` 秒增量持久化机制处理。

这样可以确保该补充需求满足“未开启 `lastpath` 不持久化”的约束，同时避免在功能关闭时产生无效磁盘写入。

## 4. 关键业务逻辑补充

### 4.1 轨迹录制逻辑

补充录制判定：

- 点击“开始/继续计亩”时：
  - 若 `lastpath=ON`，沿用现有 `LastPath` 录制逻辑。
  - 若 `lastpath=OFF`，创建或重置 `List<ILatLng>`，仅在内存采样。

### 4.2 LastPath 延迟开启逻辑

新增 `lastpath` 开关开启时的处理流程：

1. 判断当前是否存在未结束且有效的 `tmpLatlngList`。
2. 若存在：
   - 校验轨迹点数量是否达到最小可用门槛（建议不少于 `2` 个有效点，具体按算法要求定）。
   - 将 `tmpLatlngList` 转换为 `LastPath` 对象，同时转换成算法对象 `LastPathModels.Curve` 参与算法计算。
   - 立即执行一次完整持久化。
   - 按现有逻辑参与后续路径生成。
3. 若不存在：
   - 仅更新 `lastpath` 开关状态，等待后续新的正式轨迹录制。

### 4.3 切换任务/关闭 App 逻辑

在以下时机增加统一收口逻辑：

- 切换任务前。
- App 进程正常退出前。
- 用户主动结束当前作业前。

处理规则：

- 若存在 `tmpLatlngList` 且 `lastpath=OFF`：
  - 直接丢弃，不保存。
- 若存在 `tmpLatlngList` 且 `lastpath=ON`：
  - 先执行“临时轨迹转正式 `LastPath`”。
  - 转存成功后再执行任务切换或退出流程。

### 4.4 恢复逻辑

- 任务恢复时仅加载已持久化的 `LastPath`。
- `tmpLatlngList` 不参与恢复。
- 因此“用户未开启 `lastpath` 时录制的计亩轨迹”在重启后不可恢复，属于预期行为。

## 5. 接口与实现

功能实现均在目前现有功能上添加，不涉及新的对外接口。
