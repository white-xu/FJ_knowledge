# svea_lite ESP32-S3 Module

本工程是一个基于 `ESP-IDF` 的 `ESP32-S3` 固件项目，面向车载/板载通信与升级场景，集成了网络配网、协议转发、Web OTA、GNSS 板卡升级、电台升级、USB Shell、日志采集与 CoreDump 导出等能力。

## 功能概览

- `BLUFI + Wi-Fi` 配网与蓝牙连接管理
- `TCP/UDP` 数据收发与协议透传
- `Web 文件服务 + HTTP OTA` 在线升级
- `GNSS 板卡升级`，支持通过 `/data` 分区下发升级文件
- `电台升级`，支持 `HX1022D` 和 `D5`
- `USB Shell` 调试命令
- `日志缓存/转发` 与 `CoreDump` 导出
- `mDNS` 服务发布
- `NVS` 持久化参数，如 SN 等设备信息

## 已实现的主要能力

### 1. 网络与连接

- 通过 `BLUFI` 完成蓝牙配网
- 建立 Wi-Fi STA 连接并维护 RSSI、信道、断连原因等状态
- 提供 `TCP Client`、`UDP Client`、`UDP Server` 组件
- 通过 `mDNS` 发布 HTTP 服务，便于局域网发现

### 2. 升级能力

- `Web OTA`
  - 支持通过 HTTP 上传应用固件
  - 使用 `ota_0` / `ota_1` 分区做双分区 OTA
- `GNSS 板卡升级`
  - 支持加载 loader 与 firmware 文件
  - 使用 `/data` FAT 分区存储升级文件
- `电台升级`
  - 支持 `HX1022D` 和 `D5`
  - 根据文件名自动识别电台类型
  - `D5` 走 `XMODEM`
  - 提供升级状态查询接口

### 3. 调试与运维

- `USB CDC + Letter Shell` 命令行
- Wi-Fi / BLE 发射功率查询与设置
- 设备版本查看、软件复位、SN 读写
- ECU / IMU ISP 模式切换
- `/data` 文件系统浏览、升级文件检查
- CoreDump 分区检测、导出与日志打印
- 运行日志写入 FIFO，并按连接状态转发

## 主要模块

| 模块 | 说明 |
| --- | --- |
| `main/` | 主入口、系统初始化、Shell 命令 |
| `components/blufi/` | BLUFI 配网与 BLE 连接管理 |
| `components/webota/` | Web 文件服务、FATFS 挂载、HTTP OTA |
| `components/GnssBoard_update/` | GNSS 板卡升级 |
| `components/radio_update/` | 电台升级 |
| `components/protocol/` | 业务协议处理 |
| `components/protocol_ecu/` | ECU 协议编码/解码 |
| `components/transmit/` | 传输层调度与转发 |
| `components/tcpclient/` | TCP 客户端 |
| `components/udpclient/` | UDP 客户端 |
| `components/udpserver/` | UDP 服务端 |
| `components/peripheral/` | UART、GPIO 等底层外设封装 |
| `components/debug/` | CoreDump 与调试输出 |
| `components/log_save/` | 日志缓存与保存 |
| `components/version/` | 版本信息 |
| `components/letter-shell/` | Shell 组件 |

## 功能矩阵

| 功能域 | 入口/组件 | 输入 | 输出 | 依赖 |
| --- | --- | --- | --- | --- |
| 蓝牙配网 | `components/blufi/` | BLE 配网命令、SSID/密码 | Wi-Fi STA 连接状态 | `esp_wifi`、`esp_blufi`、`nvs` |
| 网络透传 | `components/transmit/`、`tcpclient/`、`udpclient/`、`udpserver/` | 串口数据、协议数据 | TCP/UDP 上行与下行 | `protocol/`、`protocol_ecu/` |
| Web 文件服务 | `components/webota/file_server.c` | HTTP 请求、上传文件 | `/data` 文件、HTTP 响应 | FATFS、HTTP Server |
| 应用 OTA | `components/webota/ota.c` | `/data` 中的固件文件 | 写入 `ota_0/ota_1` 并切换启动分区 | `esp_ota_ops` |
| GNSS 升级 | `components/GnssBoard_update/` | loader + firmware 文件 | GNSS 板卡固件写入 | UART、GPIO、`/data` |
| 电台升级 | `components/radio_update/` | 电台固件文件 | HX1022D/D5 升级结果与状态 | UART、GPIO、FATFS |
| USB 调试 | `components/letter-shell/`、`shell_port.c` | USB CDC 命令 | Shell 输出、控制命令执行 | TinyUSB |
| 日志链路 | `vprintf_log()`、`log_save/` | 系统日志 | USB 输出、网络转发、FIFO 保存 | `protocol_transmit_log()` |
| 故障诊断 | `components/debug/` | coredump 分区数据 | `/data/coredump.bin`、串口日志 | `esp_core_dump` |

## TCP / UDP 通信功能

工程中的 `TCP` / `UDP` 不是独立业务模块，而是整套设备透传链路的网络承载层。

当前实现的能力包括：

- 设备作为 `TCP Client` 或 `UDP Client` 主动连接网关
- 为不同业务创建独立端口通道
- 把 ECU / GNSS / Radio 串口数据桥接到网络
- 把网络下行数据回送到对应串口
- 通过协议通道发送业务消息和日志
- 支持断线检测、自动重连
- 支持在 `TCP` 和 `UDP` 两种传输模式之间切换

默认创建的网络端口如下：

- `3333`：协议通道
- `3334`：ECU 通道
- `3335`：GNSS 通道
- `3336`：Radio 通道

对应关系可以概括为：

```text
ECU UART    <-> ECU TCP/UDP channel    (3334)
GNSS UART   <-> GNSS TCP/UDP channel   (3335)
Radio UART  <-> Radio TCP/UDP channel  (3336)
Protocol    <-> Protocol channel       (3333)
```

实现位置：

- 网络对象创建与桥接：
  [components/transmit/transmit.c](/home/linux/code/mcbox/esp/r1931_esp_module/components/transmit/transmit.c)
- 业务通道初始化：
  [components/transmit/transmit_handle.c](/home/linux/code/mcbox/esp/r1931_esp_module/components/transmit/transmit_handle.c)
- TCP client：
  [components/tcpclient/tcp_client.c](/home/linux/code/mcbox/esp/r1931_esp_module/components/tcpclient/tcp_client.c)
- UDP client：
  [components/udpclient/udp_client.c](/home/linux/code/mcbox/esp/r1931_esp_module/components/udpclient/udp_client.c)
- UDP server：
  [components/udpserver/udp_server.c](/home/linux/code/mcbox/esp/r1931_esp_module/components/udpserver/udp_server.c)

## 关键对外接口

- HTTP 文件服务
  - 固件上传
  - 文件浏览与删除
  - OTA 触发
  - GNSS 升级触发
  - 电台升级触发
- USB Shell
  - 设备维护命令
  - 调试命令
  - 升级状态查询
- 网络传输通道
  - 业务协议收发
  - 日志上报
  - 版本信息上报

## TCP / UDP 选择机制

系统通过 NVS 中的 `protocol_type` 决定当前使用 `TCP` 还是 `UDP`。

协议枚举：

- `PROTOCOL_TYPE_TCP = 1`
- `PROTOCOL_TYPE_UDP = 2`

工作机制：

1. 启动时在 `transmit_handle_init()` 中读取 NVS 的 `protocol_type`
2. 如果没有该配置，默认使用 `TCP`
3. 根据该值创建网络对象：
   - TCP 模式：创建 `TCP Client`
   - UDP 模式：创建 `UDP Client`
4. 串口对象与网络对象建立 bridge
5. 后续所有透传链路都按当前协议工作

运行时切换流程：

1. 调用 `set_sys_transmit_protcol(PROTOCOL_TYPE_TCP)` 或 `set_sys_transmit_protcol(PROTOCOL_TYPE_UDP)`
2. 新协议值写入 NVS
3. 释放协议切换信号量
4. `protocol_switch_task()` 记录日志并重启设备
5. 系统重启后重新读取 NVS，按新的协议重新创建设备链路

这意味着当前工程的协议切换是：

- 持久化切换
- 重启后生效
- 不是热切换

协议类型的触发来源包括：

- Shell 命令
- 协议配置消息
- BLUFI 自定义配置数据

## 启动后系统行为

- 初始化 `NVS`
- 初始化网络栈、事件循环与 BLUFI
- 挂载 `/data` FAT 分区
- 启动 Web 文件服务与 OTA 服务
- 初始化串口、协议处理和传输通道
- 启动 LED 状态机、日志链路、CoreDump 检查
- 注册 Shell 命令

## 启动时序

启动主流程位于 [main.c](/home/linux/code/mcbox/esp/r1931_esp_module/main/main.c) 的 `app_main()`，执行顺序可以概括为：

1. 初始化 `NVS`
2. 读取 `bootcount` 和软件复位原因
3. 打印当前运行分区与版本信息
4. 初始化 LED、日志保存任务
5. 初始化 TinyUSB，并把日志输出重定向到 USB
6. 初始化 `Letter Shell`
7. 初始化业务协议与 BLUFI 服务
8. 初始化 Wi-Fi 扫描任务
9. 初始化传输层与传输处理模块
10. 挂载 `/data` FAT 分区并启动 HTTP 文件服务
11. 注册版本处理与 Shell 命令
12. 初始化 mDNS 服务
13. 启动版本查询任务
14. 进入主循环，周期性刷新 LED 和控制台状态

## 关键数据流

### 串口协议数据流

```text
UART/外设
  -> peripheral/
  -> protocol/ 或 protocol_ecu/
  -> transmit/
  -> tcpclient/udpclient/udpserver
  -> 远端设备
```

### 日志数据流

```text
ESP_LOG / printf
  -> vprintf_log()
  -> USB stdout
  -> send_log_callback()
  -> protocol_transmit_log()
  -> 网络发送
  -> 同时写入 log_save FIFO
```

### Web OTA 数据流

```text
浏览器上传固件
  -> HTTP File Server
  -> /data/*.bin
  -> ota_check()
  -> esp_ota_begin/write/end()
  -> ota_0 或 ota_1
  -> esp_ota_set_boot_partition()
  -> 重启切换新固件
```

### GNSS / 电台升级数据流

```text
浏览器或 Shell 指定升级文件
  -> /data 分区
  -> GNSS / radio_update 模块
  -> UART + GPIO 控制目标板卡
  -> 返回升级状态
```

## Shell 命令

当前工程已经集成一批调试命令，典型包括：

- `wifi power [num]`
- `wifi rssi`
- `ble power [num]`
- `isp [imu|ecu]`
- `version`
- `reset`
- `sn get`
- `sn set <value>`
- `radio_upgrade <firmware_path>`
- `radio_state`
- `d5_test`
- `coredump`

按用途可分为：

- 通信相关
  - `wifi power [num]`
  - `wifi rssi`
  - `ble power [num]`
- 设备维护
  - `version`
  - `reset`
  - `sn get`
  - `sn set <value>`
- 升级调试
  - `radio_upgrade <firmware_path>`
  - `radio_state`
  - `d5_test`
  - `isp [imu|ecu]`
- 故障诊断
  - `coredump`

具体实现可见 [cmd.c](/home/linux/code/mcbox/esp/r1931_esp_module/main/cmd.c)。

## 存储与分区

工程使用自定义分区表 [partitions.csv](/home/linux/code/mcbox/esp/r1931_esp_module/partitions.csv)：

- `nvs`：参数存储
- `otadata`：OTA 启动信息
- `phy_init`：PHY 初始化数据
- `factory`：出厂应用分区
- `ota_0` / `ota_1`：OTA 应用分区
- `dfat`：`/data` FAT 文件系统
- `coredump`：CoreDump 分区

其中 `/data` 分区主要用于：

- Web 上传文件
- GNSS 升级包
- 电台升级包
- CoreDump 导出文件

## Bootloader 工作机制

本工程使用 ESP-IDF 标准 bootloader，烧录布局如下：

- `0x0`：bootloader
- `0x8000`：partition table
- `0x11000`：`otadata`
- `0x20000`：应用分区起始位置

启动时的工作流程如下：

1. 芯片上电后，片上 ROM 先加载并运行 `0x0` 的 bootloader
2. bootloader 读取 `0x8000` 的分区表
3. bootloader 读取 `otadata`，判断当前应该启动哪个 app 分区
4. 如果 `otadata` 没有有效 OTA 记录，则优先回退到 `factory`
5. 如果 `otadata` 指向 `ota_0` 或 `ota_1`，则从对应 OTA 分区加载应用
6. bootloader 校验镜像头和应用镜像合法性
7. 校验通过后跳转到应用入口，系统开始执行 `app_main()`

在这个工程里，bootloader 本身不负责下载新固件，应用 OTA 的职责划分是：

- 应用层负责把新固件写入 `ota_0` 或 `ota_1`
- 应用层调用 `esp_ota_set_boot_partition()` 更新 `otadata`
- 设备重启后，bootloader 根据新的 `otadata` 选择新的 app 分区启动

因此可以把 bootloader 理解为“启动分区选择器 + 镜像校验器”，而不是“升级执行器”。

当前项目的特点：

- 支持 `factory + ota_0 + ota_1` 三个应用槽位
- 支持双分区 OTA 切换
- 当前未启用 bootloader 自动回滚
- bootloader 已开启看门狗保护与 INFO 级别日志

## OTA 与升级机制

### 应用 OTA

- 运行中的应用通过 `esp_ota_get_running_partition()` 获取当前分区
- 通过 `esp_ota_get_next_update_partition(NULL)` 选择目标 OTA 分区
- 固件文件先上传到 `/data`
- 校验镜像头后写入目标 OTA 分区
- 写入完成后设置新的 boot partition
- 删除临时固件文件并重启

应用 OTA 与 bootloader 的关系是：

- 应用只负责“写新固件 + 更新 `otadata`”
- bootloader 负责“下次启动时按 `otadata` 选择新分区并启动”
- 如果没有更新 `otadata`，bootloader 不会主动切换到新镜像

### 应用 OTA 操作流程

前置条件：

- 设备已完成 BLUFI 配网并成功接入局域网
- HTTP 文件服务已经启动
- 待升级固件为 `ESP32-S3` 应用镜像
- 固件文件大小不超过 app 分区大小

操作步骤：

1. 访问设备 Web 文件服务首页
2. 将新的应用固件上传到 `/data`
3. 服务端把上传文件保存到 FAT 分区
4. 调用 OTA 入口，请求体包含：

```json
{
  "Filename": "xxx.bin"
}
```

5. 服务端拼出完整路径 `/data/xxx.bin`
6. 执行 `ota_check()`，校验镜像头和 `chip_id`
7. 校验通过后调用 `ota_start()` 置位 OTA 标志
8. 后台 OTA 任务打开文件，选择下一个 OTA 分区
9. 顺序执行：
   - `esp_ota_begin()`
   - `esp_ota_write()`
   - `esp_ota_end()`
   - `esp_ota_set_boot_partition()`
10. 删除 `/data` 下的临时固件文件
11. 记录软件复位原因
12. 延时后重启，切换到新分区启动

操作结果：

- 成功：HTTP 返回 `OK`，设备重启后运行新版本
- 失败：返回镜像校验失败、文件不存在或写分区失败等错误

实现位置：

- OTA 文件检查与启动入口：
  [components/webota/file_server.c](/home/linux/code/mcbox/esp/r1931_esp_module/components/webota/file_server.c)
- OTA 核心写分区逻辑：
  [components/webota/ota.c](/home/linux/code/mcbox/esp/r1931_esp_module/components/webota/ota.c)

### GNSS 板卡升级

- 升级文件先落盘到 `/data`
- 由 `GnssBoard_update` 组件通过串口和 GPIO 控制目标板卡
- 支持 loader 与 firmware 双文件流程

### GNSS 板卡升级操作流程

前置条件：

- `/data` 分区已挂载成功
- 已经上传 `loader` 和 `firmware` 两个文件
- 客户端能够提供这两个文件的 MD5

请求体格式：

```json
{
  "LoaderFileName": "loader.bin",
  "FirmwareFileName": "firmware.bin",
  "LoaderFileMD5": "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
  "FirmwareFileMD5": "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy"
}
```

操作步骤：

1. 客户端先把 `loader` 和 `firmware` 上传到 `/data`
2. 调用 GNSS 升级启动接口
3. 服务端检查两个文件是否存在
4. 分别打开两个文件并校验 MD5
5. 校验通过后拼出完整路径：
   - `/data/<loader>`
   - `/data/<firmware>`
6. 调用 `GnssBoard_upgrade_task_start(loader, firmware)`
7. 后台升级任务开始通过 GPIO + UART 执行升级
8. 客户端轮询状态接口获取：
   - 当前状态
   - loader 总大小/已发送大小
   - firmware 总大小/已发送大小

结果判断：

- 成功：状态进入 `UPGRADE_SUCCESS`
- 失败：状态进入失败态，或 HTTP 直接返回文件不存在/MD5 校验失败

实现位置：

- HTTP 启动入口：
  [components/webota/file_server.c](/home/linux/code/mcbox/esp/r1931_esp_module/components/webota/file_server.c)
- 板卡升级逻辑：
  [components/GnssBoard_update](/home/linux/code/mcbox/esp/r1931_esp_module/components/GnssBoard_update)

### 电台升级

- 根据文件名自动识别目标电台类型
- `HX1022D` 使用自定义升级流程
- `D5` 使用 `XMODEM`
- 升级状态可通过接口和 Shell 命令查询

### 电台升级操作流程

前置条件：

- 电台固件文件已经上传到 `/data`
- 电台正确连接到对应串口和控制 GPIO
- 文件名建议包含型号特征，便于自动识别

Web 请求体格式：

```json
{
  "FirmwareFileName": "d5_firmware.bin"
}
```

操作步骤：

1. 上传电台固件到 `/data`
2. 调用电台升级启动接口
3. 服务端检查 `/data/<FirmwareFileName>` 是否存在
4. 拼出完整固件路径
5. 调用 `radio_upgrade_task_start(path)`
6. `radio_update` 模块根据文件名自动识别类型：
   - 包含 `d5` -> `D5`
   - 其他 -> `HX1022D`
7. 根据电台类型进入对应升级流程
   - `HX1022D`：boot 模式、自定义写页流程
   - `D5`：进入配置模式、进入 bootloader、执行 `XMODEM`
8. 客户端轮询升级状态接口，获取：
   - 总文件大小
   - 已发送大小
   - 当前状态
   - 电台类型

Shell 操作方式：

```bash
radio_upgrade /data/d5_firmware.bin
radio_state
```

结果判断：

- 成功：状态进入 `RADIO_UPGRADE_SUCCESS`
- 失败：状态进入 `RADIO_UPGRADE_FAILED` 或具体阶段超时

实现位置：

- HTTP 启动入口：
  [components/webota/file_server.c](/home/linux/code/mcbox/esp/r1931_esp_module/components/webota/file_server.c)
- 电台升级逻辑：
  [components/radio_update/radio_upgrade.cpp](/home/linux/code/mcbox/esp/r1931_esp_module/components/radio_update/radio_upgrade.cpp)

## Web 接口摘要

当前文件服务注册了多类 HTTP 接口，典型包括：

- `GET /`：文件列表页面
- `POST /upload/*`：上传文件到 `/data`
- `POST /delete/*`：删除文件
- OTA 相关接口：
  - 应用 OTA 启动
  - GNSS 升级启动/状态查询/清理
  - 电台升级启动/状态查询/清理

这些 URI 注册逻辑位于 [components/webota/file_server.c](/home/linux/code/mcbox/esp/r1931_esp_module/components/webota/file_server.c)。

## 升级失败时优先检查

- `/data` 分区是否已成功挂载
- 上传文件是否完整，文件名是否正确
- 应用 OTA 镜像是否为 `ESP32-S3`
- GNSS 升级的 `loader` / `firmware` 的 MD5 是否匹配
- 电台串口、复位 GPIO、电源是否稳定
- 当前是否已有升级任务正在运行

## 运行状态指示

主循环会根据 BLE、Wi-Fi STA、业务传输连接状态切换 LED 状态：

- 未建立 BLE：默认状态
- BLE 已连接但未联网：等待配网/联网
- 已联网但业务链路未建立：等待透传连接
- 已联网且业务链路建立：正常工作

LED 控制逻辑见 [main.c](/home/linux/code/mcbox/esp/r1931_esp_module/main/main.c) 中的 `led_task()` 与 `get_state_task()`。

## 构建环境

- 目标芯片：`ESP32-S3`
- 当前已验证环境：`ESP-IDF v5.5.2`
- 项目名：`svea_lite`

推荐使用本机激活脚本：

```bash
source /home/linux/.espressif/tools/activate_idf_v5.5.2.sh
```

## 编译

```bash
cd /home/linux/code/mcbox/esp/r1931_esp_module
source /home/linux/.espressif/tools/activate_idf_v5.5.2.sh
idf.py build
```

## 烧录

```bash
idf.py -p /dev/ttyACM0 flash
```

或使用构建产物直接烧录：

```bash
python -m esptool --chip esp32s3 -b 460800 --before default_reset --after hard_reset write_flash --flash_mode dio --flash_size 16MB --flash_freq 80m 0x0 build/bootloader/bootloader.bin 0x8000 build/partition_table/partition-table.bin 0x11000 build/ota_data_initial.bin 0x20000 build/svea_lite.bin
```

## 相关文档

- [SUMMARY.md](/home/linux/code/mcbox/esp/r1931_esp_module/SUMMARY.md)
- [RADIO_UPGRADE_TEST.md](/home/linux/code/mcbox/esp/r1931_esp_module/RADIO_UPGRADE_TEST.md)
- [RADIO_UPGRADE_DEBUG_GUIDE.md](/home/linux/code/mcbox/esp/r1931_esp_module/RADIO_UPGRADE_DEBUG_GUIDE.md)
- [WEB_RADIO_UPGRADE_GUIDE.md](/home/linux/code/mcbox/esp/r1931_esp_module/WEB_RADIO_UPGRADE_GUIDE.md)
- [STORAGE_TROUBLESHOOTING.md](/home/linux/code/mcbox/esp/r1931_esp_module/STORAGE_TROUBLESHOOTING.md)
- [FILESYSTEM_FRAGMENTATION_GUIDE.md](/home/linux/code/mcbox/esp/r1931_esp_module/FILESYSTEM_FRAGMENTATION_GUIDE.md)

## 备注

- 工程当前已经适配 `ESP-IDF 5.5.2`
- 若切换不同 IDF 版本，`sdkconfig` 可能会发生自动迁移
- `.vscode` 工作区配置需要与本机 ESP-IDF 安装路径保持一致
