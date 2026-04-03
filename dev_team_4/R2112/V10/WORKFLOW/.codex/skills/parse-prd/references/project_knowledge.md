# R2112 fjservice 项目知识库索引

本文件为需求解析提供项目上下文，指向实际的代码和规格文件。

## 项目路径

- 工作目录: `/home/fj/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice`
- 框架规格目录: `agent/project/ProjectSpec_*.json`
- 通信协议文档: `knowlodge/R2112接收机通信协议.docx`
- PRD 存放目录: `agent/` (文件名匹配 `*PRD*.md`)

## 架构规格文件用途

| 文件 | 内容 | 何时读取 |
|------|------|----------|
| `ProjectSpec_01_architecture.json` | Socket服务器、IPC机制、EB90协议帧格式 | 判断通信通道和协议结构时 |
| `ProjectSpec_02_commands.json` | 全部120+ CMD命令定义及handler映射 | 判断是否需要新增CMD、查找现有CMD时 |
| `ProjectSpec_03_modules.json` | 全部功能模块详情(GNSS/IMU/Radio等) | 判断涉及哪些模块、查找现有实现时 |
| `ProjectSpec_04_hardware.json` | 串口设备表、线程清单、同步机制 | 涉及硬件交互、串口通信时 |

## 核心代码文件

| 文件 | 职责 | 行数 |
|------|------|------|
| `fj_api.c/h` | EB90协议解析、CMD分发 | 4717 |
| `fj_main.c` | 主入口、线程创建 | 2378 |
| `fj_gnss.c/h` | GNSS板卡管理(UM980/K803/X5) | 3287 |
| `fj_x5.c/h` | X5板卡SBF协议解析 | - |
| `fj_radio.c/h` | 电台驱动 | 1795 |
| `fj_fssimu_p.c/h` | IMU专业版驱动 | 1679 |
| `fj_config.c/h` | 配置管理 | 1466 |
| `fj_ntrip.c/h` | NTRIP客户端 | 1608 |
| `fj_power.c/h` | 电源管理 | - |
| `fj_factory_test.c/h` | 产测系统 | 1900 |

## CMD命令号段

| 范围 | 类别 | FIRST_CMD |
|------|------|-----------|
| 0x0100-0x01FF | 配置/设置命令 (APP→接收机) | 0x01 |
| 0x0250-0x0290 | 查询命令 (APP→接收机) | 0x02 |
| 0x0300-0x03FF | 主动上报命令 (接收机→APP) | 0x03 |
| 0x0400-0x04FF | OTA/特殊命令 | 0x04 |
| 0x0500-0x0527 | 产测命令 | 0x05 |

## EB90协议帧格式

```
HEAD(0xEB 0x90) | VER(4B) | SEQ(2B) | LEN(2B) | CMD(2B) | DATA(NB) | CHECKSUM(1B) | TAIL(0x0D 0x0A)
```

## Socket端口

| 端口 | 用途 |
|------|------|
| 8786 | WiFi APP命令通道 (EB90) |
| 1217 | uiservice (LCD) |
| 1219 | camservice |
| 1220 | Bluetooth |
| 2101 | NTRIP RTCM |
| 1218 | 产测 |

## 串口设备

| 设备 | 连接 |
|------|------|
| /dev/ttyHS1 | GNSS板卡 COM1 |
| /dev/ttyWCH0 | IMU模组 |
| /dev/ttyWCH1 | 电台 |
| /dev/ttyWCH2 | GNSS板卡 COM3 |
| /dev/ttyWCH3 | 激光/LiDAR |
