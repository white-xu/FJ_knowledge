# C.4.g-支持算法板安全关机功能

## 1. 需求总结

### 1.1 原始需求

接口板 `SC206E` 与算法板 `RK3588` 通过一路串口通信。在接口板关机前，需要先给算法板发送命令，让算法板安全关机后，再给算法板下电，避免 `RK3588` 文件或文件系统损坏。

### 1.2 已确认事实

- 仓库架构说明位于 [code/代码说明.md](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/代码说明.md)。
- 接口板业务主程序位于 `SC206E/.../fjservice`，算法板后台服务位于 `RK3588/io_services`。
- `SC206E` 与 `RK3588` 已经存在一套板间串口协议，协议头为 `0xEB 0x90`，接口板侧定义在 [fj_lidar.h](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.h)，算法板侧定义在 [communication_module.hpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.hpp)。
- 现有板间命令只包含 `0x0101`~`0x0105`，其中 `0x0105` 为“通知 RK3588 重启”。
- 算法板串口接收与命令分发在 [communication_module.cpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.cpp) 中实现，当前 `0x0105` 收到后执行 `/usr/local/bin/fj_execute reboot`。
- 算法板根文件系统脚本 [fj_execute](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/rootfs_data/rk3588/r2112/usr/local/bin/fj_execute) 当前只有 `reboot`，没有 `shutdown/poweroff` 分支。
- 接口板当前关机路径会直接执行 `/data/etc/shell/fj_execute dev_shutdown`，该脚本最终执行 `shutdown -P now`，见 [fj_execute](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/shell/fj_execute)。
- 接口板现有主要关机入口至少包括：
  - 上位机/APP 下发 `DEV_SHUTDOWN_SET`，见 [fj_api.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_api.c)
  - 低电量自动关机，见 [fj_power.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/common/fj_power.c)
  - 按键长按定时关机，见 [key_proc.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/tools/key_proc/key_proc.c)
- 接口板脚本启动阶段会给 RK3588 上电，见 [S30BoardInit](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/init.d/S30BoardInit) 中 `rk3588PowerOn`，说明 RK3588 供电确实受整机流程影响。

### 1.3 当前缺口

- 当前没有“通知 RK3588 安全关机”的协议命令。
- 当前接口板在自身关机前不会等待 RK3588 完成停机。
- 当前算法板只有“重启”入口，没有“关机/掉电前收尾”入口。

## 2. 当前架构与相关模块

### 2.1 硬件与运行时范围

#### 已确认事实

- 接口板 SoC: `SC206E / QCM2290 Linux`
- 算法板 SoC: `RK3588 Linux`
- 双板之间通过一路 UART 通信
- 算法板应用服务为 `io_services`
- 接口板主业务进程为 `fjservice`
- 算法板板间串口设备为 `/dev/ttyS7`
- 接口板发送到算法板通过 `LIDAR_CHNL` 通道和 `PLUG_TTY_RK3588` 通路

#### 推断

- 本需求不涉及 MCU 固件协议修改，优先在 `SC206E fjservice` 与 `RK3588 io_services` 现有串口协议层完成。
- “给算法板下电”大概率不是接口板单独拉低某个独立 GPIO，而是接口板关机后整机供电链路导致 RK3588 失电；仓库中未直接定位到现成“RK3588 断电动作”代码入口。

### 2.2 软件链路

1. 接口板发起关机
2. `fjservice` 进入关机流程
3. 当前流程直接执行 `dev_shutdown`
4. `dev_shutdown` 做界面/音频收尾后执行 `shutdown -P now`
5. RK3588 当前未收到任何安全关机请求

### 2.3 现有协议与复用点

- 接口板已具备命令发送与 ACK 等待能力：
  - `LIDAR_command_with_ack()`
  - `LIDAR_cmd_proc()`
- 算法板已具备串口轮询、协议解析、ACK 回包能力：
  - `threadPollSerialData()`
  - `msgParse()`
  - `HandleAppSetRequestACK()`
- 因此本需求优先复用现有协议框架，仅新增命令号和关机处理分支，不建议新建第二条通信链路。

## 3. 硬件与软件假设

### 3.1 建议采用的最小实现假设

- 新增板间命令 `LIDAR_CMD_INFORM_SHUTDOWN = 0x0106`
- 接口板在自身执行 `dev_shutdown` 前，先发送 `0x0106`
- 算法板收到后：
  - 先回 ACK，确保接口板知道命令已被接收
  - 再调用新的 `fj_execute shutdown` 或 `poweroff` 分支发起 Linux 安全关机
- 接口板收到 ACK 后，再增加一段保护等待时间，再进入自身下电流程

### 3.2 未解决但必须明确的需求缺口

- 仅靠“收到 ACK”并不严格等价于“RK3588 已完全关机”。因为 ACK 只能证明命令被应用层接收，不能证明文件系统已经完全卸载。
- 若产品要求严格满足“确认算法板已安全关机后再下电”，还需要额外确认机制，至少三选一：
  - 独立 GPIO/电源好信号反馈
  - MCU/PMIC 提供 RK3588 关机完成状态
  - 接口板在 ACK 后强制等待足够长的保护时间，并将其写成明确时序要求

### 3.3 当前更务实的落地结论

- 基于现有代码，最小可实现版本应表述为：
  - “接口板在自身关机前，先向 RK3588 发送安全关机命令；RK3588 回 ACK 后立即启动系统关机；接口板等待固定保护时间后再进入自身断电流程。”
- 如果产品侧坚持“已关机后再下电”字面语义，需要补充硬件或状态反馈需求，否则软件无法给出强保证。

## 4. 受影响文件与拟修改内容

## 4.1 接口板侧

- [fj_lidar.h](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.h)
  - 新增 `LIDAR_CMD_INFORM_SHUTDOWN`
  - 新增接口声明，如 `LIDAR_inform_rk3588_shutdown()`
  - 如采用固定等待策略，可新增单独超时常量，例如 `LIDAR_WAIT_SHUTDOWN_ACK_TIMEOUT`

- [fj_lidar.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.c)
  - 新增 `LIDAR_inform_rk3588_shutdown()`
  - 在 `LIDAR_cmd_proc()` 中新增 `0x0106` ACK 处理
  - 如希望复用一致，建议新增一个公共辅助函数，例如 `LIDAR_prepare_rk3588_shutdown()`，封装“发送命令 + 记录日志 + 失败容错 + 保护等待”

- [fj_api.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_api.c)
  - 在 `DEV_SHUTDOWN_SET` 分支中，进入 `/data/etc/shell/fj_execute dev_shutdown` 前插入 RK3588 安全关机动作
  - 若接收到的是“重启”而不是“关机”，需要明确此需求是否也应先安全关停 RK3588

- [fj_power.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/common/fj_power.c)
  - 低电量自动关机路径补充 RK3588 安全关机动作

- [key_proc.c](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/tools/key_proc/key_proc.c)
  - 长按按键关机路径补充 RK3588 安全关机动作

### 4.2 算法板侧

- [communication_module.hpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.hpp)
  - 新增命令枚举 `LIDAR_CMD_INFORM_SHUTDOWN = 0x0106`

- [communication_module.cpp](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/io_services/src/communication/communication_module.cpp)
  - 在 `msgProc()` 中新增 `0x0106` 分支
  - 推荐流程：记录日志 -> 回 ACK -> 短暂延时 -> 调用 `/usr/local/bin/fj_execute shutdown`
  - 如果担心串口 ACK 还未发完，可保留 `usleep(200000)` 级别的发送保护

- [fj_execute](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/RK3588/rootfs_data/rk3588/r2112/usr/local/bin/fj_execute)
  - 新增 `shutdown)` 或 `poweroff)` 分支
  - 推荐执行 `sync` 后再 `shutdown -P now` 或 `poweroff -f` 之前优先走标准关机命令
  - 不建议复用 `reboot -f` 风格的强制重启逻辑

## 5. 控制流 / 状态机影响

### 5.1 推荐关机时序

1. `SC206E` 触发关机入口
2. 接口板完成已有的数据库、UI、日志上报等前置收尾
3. 接口板发送 `0x0106` 给 `RK3588`
4. `RK3588 io_services` 收到命令后回 ACK
5. `RK3588` 启动 Linux 安全关机
6. `SC206E` 收到 ACK 后等待保护时间
7. `SC206E` 执行 `/data/etc/shell/fj_execute dev_shutdown`
8. 接口板下电，RK3588 随供电链路失电

### 5.2 受影响的状态/模式

- `SC206E`
  - 正常运行 -> 关机准备 -> 等待 RK3588 ACK -> 本机关机
- `RK3588`
  - 正常运行 -> 收到板间关机命令 -> 回 ACK -> Linux shutdown -> 掉电

### 5.3 异常分支

- 串口未连通 / 超时无 ACK
  - 需要明确策略：
    - 方案 A：超时后仍允许接口板关机，但记录严重日志
    - 方案 B：超时后阻止关机并提示失败
  - 结合当前产品形态，更像应采用方案 A，否则整机无法关机

- RK3588 ACK 成功但未在保护时间内完成停机
  - 当前仓库无法检测，只能通过保护等待时间降低风险

## 6. 数据契约与兼容性影响

### 6.1 板间协议变更

- 新增命令字 `0x0106`
- 数据负载可以为 `0` 字节，沿用现有 ACK 格式
- 协议帧格式、校验、序列号、版本号均可保持不变

### 6.2 兼容性策略

- 若接口板先升级、算法板未升级：
  - `0x0106` 会被算法板视为未知命令，不会返回 ACK
  - 接口板必须能在超时后容错继续本机关机
- 若算法板先升级、接口板未升级：
  - 不影响现网行为

### 6.3 版本联动建议

- 建议将本需求标记为“接口板 + 算法板配套版本”功能
- 发布说明中应明确：
  - 只有双端都包含 `0x0106` 支持时，安全关机链路才完全生效

## 7. 资源与时序影响

### 7.1 资源影响

- Flash/RAM 影响极小，仅新增少量命令分支与脚本分支
- 串口带宽影响可忽略，仅一帧命令和一帧 ACK

### 7.2 时序影响

- 关机总时长会增加：
  - 串口 ACK 等待时间
  - RK3588 保护等待时间
- 建议初版按以下目标约束：
  - ACK 等待超时：`1s ~ 3s`
  - ACK 后保护等待：`5s ~ 15s`

### 7.3 看门狗/强制掉电影响

- 当前代码未看到专门的关机看门狗配合逻辑。
- 若产品存在硬件级掉电超时，需确认保护等待时间不会被更底层的 PMIC/MCU 强制截断。

## 8. 验证计划

### 8.1 需求到模块到测试追踪

| 需求点 | 模块/文件 | 验证项 |
| --- | --- | --- |
| 接口板关机前向算法板发送安全关机命令 | `SC206E/fjservice/lidar/fj_lidar.*` | 抓串口日志，确认发送 `0x0106` |
| 算法板收到命令后返回 ACK | `RK3588/io_services/src/communication/communication_module.*` | 抓串口日志，确认 ACK 回包 |
| 算法板收到命令后执行系统关机 | `RK3588/rootfs_data/.../fj_execute` | 查看系统日志、确认进入 shutdown 流程 |
| 接口板在 ACK/保护等待后再执行本机关机 | `SC206E/fj_api.c` `fj_power.c` `key_proc.c` | 观察关机日志顺序与时间戳 |
| 兼容老版本算法板 | `SC206E/fjservice` | 算法板不支持 `0x0106` 时，接口板超时后仍能关机 |

### 8.2 建议测试场景

- 正常关机
  - 手簿/上位机下发 `DEV_SHUTDOWN_SET`
- 低电量自动关机
  - 验证 `fj_power.c` 路径
- 按键长按关机
  - 验证 `key_proc.c` 路径
- RK3588 串口断开/无响应
  - 验证超时容错
- RK3588 正在高 IO 写盘
  - 观察是否仍能正常卸载并降低文件系统损坏概率

### 8.3 验证手段

- 串口日志抓包
- `SC206E` 关机日志
- `RK3588` `io_services` 日志
- `RK3588` 系统日志中的 `shutdown/poweroff` 记录
- 断电重启后检查文件系统完整性、应用数据是否损坏

### 8.4 构建与回归

- 接口板 `fjservice` 重新编译打包
- 算法板 `io_services` 重新编译部署
- 算法板 `rootfs_data` 打包更新脚本
- 回归已有命令：
  - `0x0101` USB 模式切换
  - `0x0102` 网关配置
  - `0x0103` 获取版本
  - `0x0104` 升级
  - `0x0105` 重启

## 9. 风险、歧义与后续建议

### 9.1 主要风险

- 需求字面要求“算法板安全关机后，再下电”，但当前软件架构只能可靠知道“命令已接收”，不能可靠知道“系统已完全掉到安全断电点”。
- 接口板关机入口不止一个，若只改一个入口，其他关机路径会漏实现。
- 双端版本不同步时会退化成超时容错流程。

### 9.2 关键歧义

- 本需求是否覆盖“接口板重启”场景，还是仅覆盖“接口板关机”场景。
- RK3588 安全关机后，接口板需要等待多长时间再下电。
- 是否有硬件信号能表示 RK3588 已停机完成。

### 9.3 实施建议

- 第一阶段最小交付：
  - 新增 `0x0106`
  - 双端协议适配
  - 接口板三条主要关机入口补齐
  - ACK 后固定保护等待

- 第二阶段增强：
  - 若要覆盖所有脚本/外部调用入口，考虑给 `fjservice` 增加一个 shell 可调用的“rk3588_shutdown” CLI 命令，再由 `/data/etc/shell/fj_execute dev_shutdown` 统一调用
  - 若产品安全等级更高，补充硬件完成信号或 MCU 中转确认机制

### 9.4 推荐结论

- 本需求可以在当前仓库内以较小改动实现“显著降低 RK3588 被突然断电导致文件系统损坏的风险”。
- 但若要严格满足“确认算法板已安全关机后再下电”，现有仓库信息不足，仍需补充时序标准或硬件确认信号。
