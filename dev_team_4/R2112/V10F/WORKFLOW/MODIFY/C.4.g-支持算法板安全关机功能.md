# 修改说明

## Plan
- plan 文件：`WORKFLOW/PLAN/C.4.g-支持算法板安全关机功能.md`
- 架构说明：`code/代码说明.md`

## 实施内容
- 在 SC206E 与 RK3588 的现有板间串口协议中新增 `0x0106` 安全关机命令，保持原协议头、ACK 机制和数据格式不变。
- 在接口板侧新增 `LIDAR_prepare_rk3588_shutdown()`，统一封装“发送关机命令 + 等待 ACK + 固定保护等待 + 超时容错继续关机”。
- 将接口板三个主要关机入口接入该公共函数：
  - 上位机/APP 下发 `DEV_SHUTDOWN_SET` 的普通关机场景
  - 低电量自动关机
  - 按键长按关机
- 在算法板 `io_services` 中为 `0x0106` 增加处理分支，流程为“回 ACK -> 短暂延时 -> 调用 `/usr/local/bin/fj_execute shutdown`”。
- 在 RK3588 根文件系统脚本 `fj_execute` 中新增 `shutdown` 分支，执行 `sync` 后走 `shutdown -P now`。

## 涉及文件
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.h`
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.c`
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_api.c`
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/common/fj_power.c`
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/tools/key_proc/key_proc.c`
- `code/RK3588/io_services/src/communication/communication_module.hpp`
- `code/RK3588/io_services/src/communication/communication_module.cpp`
- `code/RK3588/rootfs_data/rk3588/r2112/usr/local/bin/fj_execute`

## 与 Plan 对应关系
- Plan 中“新增 `LIDAR_CMD_INFORM_SHUTDOWN = 0x0106`”已落地到 SC206E 和 RK3588 两侧协议枚举。
- Plan 中“接口板在自身 `dev_shutdown` 前先通知 RK3588 并等待保护时间”已通过 `LIDAR_prepare_rk3588_shutdown()` 落地，并接入 3 个主要关机入口。
- Plan 中“算法板收到命令后先回 ACK 再发起关机”已在 `communication_module.cpp` 落地。
- Plan 中“`fj_execute` 新增 `shutdown/poweroff` 分支”已通过新增 `shutdown)` 分支落地。

## 复用说明
- 复用了 SC206E 现有的 `LIDAR_command_with_ack()`、`LIDAR_cmd_proc()` 和串口协议封装，不新增通信链路。
- 复用了 RK3588 现有的 `msgProc()` 命令分发、`HandleAppSetRequestACK()` ACK 回包逻辑和原有 `fj_execute` 脚本入口模式。
- 关机入口改动保持最小化，仅在原 `dev_shutdown` 前插入统一辅助函数，未改动既有关机脚本流程。

## 验证结果
- 已执行：`bash -n code/RK3588/rootfs_data/rk3588/r2112/usr/local/bin/fj_execute`
- 已执行：关键符号链路检查，确认 `0x0106`、SC206E 三个关机入口、RK3588 命令分支和脚本入口已全部接通。
- 未执行：SC206E `fjservice` 编译
- 未执行：RK3588 `io_services` 编译
- 未执行：真机串口联调、关机时序验证、老版本兼容性验证

## 风险与待确认事项
- 当前实现中的 ACK 只能证明 RK3588 已收到应用层命令，不能严格证明 Linux 已完成安全停机；本次按 plan 采用“ACK + 固定 5 秒保护等待”的最小可实现方案。
- `DEV_SHUTDOWN_SET` 中的“重启”分支保持原行为，未额外增加 RK3588 安全关机；这与 plan 中“是否重启也要先安全关停 RK3588”属于待确认项。
- 固定等待时间当前配置为 5 秒，若产品存在更长卸载时间或底层强制掉电时序，需要结合真机测试再调整。
