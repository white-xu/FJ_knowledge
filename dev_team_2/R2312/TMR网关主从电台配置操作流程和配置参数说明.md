# Tmr⽹关主从电台配置操作流程和配置参数说明

⼀、电台固件版本(建议从电台开发⼈员获取最新版本升级)
代码块 1 HX-DU1018D FJR2108-DTM-400 Fjdynamics **Corporation**
2 Soft ver:v1.0.1 2023-10-19 **21:29**
⼆、电台AT命令基本操作说明 1 电台基本操作说明 1. 电台模块上电,默认进⼊数据模式:
代码块 1 FJ-RAIL-RADIO
2 d_mode g

## 2. 进⼊配置模式:

代码块 1 2 3 4 5 6 命令:
"+++"
应答:
"c_mode a rssiValue [-103 **dBm]**
OK"
3. 退出配置模式,进⼊数据模式:
代码块 命令:
1 2
"ATA\r\n" 应答:
"ATA
3 4 4. 查询版本信息:

## 代码块

1 命令:
2 3 4 5 6
"AT&V\r\n" 应答:
"AT&V
HX-DU1018D FJR2108-DTM-400 Fjdynamics **Corporation**
Soft ver:v1.0.1 2023-10-19 **21:29**
S/N:FJLQ23123700060ZC
S101=0 Operating **Mode**
S102=1 Serial BAUD **rate**
S103=1 Wireless Link **Rate**
S104=100 Network **address**
S105=1 Unit **address**
S108=H Output **Power**
S186=6 Protocol **Selection**
S133=0 Network **Type**
S140=255 Destination **address**
S128=255 Modem **Type**
OK
>"
7 8 9 10 11 12 13 14 15 16 17 18 19

## 5. 保存参数 代码块

1 命令:
2
"AT&W\r\n" 应答:
"AT&W
> OK"
3 4 5

## 6. 重启命令 代码块

1 命令:
2 3 4
"reset\r\n" 应答:
"reset"

## 2 主电台初始化设置:

ATS101=0 ATS102=1 设置电台端的串⼝波特率为115200 ATS103=1 设置空中速率为115200 ATS104=100 设置⽹络地址为100 ATS105=225 设置本机ID为1 ATS133=0 设置点对多点模式 ATS140=255 设置⽬标ID为255 ATS186=6 设置协议⽅式为6:FJNET1⾃研协议 ATS300=0 ATP0=00 450.125 450.125 设置电台的通道和频点

## 3 从电台初始化设置:

ATS101=0 ATS102=1 设置电台端的串⼝波特率为115200 ATS103=1 设置空中速率为115200 ATS104=100 设置⽹络地址为100 ATS105=255 设置本机ID为255 ATS133=0 设置点对多点模式 ATS140=255 设置⽬标ID为1 ATS186=6 设置协议⽅式为6:FJNET1⾃研协议 ATS300=0 ATP0=00 450.125 450.125 设置电台的通道和频点: 通道0

## 三、⽹关透传协议

A1⽹关透传协议 V1