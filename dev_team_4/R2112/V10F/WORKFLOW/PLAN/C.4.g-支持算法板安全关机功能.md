# C.4.g-支持算法板安全关机功能

## 1. 需求摘要

### 1.1 原始需求

接口板 `SC206E` 与算法板 `RK3588` 通过一路串口通信。在接口板关机前，需要先给算法板发送命令，让算法板先执行安全关机，再对算法板下电，降低文件或文件系统损坏风险。

### 1.2 已验证事实

- 仓库架构说明使用 [code/代码说明.md](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/代码说明.md)。
- 接口板主业务应用位于 `code/SC206E/.../fjservice`，算法板业务服务位于 `code/RK3588/io_services`，算法板打包工程位于 `code/RK3588/rootfs_data`。
- 双板之间已经存在板间串口协议。接口板协议枚举位于 [fj_lidar.h](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.h)，算法板协议枚举位于 [communication_module.hpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.hpp)。
- 当前仓库中已经可以定位到 `0x0101` 到 `0x0106` 命令枚举，其中 `0x0105` 为重启，`0x0106` 为安全关机。
- 算法板串口命令处理位于 [communication_module.cpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.cpp)，且存在 `LIDAR_CMD_INFORM_SHUTDOWN` 分支。
- 算法板脚本入口位于 [fj_execute](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/rootfs_data/rk3588/r2112/usr/local/bin/fj_execute)，仓库检索已能定位 `reboot)` 和 `shutdown -P now`。
- 接口板现有关机入口至少包括：
  - 上位机或 APP 下发 `DEV_SHUTDOWN_SET`，见 [fj_api.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_api.c)
  - 低电量自动关机，见 [fj_power.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/common/fj_power.c)
  - 长按按键关机，见 [key_proc.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/tools/key_proc/key_proc.c)
- 接口板关机脚本位于 [SC206E fj_execute](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/shell/fj_execute)，其中 `dev_shutdown` 最终执行 `shutdown -P now`。
- 接口板启动脚本 [S30BoardInit](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/init.d/S30BoardInit) 中存在 `rk3588PowerOn`，说明 RK3588 受整机关机上电影响。

### 1.3 推断性假设

- PRD 中的“给算法板下电”更接近整机供电链路导致的算法板失电，而不是本次新增一个独立的 RK3588 断电 GPIO 控制接口。
- 本需求应优先复用现有串口协议、ACK 机制和脚本入口，不新增第二通信通道、不引入新依赖。

### 1.4 未闭合需求缺口

- PRD 没有量化“安全关机完成”的判定条件。仅收到 ACK 不能严格证明 Linux 已完全完成卸载和关机。
- PRD 没有给出接口板等待算法板的超时时间、保护等待时长、失败后是否允许强制关机的策略。
- PRD 没有明确“重启”场景是否也要求先执行算法板安全关机。

## 2. 当前架构与相关模块

### 2.1 硬件范围

- 接口板：`SC206E / QCM2290 Linux`
- 算法板：`RK3588 Linux`
- 板间链路：一路 UART 串口
- 关联系统：接口板应用 `fjservice`、算法板应用 `io_services`、算法板 rootfs 打包脚本 `fj_execute`

### 2.2 软件范围

- 接口板协议封装与收发：`fj_lidar.*`
- 接口板关机入口：`fj_api.c`、`fj_power.c`、`tools/key_proc/key_proc.c`
- 算法板协议分发：`communication_module.*`
- 算法板关机脚本：`rootfs_data/rk3588/r2112/usr/local/bin/fj_execute`

### 2.3 模块边界与复用约束

- 本需求优先复用现有板间串口协议、ACK 回包逻辑、命令分发框架和脚本入口。
- 新 skill 明确约束：`keyservice` 不能直接调用 `fjservice` 函数，若跨该边界必须通过信号量并在 `signum_proc_entry` 中处理。
- 目前仓库中本次需求相关的长按关机路径定位在 `fjservice/tools/key_proc/key_proc.c`，不是单独的 `keyservice` 进程边界。
- 因此当前最小改动方案可以直接在 `fjservice` 内部统一封装关机前动作；如果后续产品要求改为独立 `keyservice` 触发，则必须补充“信号发送 -> `signum_proc_entry` 回调 -> `fjservice` 处理”的职责路径。

## 3. 硬件与运行时假设

### 3.1 建议采用的运行时契约

- 接口板关机前先向算法板发送安全关机命令。
- 算法板收到命令后先回 ACK，再触发 Linux 标准关机。
- 接口板收到 ACK 后等待固定保护时间，再继续自身 `dev_shutdown`。
- 若超时未收到 ACK，接口板记录错误日志后继续本机关机，避免整机无法关机。

### 3.2 推荐时序参数

- ACK 等待超时：`1s` 到 `3s`
- ACK 后保护等待：`5s` 到 `15s`

说明：

- 以上区间属于工程建议，不是 PRD 已确认要求。
- 最终值应由板级实测、文件系统写盘压力测试和供电掉电时序联合确认。

### 3.3 无法仅靠软件闭环的部分

- 若产品必须满足“确认算法板已经完全关机后才能掉电”，则软件层 ACK 不够，需要补充硬件反馈、PMIC 状态或其他关机完成信号。
- 在当前仓库证据下，更可执行的表述应是“通知安全关机并留出保护等待时间”，而不是“严格确认对端已完成关机”。

## 4. 受影响文件与预期改动

### 4.1 接口板侧

- [fj_lidar.h](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.h)
  - 保持或补充 `LIDAR_CMD_INFORM_SHUTDOWN = 0x0106`
  - 声明统一的算法板关机准备接口，例如 `LIDAR_prepare_rk3588_shutdown()`
  - 如采用固定等待策略，定义 ACK 超时和保护等待常量

- [fj_lidar.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.c)
  - 复用现有命令发送与 ACK 处理框架
  - 实现“发送安全关机命令 + 等待 ACK + 容错日志 + 保护等待”的公共函数
  - 确保 `0x0106` 的 ACK 能被现有命令处理逻辑识别

- [fj_api.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_api.c)
  - 在 `DEV_SHUTDOWN_SET` 的关机场景中，于执行 `/data/etc/shell/fj_execute dev_shutdown` 前插入算法板安全关机动作
  - 若该分支同时承担“重启”语义，需要在方案评审时明确是否同步处理

- [fj_power.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/common/fj_power.c)
  - 在低电量自动关机路径复用同一公共函数，避免形成遗漏入口

- [key_proc.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/tools/key_proc/key_proc.c)
  - 在长按按键关机路径不能复用同一公共函数
  - keyservice应用需要通过发送信号，fjservice进程在收到信号后，在回调函数signum_proc_entry中再去调用同一公共函数

bud
### 4.2 算法板侧

- [communication_module.hpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.hpp)
  - 保持或补充 `LIDAR_CMD_INFORM_SHUTDOWN = 0x0106`

- [communication_module.cpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.cpp)
  - 在 `msgProc()` 中处理 `0x0106`
  - 推荐顺序：记录日志 -> 回 ACK -> 短暂延时 -> 调用 `/usr/local/bin/fj_execute shutdown`
  - 延时的目的应明确为保护 ACK 发送完整性，而不是代替完整关机确认

- [fj_execute](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/rootfs_data/rk3588/r2112/usr/local/bin/fj_execute)
  - 增加 `shutdown)` 分支
  - 推荐执行 `sync` 后走 `shutdown -P now`
  - 不建议用强制掉电或跳过标准收尾的方式替代

## 5. 控制流程、状态机或协议影响

### 5.1 目标控制流程

1. `SC206E` 某个关机入口触发
2. 接口板进入关机准备阶段
3. 接口板向 `RK3588` 发送 `0x0106` 安全关机命令
4. `RK3588 io_services` 收到命令后立即回 ACK
5. `RK3588` 进入 Linux 安全关机流程
6. `SC206E` 收到 ACK 后等待固定保护时间
7. `SC206E` 执行 `/data/etc/shell/fj_execute dev_shutdown`
8. 整机关机导致 `RK3588` 最终失电

### 5.2 状态迁移

- 接口板：
  - 正常运行 -> 关机准备 -> 等待算法板 ACK -> 保护等待 -> 本机关机

- 算法板：
  - 正常运行 -> 收到安全关机命令 -> ACK 已发送 -> 执行系统关机 -> 失电

### 5.3 异常分支

- 串口异常或算法板未回 ACK
  - 建议：记录错误日志并继续本机关机
  - 原因：若阻塞关机，可能导致整机处于不可恢复的半死状态

- 算法板已回 ACK 但未在保护窗口内完全关机
  - 当前只能通过保护等待降低风险，无法在现有软件架构下严格闭环

## 6. 数据契约与兼容性影响

### 6.1 协议影响

- 新增或保持命令字：`0x0106`
- 数据载荷可保持为 `0` 字节
- 继续复用当前帧头、长度、ACK 机制和现有协议解析逻辑

### 6.2 兼容性影响

- 接口板新、算法板旧：
  - 旧算法板可能不识别 `0x0106`
  - 接口板必须容忍超时并继续本机关机

- 算法板新、接口板旧：
  - 对现网行为无破坏

### 6.3 发布联动建议

- 该能力应按“接口板 + 算法板配套版本”发布
- 发布说明中应明确：只有双端都支持 `0x0106` 时，关机保护链路才完整生效

## 7. 资源与时序影响

### 7.1 资源影响

- Flash 与磁盘脚本体积增加极小
- RAM 与 CPU 影响可忽略
- 串口额外流量仅为一帧命令和一帧 ACK

### 7.2 时序影响

- 关机总时长会增加：
  - 串口 ACK 等待时间
  - ACK 后的固定保护等待时间
- 这部分对用户可见，需在测试中确认是否可接受

### 7.3 可靠性影响

- 本需求会改善对端突然掉电导致的文件系统损坏概率
- 但若保护窗口过短、算法板写盘负载过高或底层电源提前切断，风险仍可能残留

## 8. 验证计划

### 8.1 需求到模块到测试项追踪

| 需求点 | 代码模块 | 验证项 |
| --- | --- | --- |
| 接口板关机前通知算法板 | `fj_lidar.*` | 串口抓包确认发出 `0x0106` |
| 算法板收到后回 ACK | `communication_module.*` | 串口抓包确认 ACK 返回 |
| 算法板收到后执行关机脚本 | `communication_module.cpp` + `fj_execute` | 查看 `io_services` 和系统日志，确认进入 shutdown |
| 接口板在等待后再继续本机关机 | `fj_api.c` `fj_power.c` `key_proc.c` | 校验日志时序和执行顺序 |
| 老版本算法板兼容 | `fjservice` | 关闭 `0x0106` 支持时，验证接口板超时后仍能关机 |

### 8.2 必做测试场景

- 上位机或 APP 发起正常关机
- 低电量自动关机
- 长按按键关机
- 算法板串口断开或算法板无响应
- 算法板处于高 IO 写盘状态时关机
- 接口板新版本配合算法板旧版本的兼容性验证

### 8.3 构建与交付验证

- 重新编译接口板 `fjservice`
- 重新编译算法板 `io_services`
- 重新打包 `rootfs_data` 的 `deb`
- 回归现有 `0x0101` 到 `0x0105` 命令，避免协议分支回归

### 8.4 只能依赖板级或联调验证的项目

- 真实掉电窗口下的文件系统完整性验证
- 保护等待时间是否足够
- 整机关机时序与供电链路是否存在外部强制掉电截断

## 9. 风险、歧义点与后续待确认问题

### 9.1 已识别风险

- PRD 把“收到安全关机命令”与“已安全关机完成”混在一起表达，当前软件条件只能可靠完成前者。
- 关机入口分散在多个文件，若漏改任一路径，行为会不一致。
- 双端版本不同步时，功能会退化为“接口板直接超时继续关机”。

### 9.2 需要产品或系统侧确认的问题

- ACK 超时时间取值
- ACK 后保护等待时间取值
- 超时后是否允许继续本机关机
- “重启”场景是否也必须先让算法板执行安全关机
- 是否存在硬件级关机完成反馈或 PMIC 状态可供软件读取

### 9.3 建议结论

- 如果当前目标是最小可落地版本，建议按“`0x0106` + ACK + 固定保护等待 + 超时容错继续关机”的方案推进。
- 如果目标是“严格确认算法板已安全关机后再掉电”，则当前 PRD 不完整，需补充硬件反馈或明确时序验收标准后再进入开发闭环。
