# D.3.b-支持通过接口板导出算法板运行日志功能

## 1. 需求摘要

### 1.1 目标

在手簿 App 触发接口板日志导出时，同时触发算法板日志导出，并将算法板日志产物保存到接口板日志目录：

`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/rk3588`

其中：

- `DAYS=$(($(date +%s) / 86400))`
- 算法板日志内容必须与网页 `http://10.33.68.254:880` 导出的内容一致
- 算法板到接口板的文件传输必须走 samba 共享目录
- 接口板到算法板的触发交互必须走板间串口通信

### 1.2 最小落地方案结论

建议采用“接口板现有导日志流程 + RK3588 网页同源打包逻辑复用 + 板间串口新增 `0x0107` 导日志命令”的最小改法：

1. 手簿 App 现有导接口板日志入口保持不变，仍由接口板 `fjservice` 触发 `/data/etc/shell/fj_log.sh get N`。
2. 在接口板 `fj_log.sh` 打总包前，新增一步通过 `fjservice/lidar` 发送板间串口命令，请求 RK3588 导出日志。
3. RK3588 在 `io_services` 进程内接收 `LIDAR_CMD_GET_LOG(0x0107)`，再调用 `fjslam_api_node` 已存在的 ROS service `get_log_file`，执行 `FjslamApiROS::GetLogFileCallback(...)`，生成网页一致的日志包。
4. RK3588 将生成的日志包复制到双方已存在的共享目录。
5. SC206E 将共享目录中的日志包移动到当天日志目录下的 `rk3588/` 子目录，保证共享目录不保留原始 `zip`。
6. 接口板继续使用现有 `fj_log.sh` 打包 `/data/mmc2/log.tar.gz`，从而把 `rk3588/` 一并纳入最终导出包。

该方案满足 PRD 的三个硬约束：

- 触发链路走串口
- 文件传输走 samba
- 日志内容与网页导出一致

## 2. 当前架构与相关模块

### 2.1 已验证事实

#### 接口板

- `code/代码说明.md` 明确接口板 CPU 为 SC206E，应用主工程位于 `code/SC206E/.../fjservice`。
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/shell/fj_log.sh` 已实现接口板日志目录收集和最终 `/data/mmc2/log.tar.gz` 打包。
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/ota/fj_ota.c` 的 `handle_upload_proc()` 在手簿请求导日志时直接执行：
  - `/data/etc/shell/fj_log.sh get all`
  - 或 `/data/etc/shell/fj_log.sh get <days>`
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_api.c` 的 `log_upload_to_srv()` 也直接执行 `/data/etc/shell/fj_log.sh get <dayCnt>`。

#### 接口板与算法板现有交互

- `code/SC206E/.../fjservice/lidar/fj_lidar.h` 已定义现有板间串口命令：
  - `0x0101` 切换 USB 模式
  - `0x0102` 配置网关
  - `0x0103` 获取应用版本
  - `0x0104` 通知升级
  - `0x0105` 通知重启
  - `0x0106` 通知关机
- PRD 已补充新增命令字：`LIDAR_CMD_GET_LOG = 0x0107`。
- `code/SC206E/.../fjservice/lidar/fj_lidar.c` 已实现 `LIDAR_command_with_ack()`、`LIDAR_command_with_result()`、`LIDAR_cmd_proc()`。
- `code/SC206E/.../fjservice/lidar/fj_lidar.h` 定义共享目录为 `LIDAR_SHARE_DIR "/data/mmc2/rk3588_share"`。
- `code/SC206E/.../fjservice/lidar/fj_lidar.c` 的 `LIDAR_copy_rk3588_firmware()` 已体现“共享目录传文件 + 串口命令通知”的可复用模式。
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/shell/fj_execute` 已包含接口板侧共享目录挂载逻辑：
  - 本地挂载点：`/data/mmc2/rk3588_share`

#### 算法板

- PRD 已明确 RK3588 与接口板间串口交互代码在 `code/RK3588/io_services`。
- `code/RK3588/io_services/src/communication/communication_module.hpp` 已定义与接口板对接的命令枚举，当前同样包含 `0x0101` 到 `0x0106`。
- `code/RK3588/io_services/src/communication/communication_module.cpp` 为 RK3588 与接口板的串口通信逻辑实现文件，负责串口初始化、收包解析、命令分发和回包。
- PRD 已补充新增命令字：`LIDAR_CMD_GET_LOG = 0x0107`，要求在 `communication_module.cpp` 增加该命令处理。
- `code/RK3588/lidar-code/src/fjslam_api/src/fjslam_api.cpp` 已注册 ROS 服务 `get_log_file`，绑定实现 `FjslamApiROS::GetLogFileCallback(...)`。
- `code/RK3588/lidar-code/src/fjslam_api/include/fjslam_api/fjslam_api_node.h` 存在 `GetLogFileCallback(...)` 声明。
- `GetLogFileCallback(...)` 当前已验证的打包行为如下：
  - 临时目录：`SCAN_DATA_ROOT_PATH"/temp_log/"`
  - Web 返回路径前缀：`/fjslam_data/temp_log/`
  - 压缩包文件名：`<SN>_<YYYY-MM-DD-HH-MM-SS>.zip`
  - 压缩包密码：`fjdynamics`
  - 收集内容：
    - `/fjslam_lib/ipc/lidarapp_log.txt`
    - `/fjslam_lib/ipc/lidarweb_log.txt`
    - `/fjslam_lib/ipc/calibration`
    - `SCAN_DATA_ROOT_PATH"/logs/"`
    - 可选 `/fjslam_lib/ipc/insta_x3_ipc/camera_config.yaml`
  - 过程中还会调用 `/usr/local/sbin/ziputils.sh` 生成一个 `*.tar.gz` 辅助包，但最终返回给网页下载的是加密 `zip`
- `code/RK3588/rootfs_data/rk3588/r2112/usr/local/bin/fj_execute` 已包含 RK3588 侧 samba 共享目录初始化逻辑。
  - 本地共享目录：`/var/www/html/fjslam_data/rk3588_share`

### 2.2 当前架构判断

- 手簿导接口板日志入口在 SC206E `fjservice`，不是 `keyservice` 信号链路。
- 因此本需求当前不跨 `keyservice -> fjservice` 边界，不需要引入 `signum_proc_entry`。
- 算法板侧实现链路可以明确收敛为：
  - 串口接收入口：`io_services/src/communication/communication_module.cpp`
  - 日志打包后端：`lidar-code/src/fjslam_api/src/fjslam_api.cpp`
  - 文件回传链路：RK3588 samba 共享目录

### 2.3 仍未完全闭合的部分

- 当前尚未在仓库中直接确认 `communication_module.cpp` 内现有命令分发函数对新命令 `0x0107` 的具体插入点名称。
- 共享目录两侧本地路径已由 PRD 和脚本定位，但尚未做运行态验证：
  - RK3588：`/var/www/html/fjslam_data/rk3588_share`
  - SC206E：`/data/mmc2/rk3588_share`
- PRD 同时给出“topic `get_log_file`”描述与“以代码分析为准”说明；当前仓库已直接验证到的是 `fjslam_api` 暴露了同名 ROS service，未检索到对应 topic 发布/订阅代码，因此实施方案应以 ROS service 为准。

## 3. 硬件与运行时假设

### 3.1 已确认范围

- 产品为双 CPU 架构：SC206E 接口板 + RK3588 算法板。
- 接口板运行 Linux，算法板运行 Ubuntu + ROS1。
- 两板之间至少存在：
  - 串口链路：控制命令
  - USB 网口 / samba：文件传输

### 3.2 推断性假设

- RK3588 `io_services` 可以在收到新命令后，通过 ROS service `get_log_file` 触发 `fjslam_api` 的同源导日志逻辑。
- RK3588 具备将导出产物复制到共享目录的权限。
- 接口板导日志流程允许同步等待算法板日志导出完成，等待窗口可放宽到秒级或分钟级。

### 3.3 未闭合需求缺口

- PRD 已明确算法板导日志失败时，接口板总导出记录异常信息但整体不退出继续执行。
- PRD 已明确共享目录不保留原始 `zip`，接口板侧需将其移入当天日志目录 `rk3588/`。
- PRD 已明确手簿“按天数”参数不在算法板侧等价生效。
- 当前仍需闭合的是 `io_services` 内部如何发起 `get_log_file` service 调用，以及 ACK 是否携带文件名。

## 4. 受影响文件与预期改动

### 4.1 接口板范围

#### 文件 1

`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.h`

改动目的：

- 新增导日志命令字，例如 `LIDAR_CMD_EXPORT_LOG = 0x0107`
- 按 PRD 固定命令字命名为 `LIDAR_CMD_GET_LOG = 0x0107`
- 补充导日志命令请求/结果结构
- 增加单独的超时配置

#### 文件 2

`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/lidar/fj_lidar.c`

改动目的：

- 新增 `LIDAR_export_rk3588_log(...)`
- 复用现有串口发命令与结果等待机制
- 处理新增 `0x0107` 回包
- 从共享目录移动算法板日志包到当天目录 `rk3588/`
- 在算法板导日志失败时写异常说明，但不终止接口板总导出

#### 文件 3

`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/shell/fj_log.sh`

改动目的：

- 在 `log_get()` 中插入“采集算法板日志”步骤
- 在打总包前确保当天目录存在 `rk3588/`
- 在算法板日志失败时记录异常信息并继续原流程
- 让算法板日志包自然落入接口板最终 `log.tar.gz`

#### 文件 4

`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/ota/fj_ota.c`

改动目的：

- 复核 `handle_upload_proc()` 的失败语义是否需要感知“算法板日志缺失”
- 大概率无需直接改逻辑，继续复用 `fj_log.sh get N`

#### 文件 5

`code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_api.c`

改动目的：

- 复核 `log_upload_to_srv()` 返回码语义
- 大概率无需直接改逻辑

### 4.2 算法板范围

#### 文件 6

`code/RK3588/io_services/src/communication/communication_module.hpp`

改动目的：

- 新增与接口板对齐的 `0x0107` 导日志命令定义
- 命令名与 PRD 保持一致：`LIDAR_CMD_GET_LOG`
- 如需结果包回传文件名，补充相关协议字段定义

#### 文件 7

`code/RK3588/io_services/src/communication/communication_module.cpp`

改动目的：

- 在现有串口命令解析与分发逻辑中新增 `0x0107`
- 收到导日志命令后，调用 `fjslam_api_node` 的 `get_log_file` ROS service
- 导出成功后将日志包复制到共享目录
- 回 ACK/结果给接口板

#### 文件 8

`code/RK3588/lidar-code/src/fjslam_api/include/fjslam_api/fjslam_api_node.h`

改动目的：

- 如需抽公共函数，补充内部接口声明

#### 文件 9

`code/RK3588/lidar-code/src/fjslam_api/src/fjslam_api.cpp`

改动目的：

- 将 `GetLogFileCallback(...)` 中的导日志打包逻辑抽成可复用内部函数
- 保证 Web 入口和串口入口共用同一套打包实现
- 导出成功后返回文件名或相对路径，供 `io_services` 拷贝到共享目录

## 5. 控制流程、状态机或协议影响

### 5.1 建议控制流程

1. 手簿 App 触发接口板导日志。
2. SC206E `fjservice` 执行 `/data/etc/shell/fj_log.sh get N`。
3. `fj_log.sh log_get()` 在原有本地日志收集前或打包前，调用新增算法板日志采集步骤。
4. `fj_lidar.c` 发送板间串口命令 `LIDAR_CMD_GET_LOG(0x0107)` 到 RK3588。
5. RK3588 `communication_module.cpp` 收到命令后，调用 `fjslam_api_node` 的 ROS service `get_log_file`。
6. `fjslam_api_node` 执行 `FjslamApiROS::GetLogFileCallback(...)` 生成网页一致的日志包。
7. RK3588 `io_services` 等待处理完成后，将生成的 `<SN>_<时间戳>.zip` 复制到 `/var/www/html/fjslam_data/rk3588_share`。
8. RK3588 回 ACK/结果给接口板，建议携带文件名。
9. SC206E 从 `/data/mmc2/rk3588_share` 将该文件移动到 `/data/mmc2/log/YYYYMMDD-DAYS/rk3588/`。
10. 若算法板导日志失败，SC206E 在当天日志目录下记录异常说明，但继续执行原有总打包。
11. `fj_log.sh` 继续执行原有打包流程，输出 `/data/mmc2/log.tar.gz`。

### 5.2 串口协议影响

建议新增：

- 命令：`LIDAR_CMD_GET_LOG = 0x0107`

建议请求载荷：

- `request_id: u16`
- 可选 `reserved: u8`

说明：

- PRD 已明确手簿“按天数”参数不在算法板侧等价生效，因此不建议把 `day_count` 作为算法板导日志语义参数。

建议结果载荷：

- `result: u8`
- `filename_len: u16`
- `filename: char[]`

这样接口板无需扫描共享目录，可直接按回传文件名拷贝。

### 5.3 状态影响

本需求不改变整机主业务模式，但会引入一个短时“算法板日志导出中”子状态：

- 入口：接口板导日志触发
- 退出：
  - 成功拷贝算法板日志后退出
  - 超时/失败后降级退出

约束建议：

- 导日志期间不与 RK3588 升级、重启、关机命令并发
- 导日志期间不清理共享目录中非本次任务文件

## 6. 数据契约与兼容性影响

### 6.1 接口板侧目录契约

新增目录：

- `/data/mmc2/log/YYYYMMDD-DAYS/rk3588/`

建议内部文件布局：

- `rk3588/<SN>_<YYYY-MM-DD-HH-MM-SS>.zip`
- 可选 `rk3588/export_meta.txt`
- 失败时 `rk3588/export_error.txt`

共享目录映射：

- RK3588：`/var/www/html/fjslam_data/rk3588_share`
- SC206E：`/data/mmc2/rk3588_share`

### 6.2 与网页导日志一致性

这是核心验收点，必须明确：

- 串口触发的导出逻辑必须复用 `code/RK3588/lidar-code/src/fjslam_api/src/fjslam_api.cpp` 中 `FjslamApiROS::GetLogFileCallback(...)` 的同源实现
- 导出文件名、密码和收集内容必须与该函数当前行为一致：
  - 文件名：`<SN>_<YYYY-MM-DD-HH-MM-SS>.zip`
  - 密码：`fjdynamics`
  - 内容：`lidarapp_log.txt`、`lidarweb_log.txt`、`calibration`、`logs/`、可选 `camera_config.yaml`
- 不能在 RK3588 侧另写一份“近似日志收集脚本”替代网页导出实现

### 6.3 兼容性策略

- 当 RK3588 导日志失败时，不应破坏原有接口板日志导出能力
- PRD 已明确降级策略为：
  - 接口板总包继续生成
  - `rk3588/` 下写异常说明文件
- 共享目录不保留算法板原始 `zip`，接口板消费完成后应移动走该文件

## 7. 资源与时序影响

### 7.1 存储影响

- 接口板当天日志目录会额外增加一个 RK3588 日志压缩包
- 最终 `/data/mmc2/log.tar.gz` 体积会增大
- `GetLogFileCallback(...)` 当前会在 RK3588 临时目录中复制和链接多份内容，导出过程会产生额外临时空间占用
- 接口板侧从共享目录移动文件会减少共享目录残留，但会增加一次本地同分区或跨目录移动/拷贝的 I/O

### 7.2 时序影响

- 接口板当前导日志以本地收集为主，新增 RK3588 导出后整体耗时会增长
- 新命令等待超时不应沿用普通短 ACK，建议独立设置到 `60s ~ 180s`

### 7.3 并发影响

- `GetLogFileCallback(...)` 当前会先清空 `temp_log` 目录，再生成新的日志包
- 因此若网页导日志与接口板串口导日志并发，存在互相覆盖风险
- 方案上应避免两条导出路径同时运行，或给串口导出单独临时目录

## 8. 验证计划

### 8.1 代码级验证

#### 接口板

- 验证 `fj_log.sh get 1` 仍能生成 `/data/mmc2/log.tar.gz`
- 验证导出后当天目录存在 `rk3588/`
- 验证 `rk3588/` 下存在算法板日志包或 `export_error.txt`
- 验证共享目录消费完成后不再残留原始 `zip`

#### 算法板

- 验证 `communication_module.cpp` 收到 `0x0107` 后能进入导日志流程
- 验证 `io_services` 到 `fjslam_api_node` 的 `get_log_file` service 调用链按设计生效
- 验证导出文件被复制到共享目录
- 验证导出文件与网页 `:880` 下载结果一致

### 8.2 联调验证

1. 正常场景：接口板和算法板均在线，导出成功。
2. 算法板离线：接口板日志仍可导出，且总包内有 `export_error.txt`。
3. 共享目录异常：串口触发成功但回传失败，接口板应记录错误日志并继续总导出。
4. 算法板导出超时：接口板导出流程不能无限阻塞。
5. 一致性场景：网页导出的算法板日志与接口板总包中的 `rk3588` 日志完全一致。
6. 并发场景：网页端同时点击导日志时，不应出现文件覆盖或拷贝错误。

### 8.3 需求追踪

| 需求点 | 设计模块 | 代码区域 | 测试项 |
| --- | --- | --- | --- |
| 导出接口板日志时同时导出算法板日志 | 接口板组合导出控制 | `fj_log.sh` / `fj_lidar.c` | 联调 1 |
| 板间触发必须走串口 | 板间命令协议 | `fj_lidar.h` / `fj_lidar.c` / `communication_module.*` | 代码级 + 联调 1 |
| 文件传输必须走 samba 共享目录 | 共享目录文件传输与消费清理 | `fj_lidar.c` / RK3588 共享目录复制逻辑 | 联调 3 |
| 内容必须与网页 `:880` 一致 | RK3588 同源导日志后端复用 | `fjslam_api.cpp` | 联调 5 |
| 接口板最终目录包含 `rk3588` 子目录 | 接口板日志目录组织 | `fj_log.sh` | 代码级验证 |
| 算法板导日志失败时接口板总流程不中断 | 降级与异常记录 | `fj_log.sh` / `fj_lidar.c` | 联调 2/3/4 |

## 9. 风险、歧义点与后续待确认问题

### 9.1 主要风险

- RK3588 串口入口与网页导日志后端分属 `io_services` 和 `lidar-code` 两个工程，跨进程/跨模块调用方式需要明确
- `GetLogFileCallback(...)` 当前会清理 `temp_log` 目录，存在并发覆盖风险
- 若共享目录容量不足，接口板总包生成可能失败
- 若回包不带文件名，SC206E 需要扫描共享目录识别新文件，鲁棒性较差
- PRD 在文字中同时出现 `rk3588/` 与 `RK3588/` 两种目录写法，当前方案统一按已有需求主路径 `rk3588/` 处理

### 9.2 歧义点

- `rk3588/` 目录名是否统一小写；PRD 第 3 条补充说明里出现过 `RK3588`
- ACK 是否必须携带文件名，还是允许接口板扫描共享目录兜底

### 9.3 建议确认项

1. ACK 是否必须携带文件名。
2. `rk3588/` 目录名是否确认统一小写。
3. `export_error.txt` 的文案格式是否需要产品定义。

## 10. 事实、假设与缺口归类

### 10.1 已验证事实

- 接口板现有手簿导日志入口存在并可复用
- 接口板现有日志目录和总包脚本存在并可复用
- 接口板 `fj_lidar` 已具备串口命令和共享目录复用模式
- RK3588 串口通信落在 `code/RK3588/io_services/src/communication/communication_module.cpp`
- RK3588 网页导日志实现落在 `code/RK3588/lidar-code/src/fjslam_api/src/fjslam_api.cpp` 的 `FjslamApiROS::GetLogFileCallback(...)`
- 当前网页导出返回的是加密 `zip`，密码为 `fjdynamics`
- 共享目录脚本路径已定位：
  - RK3588 本地目录：`/var/www/html/fjslam_data/rk3588_share`
  - SC206E 挂载目录：`/data/mmc2/rk3588_share`
- PRD 已指定新增命令字：`LIDAR_CMD_GET_LOG = 0x0107`
- 当前仓库可直接验证到 `get_log_file` 是 ROS service，而不是 topic
- PRD 已明确：
  - 算法板导日志失败时接口板总流程继续执行
  - 共享目录不保留原始 `zip`
  - 手簿按天参数不在算法板侧生效

### 10.2 推断性假设

- `io_services` 可以通过 ROS service 方式复用 `GetLogFileCallback(...)` 的现有打包逻辑
- RK3588 能将导出产物复制到共享目录
- 接口板导日志流程允许同步等待算法板导出完成

### 10.3 未闭合缺口

- `io_services` 内部具体 service client 接入方式未定
- ACK 是否携带文件名未定

## 11. 推荐实施步骤

1. 在 RK3588 `communication_module.*` 中新增 `LIDAR_CMD_GET_LOG(0x0107)` 导日志命令及结果回包。
2. 在 RK3588 `io_services` 中接入 `get_log_file` ROS service client，调用 `fjslam_api_node` 现有导日志实现。
3. 保持 `GetLogFileCallback(...)` 为唯一日志打包来源，生成网页一致的日志包并复制到共享目录。
4. 在 SC206E `fj_lidar.*` 中新增导日志命令发送、ACK 处理和共享目录文件移动逻辑。
5. 在 `fj_log.sh` 中插入算法板日志收集步骤；失败时生成 `export_error.txt`，但不终止总导出。
6. 完成接口板与算法板联调，重点验证一致性、超时、失败降级和共享目录残留清理。
