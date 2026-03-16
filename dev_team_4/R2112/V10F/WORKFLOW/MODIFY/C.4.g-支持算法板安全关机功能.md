# 修改说明

## Plan

- plan 文件：`WORKFLOW/PLAN/C.4.g-支持算法板安全关机功能.md`
- 架构说明：`code/代码说明.md`

## 实施内容

- 复核了 `code/代码说明.md`、plan 和现有实现，确认主链路 `0x0106 + ACK + 固定保护等待 + 超时容错继续关机` 已在仓库中存在。
- 在接口板充电模式掉电路径补充 `LIDAR_prepare_rk3588_shutdown()`，避免该隐藏关机入口绕过算法板安全关机通知。
- 在算法板 `LIDAR_CMD_INFORM_SHUTDOWN` 分支补充日志与命令返回值检查，明确表达“先回 ACK，再等待 200ms 保护 ACK 发送，再执行系统关机”的时序。
- 在执行 SC206E 编译时，修复了现有代码中的编译阻塞项：补齐 `SIGNUM_RK3588_SHUTDOWN` 的 C 宏定义和 shell 常量定义，使脚本与 `fjservice` 信号处理保持一致。

## 涉及文件

- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/charge/fj_charge.c`
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_main.h`
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/shell/fj_execute`
- `code/RK3588/io_services/src/communication/communication_module.cpp`

## 与 Plan 对应关系

- Plan 中“接口板关机前统一通知 RK3588”原先已覆盖普通关机、低电量关机和长按关机；本次补充了充电模式下拔掉 Type-C 的掉电路径，减少遗漏入口。
- Plan 中“算法板收到命令后先回 ACK，再触发 Linux 标准关机”原先已实现；本次通过日志和返回值检查强化了该时序的可观测性，便于联调和故障定位。
- 本次编译额外发现并修复了 `SIGNUM_RK3588_SHUTDOWN` 未定义的问题，否则无法生成 SC206E 调试包；该修复属于保证 plan 相关关机信号链可编译、可交付的必要改动。
- Plan 中关于 `key_proc` 需经 `signum_proc_entry` 转发的描述与当前仓库现状不一致。当前长按关机逻辑位于 `fjservice/tools/key_proc` 内部，已可直接复用公共函数，本次未按该条做跨进程改造。

## 复用说明

- 复用了接口板现有的 `LIDAR_prepare_rk3588_shutdown()`，未新增第二通信通道或新依赖。
- 复用了现有信号处理框架，仅补齐缺失的 `SIGNUM_RK3588_SHUTDOWN` 宏和值定义。
- 复用了算法板现有的 `HandleAppSetRequestACK()` 和 `/usr/local/bin/fj_execute shutdown` 脚本入口，只补充最小日志与错误检查。

## 验证结果

- 已执行：`git diff --check -- code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/charge/fj_charge.c code/RK3588/io_services/src/communication/communication_module.cpp`
- 已执行：针对修改点的 diff 复核与代码片段检查，确认充电模式掉电路径已调用 `LIDAR_prepare_rk3588_shutdown()`，算法板 `0x0106` 分支已增加 ACK 保护日志和返回值检查。
- 已执行：SC206E `fjservice` 编译，生成 `output/etc.tar.gz`
- 已执行：RK3588 `io_services` 编译，生成 `build_aarch64_Release/io_services`
- 已执行：RK3588 rootfs `.deb` 打包，生成 `fj-a4-r2112-202603161214-v1.0.4.1-3522e06102ee2339f693534cf9648997.deb`
- 未执行：板级串口联调、真实掉电时序验证

## 风险与待确认事项

- 当前 ACK 仍只能证明算法板应用层已接收关机命令，不能严格证明 Linux 已完全完成卸载和关机。
- 充电模式下算法板是否始终上电，仍需板级联调确认；本次修改按“若已上电则先通知”的保守策略处理。
- Plan 中提到的重启场景是否也要求先让算法板安全关机，当前仍未变更，需产品侧明确。
