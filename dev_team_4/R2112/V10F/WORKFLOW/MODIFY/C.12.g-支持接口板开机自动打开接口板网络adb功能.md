# 修改说明

## Plan
- plan 文件：`WORKFLOW/PLAN/C.12.g-支持接口板开机自动打开接口板网络adb功能.md`

## 实施内容
- 在 `fjservice` 主启动流程中增加 `/data/debug` 检测。
- 当 `/data/debug` 存在时，启动完成后调用现有 `net_adbd_enable(1)`，统一复用手簿已在用的网络 ADB 打开链路。

## 涉及文件
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_main.c`
  - 在 `main_entry()` 中 `wifi_power_on_connect()` 后增加 `/data/debug` 判断。
  - 命中调试态时调用 `net_adbd_enable(1)`，带起网络 ADB、SSH 和对应状态同步。

## 与 Plan 对应关系
- 对应 plan 第 3.2 节“建议仅修改 `fj_main.c`”。
- 调用点放在 `wifi_power_on_connect()` 后，符合 plan 推荐挂点。
- 未修改 `host/fj_host.c`、`etc/shell/fj_execute`、`etc/init.d/S30BoardInit`，保持最小改动。

## 复用说明
- 复用 `host/fj_host.c` 中现有 `net_adbd_enable()` 统一入口。
- 间接复用 `etc/shell/fj_execute` 中 `net_adbd_en_func()`、`sshd_enable_func()` 和现有防火墙/进程拉起逻辑。
- 继续沿用 `fj_main.c` 内已有的 `/data/debug` 调试态判断模式。

## 验证结果
- 已执行：检查 `fj_main.c` 现有启动链路与 `net_adbd_enable()` 实现，确认本次改动仅新增一个开机触发点。
- 已执行：`git diff --check -- code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_main.c`
- 未执行：整仓编译、真机重启验证。
- 未执行原因：当前会话未进入 SC206E 工程编译/设备环境，无法完成设备侧启动与端口规则验收。

## 风险与待确认事项
- `/data/debug` 存在且其他链路也触发 `net_adbd_en 1` 时，仍可能重复插入 iptables 规则；本次按 plan 保持现状，不扩展去重逻辑。
- 设备侧仍需实际确认 SSH 配置文件与密钥产物完整，避免 `sshd_enable_func()` 执行失败。
