# Datasheet Index

当前仓库 `datasheet/` 目录的本地手册索引。用于先定位手册，再定向提取协议、数据字段和接口信息。

## 1. 按类别索引

| 类别 | 芯片/模组 | 主要用途 | 协议/接口 | 文件 |
|------|-----------|----------|-----------|------|
| Battery | SH366003 | 电池管理/电量信息 | 电池管理 | `datasheet/Battery/SH366003用户指南 V1.05-20221013.md` |
| Charger | MP2760GVT | 充电芯片 | I2C/寄存器 | `datasheet/Charger/MP2760GVT.md` |
| Distance | LG5 | 激光测距 | ASCII | `datasheet/Distance/LG5/FJZN-LG5-DZ-GGS-V10-250428.md` |
| IMU | FSS-IMU614E-B | 大角度倾斜模组 | AT + Binary | `datasheet/IMU/FSS-IMU614E-B_Datasheet_产品手册V1.10-250123.md` |
| IMU | FSS-IMU614E-P | 倾斜测绘模组 | AT + Binary | `datasheet/IMU/FSS-IMU614E-P倾斜测绘_Datasheet_产品手册V5.0-220530.md` |
| IMU | FSS-IMU614E-P / PRO | 倾斜测绘模组 | AT + Binary | `datasheet/IMU/FSS-IMU614E-P&P-PRO倾斜测绘产品手册V2.1_20250709.md` |
| IMU | 614E-P & PRO 标定 | 激光/对中杆标定 | 标定流程 | `datasheet/IMU/614E-P&P-PRO激光_对中杆标定流程V2.2.md` |
| Led | AW9110B | LED 驱动 | I2C/寄存器 | `datasheet/Led/AW9110B.md` |
| Lidar | JT128 | LiDAR | 厂商协议 | `datasheet/Lidar/jt128/JT128_用户手册_J01-zh-250920.md` |
| Lidar | Livox Mid-360 | LiDAR | 厂商协议 | `datasheet/Lidar/mid360/Livox_Mid-360_User_Manual_CHS.md` |
| Radio | HX-DU1018D | 400M 电台 | AT | `datasheet/RADIO/DU1018D/HX-DU1018D+ 400M定频常用AT命令汇总-外发客户使用-20220525(1).md` |
| Radio | HX-DU2017D | 跳频电台 | AT | `datasheet/RADIO/DU2017D/HX-DU2017D跳频电台使用指南.md` |
| Radio | HX-M5 | 电台 | AT | `datasheet/RADIO/M5/M5定频常用AT命令汇总-外发客户使用-20240903.md` |
| RTK | UM980 | GNSS 板卡 | ASCII / 版本说明 | `datasheet/RTK/UM980/Release_Note UM980_Build16606_CH_20241024_V3.md` |
| RTK | mosaic-X5 | GNSS 板卡 | SBF / NMEA / 配置命令 | `datasheet/RTK/X5/mosaic-X5 Firmware v4.14.4 Reference Guide.md` |
| SC206E | Bluetooth API | 蓝牙接口 | Linux BT API | `datasheet/SC206E/BT/Quectel_SC206E_Series_Linux_Bluetooth_API_User_Guide_V1.0.0_Preliminary_20221012.md` |
| SC206E | Btapp | 蓝牙应用 | Linux BT APP | `datasheet/SC206E/BT/Quectel_SC206E_Series_Linux_Btapp_User_Guide_V1.0.0_Preliminary_20221012.md` |
| SC206E | GPIO | GPIO 配置 | GPIO | `datasheet/SC206E/GPIO/Quectel_SC200E&SC206E_Series_GPIO_Configuration_V1.1.md` |
| SC206E | GPIO | GPIO 开发 | GPIO | `datasheet/SC206E/GPIO/Quectel_SC206E系列_GPIO_开发指导_V1.0.0_Preliminary_20230228.md` |
| SC206E | I2C | I2C 开发 | I2C | `datasheet/SC206E/I2C/Quectel_SC206E系列_I2C_开发指导_V1.0.0_Preliminary_20230228.md` |
| SC206E | QLRIL | 4G/RIL | RIL API | `datasheet/SC206E/Ril/Quectel_SC206E系列_QLRIL_参考手册_V1.0.0_Preliminary_20221209.md` |
| SC206E | Camera | 摄像头驱动 | Camera | `datasheet/SC206E/camera/Quectel_SC206E系列_摄像头驱动_开发指导_V1.0.0_Preliminary_20221114.md` |
| Spi2Uart | CH9434DS1 | SPI 转 UART 桥 | SPI / UART | `datasheet/Spi2Uart/CH9434DS1.md` |

## 2. 按开发问题查找

### 2.1 获取传感器数据

| 场景 | 优先文件 |
|------|----------|
| IMU 输出角度/姿态/定位融合数据 | `datasheet/IMU/FSS-IMU614E-P&P-PRO倾斜测绘产品手册V2.1_20250709.md` |
| IMU 兼容旧版协议 | `datasheet/IMU/FSS-IMU614E-P倾斜测绘_Datasheet_产品手册V5.0-220530.md` |
| IMU 大角度版本 | `datasheet/IMU/FSS-IMU614E-B_Datasheet_产品手册V1.10-250123.md` |
| X5 GNSS 质量/状态/SBF 消息 | `datasheet/RTK/X5/mosaic-X5 Firmware v4.14.4 Reference Guide.md` |
| 激光测距输出 | `datasheet/Distance/LG5/FJZN-LG5-DZ-GGS-V10-250428.md` |
| LiDAR 数据/接口 | `datasheet/Lidar/jt128/JT128_用户手册_J01-zh-250920.md` / `datasheet/Lidar/mid360/Livox_Mid-360_User_Manual_CHS.md` |
| 电池/电量/温度 | `datasheet/Battery/SH366003用户指南 V1.05-20221013.md` |

### 2.2 配置接口或驱动

| 场景 | 优先文件 |
|------|----------|
| 充电芯片寄存器/I2C | `datasheet/Charger/MP2760GVT.md` |
| LED 控制 | `datasheet/Led/AW9110B.md` |
| GPIO 控制 | `datasheet/SC206E/GPIO/Quectel_SC200E&SC206E_Series_GPIO_Configuration_V1.1.md` |
| I2C 总线开发 | `datasheet/SC206E/I2C/Quectel_SC206E系列_I2C_开发指导_V1.0.0_Preliminary_20230228.md` |
| SPI 转串口桥 | `datasheet/Spi2Uart/CH9434DS1.md` |
| 摄像头驱动接入 | `datasheet/SC206E/camera/Quectel_SC206E系列_摄像头驱动_开发指导_V1.0.0_Preliminary_20221114.md` |

### 2.3 串口协议/AT 指令

| 模组 | 协议 | 优先文件 |
|------|------|----------|
| X5 | SBF / setSBFOutput / NMEA | `datasheet/RTK/X5/mosaic-X5 Firmware v4.14.4 Reference Guide.md` |
| UM980 | ASCII / 版本行为 | `datasheet/RTK/UM980/Release_Note UM980_Build16606_CH_20241024_V3.md` |
| FSS IMU | AT + Binary | `datasheet/IMU/FSS-IMU614E-P&P-PRO倾斜测绘产品手册V2.1_20250709.md` |
| HX-DU1018D | AT | `datasheet/RADIO/DU1018D/HX-DU1018D+ 400M定频常用AT命令汇总-外发客户使用-20220525(1).md` |
| HX-DU2017D | AT | `datasheet/RADIO/DU2017D/HX-DU2017D跳频电台使用指南.md` |
| HX-M5 | AT | `datasheet/RADIO/M5/M5定频常用AT命令汇总-外发客户使用-20240903.md` |

## 3. 关键检索词建议

### 3.1 GNSS / X5

- `QualityInd`
- `RFStatus`
- `setSBFOutput`
- `PVT`
- `NMEA`
- `COM3`

### 3.2 IMU

- `AT+`
- `angle`
- `roll`
- `pitch`
- `yaw`
- `out rate`
- `binary`

### 3.3 电池/充电/LED

- `register`
- `I2C`
- `voltage`
- `current`
- `temperature`
- `charge`
- `brightness`

### 3.4 SC206E 平台

- `GPIO`
- `I2C`
- `RIL`
- `camera`
- `Bluetooth`

## 4. 阅读优先级建议

1. 先读与当前芯片完全匹配的手册。
2. 若同一模组有多版本手册，优先读版本更新、内容更完整的文件。
3. 若需求是“取数据”，优先找消息格式和字段定义，不先读背景说明。
4. 若需求是“改驱动”，读完 datasheet 后一定要回看现有驱动代码，确认项目当前实现偏差。

## 5. 已知经验

1. X5 质量指示优先依赖 `QualityInd`。
2. X5 的 `setSBFOutput` 支持在已有 block 列表上直接追加，不需要额外新增一条新的 `setSBFOutput`。
3. IMU 类手册通常同时包含 AT 配置命令和二进制输出结构，开发时要两部分一起读。
