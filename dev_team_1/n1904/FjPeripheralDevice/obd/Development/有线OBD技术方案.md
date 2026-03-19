# 有线 OBD 技术方案

> 需求来源：`../Requirements/有线 OBD 功能需求澄清文档.md`
> 开发规范：`n1904-dev-protocol`（四层分层架构）
> 实现模块：`D:\work\fjperipheraldevice\fjobd`（OBD 外设模块），未来在该模块下开发；n1904 app 通过依赖 fjobd 提供 UI 与业务集成。

---

## 一、功能与总体设计

### 1.1 功能目标

在 OBD 连接功能中新增有线 OBD 子模块，实现：

- 有线 OBD 独立页面、开关与状态管理
- CAN0 250K 串口实时监测
- 有数据即视为心跳正常，超过 6 秒无数据视为断连
- 连接状态、波特率与主界面小绿点展示
- 数据解析与上报复用无线 OBD 逻辑
- 与无线 OBD 的页面交互互斥控制
- 按固件类型区分串口占用策略：非 v8 固件保持与其他外置串口功能互斥，v8 固件下 ISOBUS 与有线 OBD 不因其他串口功能执行互斥关闭

### 1.2 范围与约束

| 项目 | 结论 |
|------|------|
| 适配设备 | 仅支持有线渠道：At2、AT2 MAX、F200、F100 |
| 设备形态 | 外置 OBD 设备 |
| 串口 | CAN0 |
| 波特率 | 250K（固定） |
| 总线协议 | 与 ISOBUS 共用 J1939 总线 |
| 串口占用规则 | 非 v8 固件下，与 ISOBUS 一样，和其他外置串口功能互斥；开启 OBD 前需先关闭其他占用该串口的功能。v8 固件下，ISOBUS 与 OBD 不需要因其他串口能力执行互斥关闭 |

### 1.3 架构分层与职责

| 层级 | 路径 | 有线 OBD 职责 |
|------|------|---------------|
| 显示层 | `com.fj.smartkit.app.visual` | OBD 连接页、有线页面、开关、状态、波特率、主界面绿点 |
| 业务层 | `com.fj.smartkit.app.business` | 有线/无线互斥规则、页面交互协调、固件分支策略判断 |
| 数据层 | `com.fj.smartkit.app.dataaccess` + `fjobd` | 串口监听、连接判定、数据解析与上报 |
| 集成层 | `com.fj.smartkit.app.common` | 串口工具、常量、通知桥接、`McuConfig.MAIN_BOARD_IS_V8` 固件识别 |

**fjobd 模块职责**：

- 打开/关闭 CAN0 250K 串口
- 监听串口数据并做连接状态判定
- 在开关关闭时停止数据处理
- 对外回调连接/断开状态
- 将有线数据接入既有 OBD 解析与上报链路
- 非 v8 固件下协调串口占用，在 OBD 启用前先释放其他外置串口功能
- v8 固件下跳过“关闭其他串口功能”前置动作，仅维护 OBD 自身启停与数据接收
- 通过 isobus 库读取 OBD 数据，并传入 OBD 开关状态决定是否需要打开串口

---

## 二、模块与包结构

### 2.1 fjobd 模块（FjPeripheralDevice）

```text
fjobd/
├── src/main/java/
│   └── com/fj/peripheral/obd/
│       ├── wired/
│       │   ├── WiredObdManager
│       │   ├── WiredObdSerialMonitor
│       │   ├── WiredObdPortCoordinator
│       │   ├── WiredObdConnectionState
│       │   └── IWiredObdCallback
│       └── common/
│           ├── ObdDataParser
│           ├── ObdDataReporter
│           ├── ObdSourceType
│           └── ObdConstants
```

### 2.2 app 模块（n1904 / com.fj.smartkit）

```text
app/src/main/java/com/fj/smartkit/app/
├── visual/
│   └── obd/
│       ├── ObdConnectionView
│       ├── ObdConnectionViewModel
│       ├── ObdConnectionRepository
│       └── uistatebean/
│           ├── WiredObdState
│           └── ObdTabState
├── dataaccess/
│   └── obd/
│       └── ObdRepository
└── visual/home/
    └── ...                    # 主界面绿点状态展示
```

---

## 三、核心接口与状态机

### 3.1 fjobd 对外接口

```java
public interface IWiredObdManager {
    void setEnabled(boolean enabled);
    boolean isEnabled();
    boolean isConnected();
    void setCallback(IWiredObdCallback callback);
    void startMonitor();
    void stopMonitor();
}
```

```java
public interface IWiredObdCallback {
    void onConnected();
    void onDisconnected(DisconnectReason reason);
}
```

```java
public enum DisconnectReason {
    SWITCH_OFF,
    HEARTBEAT_TIMEOUT,
    SERIAL_ERROR
}
```

```java
public interface IIsobusObdBridge {
    void setObdEnabled(boolean enabled);
    void setObdDataCallback(IObdDataCallback callback);
}

public interface IObdDataCallback {
    void onObdData(byte[] data);
}
```

```java
public final class SerialShareType {
    public static final int TYPE_ISOBUS = 21;
    public static final int TYPE_OBD = 22;
}
```

```java
boolean isV8Firmware = McuConfig.MAIN_BOARD_IS_V8;
```

### 3.2 连接判定规则

- 监听对象：CAN0 250K 串口
- 连接成功：收到任意有效 OBD 数据包
- 连接保持：持续收到数据包
- 断开连接：超过 6 秒未收到数据包
- 开关关闭：立即停止监听并回调断开

### 3.3 串口占用与 isobus 协作规则

- 有线 OBD 与无线 OBD 的互斥规则不变，继续在交互入口处拦截
- 非 v8 固件下，有线 OBD 与 ISOBUS 一样，和其他外置串口功能互斥
- 非 v8 固件下，当用户打开有线 OBD 开关时，需先关闭其他占用同一外置串口的功能，再进入 OBD 连接流程
- v8 固件下，不执行“关闭其他串口功能”的前置动作；ISOBUS 与有线 OBD 不因其他串口能力执行互斥关闭
- isobus 库需要通过回调方式返回 OBD 数据，供有线 OBD 接收和处理
- isobus 库需要接收 OBD 开关状态，据此判断当前是否需要打开串口
- 当 `obdEnabled == false` 时，不应为 OBD 维持串口打开状态
- 串口仲裁层建议新增独立的 `TYPE_OBD`，不要直接复用 `TYPE_ISOBUS` 作为当前占用类型
- 非 v8 固件下，`TYPE_OBD` 与 `TYPE_ISOBUS` 可复用同一套“关闭其他串口功能”的处理逻辑，但共享串口状态记录应保留 OBD 自身语义
- v8 固件下，`TYPE_OBD` 仍保留独立类型用于日志、状态记录和问题排查，但不触发 `closeOtherSerial(type)` 关闭分支
- 非 v8 固件下，若发生“关闭其他串口功能”动作，不额外增加用户可见提示

### 3.4 状态流转

```text
未连接
  -> 打开有线开关
  -> 监听串口
  -> 收到数据
  -> 已连接
  -> 6 秒无数据 / 串口异常 / 用户关闭开关
  -> 未连接
```

---

## 四、交互方案

### 4.1 页面结构

- 在 OBD 连接页新增“有线 OBD”独立页面，与无线 OBD 并列
- 页面内包含：
  - 有线 OBD 开关
  - 连接状态
  - 波特率展示

### 4.2 有线/无线互斥规则

#### 场景 1：有线开关已打开，用户点击无线 OBD 设备

- 不弹确认连接弹窗
- 不自动连接无线 OBD
- Toast 提示“请先关闭有线 OBD”

#### 场景 2：无线 OBD 已成功连接，用户点击有线 OBD 开关

- 不允许打开有线开关
- Toast 提示“请先断开无线 OBD 连接”
- 有线开关状态保持不变

#### 设计原则

- 只阻断当前操作，不自动替用户关闭另一侧能力
- 互斥控制优先发生在交互入口处，避免进入底层连接流程后再回滚
- 对于其他外置串口功能，非 v8 固件下由底层串口协调器先执行关闭，再进入 OBD 流程
- v8 固件下不新增“关闭其他串口功能”用户可感知交互

### 4.3 状态映射

| 场景 | switchOn | connected | baudRate | 首页绿点 | Toast |
|------|----------|-----------|----------|----------|-------|
| 初始/无设备 | false | false | `--` | 不显示 | 无 |
| 开关打开，等待数据 | true | false | `--` | 不显示 | 无 |
| 连接成功 | true | true | `250K` | 显示 | OBD连接成功 |
| 6 秒无数据断开 | true | false | `--` | 不显示 | OBD已断开连接 |
| 开关关闭 | false | false | `--` | 不显示 | 无 |

---

## 五、数据流与实现要点

### 5.1 连接数据流

```text
用户打开有线 OBD 开关
  -> ViewModel 检查无线 OBD 是否已连接
  -> 若已连接：Toast 提示并返回
  -> Repository 判断是否为 v8 固件
  -> 若非 v8：关闭其他占用该外置串口的功能
  -> 若 v8：跳过关闭其他串口功能动作
  -> Repository.setWiredEnabled(true)
  -> WiredObdManager.setEnabled(true)
  -> IIsobusObdBridge.setObdEnabled(true)
  -> IIsobusObdBridge.setObdDataCallback(callback)
  -> WiredObdManager.startMonitor()
  -> isobus 库通过回调推送 OBD 数据
  -> 收到有效数据
  -> onConnected()
  -> Repository 更新有线连接状态
  -> ViewModel 更新页面状态与首页绿点
```

### 5.2 断开数据流

```text
WiredObdSerialMonitor 超过 6 秒未收到数据
  -> onDisconnected(HEARTBEAT_TIMEOUT)
  -> Repository 更新为未连接
  -> ViewModel 更新页面状态
  -> 页面 Toast“OBD已断开连接”
  -> 首页移除绿点
```

### 5.3 开关关闭数据流

```text
用户关闭有线 OBD 开关
  -> Repository.setWiredEnabled(false)
  -> IIsobusObdBridge.setObdEnabled(false)
  -> WiredObdManager.stopMonitor()
  -> onDisconnected(SWITCH_OFF)
  -> 状态切换为未连接
  -> 不弹 Toast
```

### 5.4 数据解析与上报复用

- `ObdDataParser`、`ObdDataReporter` 与无线 OBD 共用
- 增加 `ObdSourceType.WIRED` / `ObdSourceType.WIRELESS`
- 有线数据到达时仅在 `wiredEnabled == true` 下处理
- 无线数据到达时仅在 `wirelessEnabled == true` 下处理
- 心跳判定直接复用“收到有效数据”的事实，不增加独立心跳报文解析
- 有线 OBD 原始数据来源改为 isobus 库通过回调推送的 OBD 数据

---

## 六、串口与总线策略

### 6.1 串口策略

- 固定监听 CAN0
- 固定波特率 250K
- 不提供运行时切换串口和波特率能力
- 使用 `McuConfig.MAIN_BOARD_IS_V8` 作为固件判断入口，用于区分 v8 / 非 v8 的串口协调策略

### 6.2 与其他外置串口功能互斥策略

- 非 v8 固件下，有线 OBD 与 ISOBUS 一样，和其他外置串口功能互斥
- 非 v8 固件下，OBD 开关打开时，需先关闭其他占用同一外置串口的功能
- 非 v8 固件下，串口释放完成后，OBD 才能申请并开始使用该串口
- v8 固件下，ISOBUS 与有线 OBD 不需要因其他串口能力执行互斥关闭
- v8 固件下，不调用关闭其他串口能力的统一入口，不阻断有线 OBD 启用流程

### 6.3 isobus 库协作要求

- isobus 库需提供 OBD 数据回调注册入口，供有线 OBD 接收数据
- isobus 库需提供 OBD 开关状态入口，用于判断是否需要打开串口
- 当 OBD 开关关闭时，isobus 库应支持不再为 OBD 打开或维持串口
- 如 isobus 库内部也存在串口互斥逻辑，需同步增加 v8 固件豁免判断，避免应用层已放开但库内仍误拦截

### 6.4 风险与建议

- 需确认“其他外置串口功能”清单及统一关闭入口
- 需确认串口关闭到 OBD 接管之间是否存在状态切换时延
- 需确认回调线程模型以及跨线程分发方式，避免阻塞串口数据处理
- 建议复用现有 `SerialManager.closeOtherSerial(type)` 的仲裁思路，为 OBD 增加独立的 `TYPE_OBD`
- `TYPE_OBD` 不直接传 `TYPE_ISOBUS`，避免 `CorrectionSource.setShareSerialMode(type)`、日志、状态判断等链路误把当前模式识别为 ISOBUS
- 如需减少重复代码，可让 `TYPE_OBD` 与 `TYPE_ISOBUS` 在非 v8 固件下进入同一个私有关闭分支，复用相同的串口释放逻辑
- v8 固件识别统一采用 `McuConfig.MAIN_BOARD_IS_V8`，app、fjobd、isobus 相关分支需保持一致

---

## 七、测试建议

### 7.1 功能验证

- 打开有线开关后，收到数据包可成功进入已连接状态
- 连接成功后主界面显示小绿点
- 超过 6 秒无数据时显示未连接并 Toast 提示断开
- 关闭开关后立即停止监听且不弹 Toast

### 7.2 互斥验证

- 有线开关已打开时，点击无线设备仅弹互斥 Toast，不出现确认连接弹窗
- 无线已连接时，点击有线开关仅弹互斥 Toast，有线状态不变

### 7.3 共口验证

- 非 v8 固件下，参考 `SerialManager.java` 的 `closeOtherSerial(type)` 机制验证 OBD 串口接管行为
- 非 v8 固件下，验证新增 `TYPE_OBD` 后，打开 OBD 时是否会复用与 `TYPE_ISOBUS` 一致的串口关闭逻辑，关闭以下能力：
  - 雷达速度输出：调用关闭动作后，速度输出停止，相关开关状态同步关闭
  - 外置电台 RTK：外置电台连接关闭；若当前工作模式为基站，验证是否按现有逻辑恢复默认网络连接
  - 外置蓝牙 RTK：外置蓝牙连接关闭；若当前工作模式为外置蓝牙，验证是否按现有逻辑恢复默认网络连接
  - ISOBUS：VT/TC 能力关闭，ISOBUS 中间件关闭，串口释放
  - 喷药：喷药界面关闭，CAN 消息回调移除；若与 ISOBUS 关联，验证相关状态同步关闭
- v8 固件下，验证打开 OBD 时不会触发 `closeOtherSerial(type)` 对其他串口功能的关闭动作
- v8 固件下，验证 ISOBUS 与 OBD 在其他串口功能已开启时仍可按预期工作，不出现额外互斥 Toast 或强制关闭
- 验证 OBD 开关打开后，串口占用状态是否切换到 OBD 对应模式，避免与 `CorrectionSource.setShareSerialMode(type)` 等共享串口状态管理逻辑冲突
- 验证共享串口状态记录、日志埋点、问题排查信息中，当前模式显示为 `TYPE_OBD` 而不是 `TYPE_ISOBUS`
- 验证 OBD 关闭后，串口已被释放，且不会错误触发其他串口功能自动恢复；是否恢复其他功能按现有产品规则执行
- 验证在“其他功能关闭中”或“关闭失败”场景下，非 v8 固件会阻止 OBD 继续启用，并给出明确日志或提示

---

## 八、待补充实现细节

- “有效 OBD 数据包”的判定规则
- 主界面绿点与页面状态的数据同步链路
- 其他串口功能的统一关闭接口
- isobus 库 OBD 数据回调接口定义与线程约束
- `McuConfig.MAIN_BOARD_IS_V8` 的读取时机与异常兜底策略

---

## 九、相关文档

- `../Requirements/有线 OBD 功能需求澄清文档.md`
- 无线 OBD 解析与上报实现
- `n1904-dev-protocol`

---

*文档版本：1.4 | 同步适配机型与有线互斥提示文案*
