# 验收测试用例

## 用例信息
- 对应 plan：`WORKFLOW/PLAN/C.12.g-支持接口板开机自动打开接口板网络adb功能.md`
- 测试对象：接口板 `fjservice` 开机自动打开网络 ADB 能力
- 测试环境：SC206E 设备，具备串口/ssh/adb/iptables 查询能力

## 用例 1：存在 `/data/debug` 时开机自动打开网络 ADB 与 SSH
- 前置条件：设备中存在 `/data/debug` 文件。
- 步骤 1：重启接口板并等待 `fjservice` 启动完成。
- 步骤 2：执行 `getprop service.adb.tcp.port`。
- 步骤 3：执行 `ps | grep adbd`。
- 步骤 4：执行 `pidof sshd`。
- 步骤 5：执行 `iptables -S INPUT | grep 5555`。
- 步骤 6：执行 `iptables -S INPUT | grep 1922`。
- 步骤 7：通过手簿读取网络 ADB 状态字段。
- 预期结果：
  - `service.adb.tcp.port` 为 `5555`。
  - 可见 `adbd` 相关进程。
  - `sshd` 进程存在。
  - INPUT 链存在 5555 和 1922 放行规则。
  - 手簿状态显示网络 ADB 已打开。

## 用例 2：不存在 `/data/debug` 时不自动打开网络 ADB
- 前置条件：删除 `/data/debug` 文件。
- 步骤 1：重启接口板并等待 `fjservice` 启动完成。
- 步骤 2：执行 `getprop service.adb.tcp.port`。
- 步骤 3：执行 `pidof sshd`。
- 步骤 4：执行 `iptables -S INPUT | grep 5555`。
- 步骤 5：通过手簿读取网络 ADB 状态字段。
- 预期结果：
  - 不自动打开网络 ADB 监听端口。
  - 不自动拉起 SSH。
  - 不存在新增的 5555 放行规则。
  - 手簿状态显示关闭。

## 用例 3：手簿原有网络 ADB 开关功能不回归
- 前置条件：设备正常启动，手簿与接口板通信正常。
- 步骤 1：在手簿上执行“打开网络 ADB”。
- 步骤 2：检查 `service.adb.tcp.port`、`adbd`、`sshd` 和防火墙规则。
- 步骤 3：在手簿上执行“关闭网络 ADB”。
- 步骤 4：再次检查 `service.adb.tcp.port`、`adbd`、`sshd` 和防火墙规则。
- 预期结果：
  - 打开操作后，网络 ADB 与 SSH 正常拉起。
  - 关闭操作后，网络 ADB 与 SSH 按既有逻辑关闭。
  - 手簿状态显示与真实状态一致。

## 用例 4：Type-C 插拔场景不回归
- 前置条件：分别准备 `/data/debug` 存在和不存在两种场景。
- 步骤 1：设备启动后插入 Type-C。
- 步骤 2：检查 `adbd` 拉起行为。
- 步骤 3：拔出并再次插入 Type-C，重复检查。
- 预期结果：
  - 调试态下仍按既有逻辑启动 `adbd`。
  - 非调试态/工厂态行为不发生异常回归。

## 用例 5：工厂模式下 ADB 行为不回归
- 前置条件：设备进入工厂模式，且 `/data/debug` 不存在。
- 步骤 1：重启设备。
- 步骤 2：检查 Type-C 插入后的 `adbd` 启动行为。
- 预期结果：
  - 工厂模式仍保持原有 ADB 行为，不受本次开机自动打开网络 ADB 逻辑影响。
