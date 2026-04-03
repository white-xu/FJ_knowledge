SH366006

Preliminary                                        SBS Solution 用户指南

1. 特点
- 可灵活配置 2, 3 和 4 串的锂离子或锂聚合物电池
- 采用先进准确的Fusion Gauge 算法计算剩余容量
- 兼容SBS V1.1规范，支持高频400 kHz通讯
- 可编程的电压、电流和温度保护
- 支持内部和外部电芯平衡
- 正端NMOS驱动
- 低功耗模式:  休眠模式和掉电模式
- 精准的JEITA充电算法
- 五阶段充电模式功能
- 支持 Turbo Mode (Intel DBPT2.0)
- 支持 SHA-1 认证
- 封装: QFN40L(5*5)
2. 引脚配置
| ESUF HCCV | KCAP        |         |
| --------- | ----------- | ------- |
|           | GSD GHC TAB | 1CV 2CV |
DO CN
30  29  28  27  26   25  24   23   22  21
| VDD 31    |     | 20 VC3  |
| --------- | --- | ------- |
| VDD2 32   |     | 19 VC4  |
| GND 33    |     | 18 VC5  |
| RESETB 34 |     | 17 ASR1 |
| /PFIN 35  |     | 16 ASR2 |
SH366006
| NC 36 |     | 15 GSR2  |
| ----- | --- | -------- |
| NC 37 |     | 14 GSR1  |
| NC 38 |     | 13 VCELL |
| 39    |     | 12 TS1   |
NC
| 40  |     | 11  |
| --- | --- | --- |
| NC  |     | TS2 |
1    2    3    4    5     6    7     8    9    10
| CN CN CN 1PMET | 2PMET 3PMET 4PMET ADS | LCS SERP/ |
| -------------- | --------------------- | --------- |

QFN40L
图.1 引
1

方案用户指南
| Preliminary |     |                                       SH366006 SBS |     |     |
| ----------- | --- | -------------------------------------------------- | --- | --- |
|             |     |                                                    |     |     |
3. 引脚描述
| 引脚  | 名称    | I/O  | 描述           |     |
| --- | ----- | ---- | ------------ | --- |
| 25  | DSG   | O    | 放电MOSFET控制端  |     |
| 26  | PACK  | I    | PACK端输入端     |     |
| 28  | VCCH  | P    | VCCH供电输入端    |     |
预充电PCHG控制端
| 29  | OD    | O   |              |     |
| --- | ----- | --- | ------------ | --- |
| 30  | FUSE  | O   | 二级保护输出端      |     |
| 31  | VDD   | P   | 内部3V电源输出端    |     |
| 32  | VDD2  | P   | 内部1.8V电源输出端  |     |
地
| 33              | GND     | P   |            |     |
| --------------- | ------- | --- | ---------- | --- |
| 34              | RESETB  | I   | 复位控制端      |     |
| 35              | /PFIN   | I   | 二级保护输入检测端  |     |
| 1-3, 27, 36-40  | NC      | NC  | NC         |     |
| 4               | TEMP1   | O   | 温度输入控制引脚1  |     |
温度输入控制引脚2
| 5   | TEMP2  | O    |             |     |
| --- | ------ | ---- | ----------- | --- |
| 6   | TEMP3  | O    | 温度输入控制引脚3   |     |
| 7   | TEMP4  | O    | 温度输入控制引脚4   |     |
| 8   | SDA    | I/O  | SMBus通讯数据线  |     |
SMBus通讯时钟线
| 9   | SCL    | I/O  |           |     |
| --- | ------ | ---- | --------- | --- |
| 10  | /PRES  | I/O  | 系统接入检测端   |     |
| 11  | TS2    | I    | 温度测量输入端2  |     |
| 12  | TS1    | I    | 温度测量输入端1  |     |
电压测量输入端
| 13  | VCELL  | I   |          |     |
| --- | ------ | --- | -------- | --- |
| 14  | GSR1   | I   | 电流测量输入端  |     |
| 15  | GSR2   | I   | 电流测量输入端  |     |
| 16  | ASR2   | I   | 电流保护输入端  |     |
电流保护输入端
| 17  | ASR1  | I   |             |     |
| --- | ----- | --- | ----------- | --- |
| 18  | VC5   | I   | 电芯最低电压点接入端  |     |
| 19  | VC4   | I   | 电芯第四高电压接入端  |     |
| 20  | VC3   | I   | 电芯第三高电压接入端  |     |
电芯第二高电压接入端
| 21  | VC2  | I   |              |     |
| --- | ---- | --- | ------------ | --- |
| 22  | VC1  | I   | 电芯第一高电压接入端   |     |
| 23  | BAT  | P   | BAT供电输入端     |     |
| 24  | CHG  | O   | 充电MOSFET控制端  |     |
表1 引脚描述

2

方案用户指南
Preliminary SH366006 SBS
4介绍
SH366006集成Fusion Gauge和保护芯片为一体，为电池组或内置系统提供解决方案。SH366006集成高性能模拟外设可以测量和记
录锂离子或锂聚合物电池的准确可用电量。SH366006监控电池电量、电压及其他主要参数，并将这些信息通过串行通信总线向系统主
机报告。SH366006 还集成模拟前端(AFE)来提供短路和过载保护。根据电压、电流、温度、老化等所处的不同状态，电池的
ChargingVoltage() 和 ChargingCurrent()也会变化。此外，SH36006应用先进的Fusion Gauge算法，在每个循环后通过分析电压、电流、
温度以及相关参数，计算剩余容量。
5.功能描述
5.1 系统工作状态
在SH366006侦测到PRES引脚为低电平时，则认为电池已经接入了系统，SH366006进入正常的运行模式，同时设置BatteryStatus()
中的[PRES]位，且放电 MOS在 1秒内打开。当Pack从系统端移除时，PRES引脚输入高电平，SH366006进入电池移除状态，且关闭
充放电MOS。如果 Operation Cfg B 中[NR]标志位置1，PRES输入可以Floating，但是此时系统端将认作电池包一直接入。
SH366006测量单节电芯的电压、电池包电压、温度和电流。SH366006还可以检测可充电电池充入或者放出的电荷量，并估算电池
自放电。
5.2 参数测量
SH366006通过采样电阻电压来计算电流值，通过最新Fusion Gauge算法获取剩余电量，并每秒更新一次剩余电量RemCap。SH366006
每秒测量一次Cell温度、FET温度、各串Cell电压及电池组电压。通过Operation Cfg A中Bit9-8可配置电池组结构为2串、3串或4串电芯。
5.3 Gas Gauging
SH366006采用先进的的FusionGauge算法，通过库仑积分与开路电压相结合的方法，综合考虑当前电流、电压、温度与剩余电量，
来实现智能电池的电量计量。
在充电或放电过程中，通过库仑积分来实时更新电池组的剩余容量。同时，在充电、放电或静置状态下，当满足特定条件时，根
据测量的电流、电压和温度等相关数据，对电池组的容量进行更新调整。另外 Fusion Gauge 能够补偿电池老化、温度以及放电倍率等
因素对SOC的影响，使SOC的值更准确。
RemainCapacity() (RemCap)表示电池组当前可用剩余电量。依据 BatteryMode()中的 Bit15设置有 mAh和 10mWh两种表示方式。
SH366006在充电、放电和静置状态下均可对RemCap进行调整。
FullChargeCapacity() (FCC) 表示电池组实际最大容量。依据 BatteryMode()中的 Bit15 设置有 mAh 和 10mWh 两种表示方式。
SH366006在充电、放电和静置状态下均可对FCC进行调整。
5.4 JEITA 温度范围
SH366006 遵循 JEITA 规范，在不同的温度范围下定义不同的充电电压和充电电流。在充电允许的条件下，温度范围分为如下四
种：
T1 – T2 : 低温充电范围（JT1<T≤JT2）
T2 – T3 : 标准温度充电范围（JT2<T≤JT3）
T3 – T4 : 高温充电范围（JT3<T≤JT4）
T5 – T6 : 推荐充电范围（JT5<T≤JT6）
3

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |
| ----------- | -------------------------------------------------- | --- | --- |
|             |                                                    |     |     |
Data Flash中设置温度范围需遵循格式JT1 ≤JT2 ≤JT5 ≤JT6 ≤JT3 ≤JT4
JT1 : 低温充电温度范围下限值
JT2 : 低温充电温度范围上限值和标准温度充电范围下限值
JT5 : 标准充电温度低范围的上限值和推荐充电温度范围下限值
JT6 : 推荐充电温度范围的上限值和标准充电温度高范围的下限值
JT3 : 标准充电温度高范围的上限值和高温充电温度范围下限值
JT4 : 高温充电范围上限值
  为了防止充电温度范围跳变，SH366006在DF参数表中增加了温度迟滞阈值Temp Hys。因此，有效的温度范围取决于之前的状态
加上温度迟滞和当前的实际温度，可以通过状态寄存器TempRange中的标志位来显示，如表2：
| 标志位  | 温度范围             | 充电状态       |     |
| ---- | ---------------- | ---------- | --- |
| UT   | Temp≤JT1         | 充电暂缓或充电抑制  |     |
| LT   | JT1 < Temp ≤JT2  | 低温充电温度范围   |     |
标准温度充电温度低
| STL  | JT2 < Temp ≤JT5  |              |     |
| ---- | ---------------- | ------------ | --- |
| RT   | JT5 < Temp ≤JT6  | 标准温度充电温度高    |     |
| STH  | JT3 < Temp≤JT4   | 高温充电温度或充电抑制  |     |
| OT   | JT4 ≤Temp        | 充电暂缓或充电抑制    |     |
表2 SH366006 温度区间

4

方案用户指南
|     | Preliminary |                                       SH366006 SBS |     |     |     |     |
| --- | ----------- | -------------------------------------------------- | --- | --- | --- | --- |
|     |             |                                                    |     |     |     |     |

图2 JEITA 温度区间切换和对应旗标
start
Temperature()<=JT1 N Temperature()<=JT2 N Temperature()<=JT5 N N N
+Temp Hys? +Temp Hys? +Temp Hys? Temperature()<=JT6? Temperature()<=JT3? Temperature()<=JT4?
N
| Y    | Y    | Y     | Y    | Y     | Y    |      |
| ---- | ---- | ----- | ---- | ----- | ---- | ---- |
| UT=1 | LT=1 | STL=1 | RT=1 | STH=1 | HT=1 | OT=1 |
In UT Temp Range In LT Temp Range In STL Temp Range In RT Temp Range In STH Temp Range In HT Temp Range In OT Temp Range

图3 JEITA温度区间定义 (温度由低到高)
start
Temperature()>=JT4 N Temperature()>=JT3 N Temperature()>=JT6 N N N
-Temp Hys? -Temp Hys? -Temp Hys? Temperature()>=JT5? Temperature()>=JT2? Temperature()>=JT1? N
| Y    | Y    | Y     | Y    | Y     | Y    |      |
| ---- | ---- | ----- | ---- | ----- | ---- | ---- |
| OT=1 | HT=1 | STH=1 | RT=1 | STL=1 | LT=1 | UT=1 |
In OT Temp Range In HT Temp Range In STH Temp Range In RT Temp Range In STL Temp Range In LT Temp Range In UT Temp Range

图4 JEITA温度区间定义 (温度由高到低)
5

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |     |
| ----------- | -------------------------------------------------- | --- | --- | --- |
|             |                                                    |     |     |     |
5.5 充电管理
SH366006的充电算法将恒流充电电流所需的ChargingCurrent()和恒压充电电压所需的ChargingVoltage()，报告给智能充电器。系统
通过读取充电状态标志位，可以知道SH366006的实际充电状态。
5.5.1 充电和温度范围
SH366006在不同的温度范围下要求有不同的ChargingVoltage()和ChargingCurrent()。
条件  电芯电压范围
CellMaxVolt < Cell Voltage Threshold 1 或 CellMinVolt<Precharge Start Voltage  ChargingStatus()[PV] = 1
Cell Voltage Threshold 1 < CellMaxVolt < Cell Voltage Threshold 2  ChargingStatus()[LV] = 1
Cell Voltage Threshold 2 < CellMaxVolt < Cell Voltage Threshold 3  ChargingStatus()[MV] = 1
Cell Voltage Threshold 3 < CellMaxVolt  ChargingStatus()[HV] = 1
表3 SH366006 电芯电压区间
另外，ChargingCurrent()可根据电芯电压设置。通过3个电芯电压阈值定义4个电芯电压范围：Cell Voltage Threshold 1, Cell Voltage
Threshold 2和 Cell Voltage Threshold 3。充电过程中，电芯电压升高，充电电流随着电芯电压范围的变化而变化。然而，如果电芯电压
下降，只有检测到系统处于放电或静置模式时，充电电流才会根据不同电芯电压范围而发生变化，否则不会改变。同样，为了防止电
芯电压范围跳变，也增加电芯电压阈值迟滞Cell Voltage Thresh Hys。

| 温度区间  | 电压区间  | ChargingVoltage()  | ChargingCurrent()    |     |
| ----- | ----- | ------------------ | -------------------- | --- |
| UT    | -     | 0                  | 0                    |     |
|       | PV    |                    | Pre-chg Current      |     |
|       | LV    |                    | LT Chg Current 1     |     |
| LT    |       | LT Chg Voltage     |                      |     |
|       | MV    |                    | LT Chg Current 2     |     |
|       | HV    |                    | LT Chg Current 3     |     |
|       | PV    |                    | Pre-chg Current      |     |
|       | LV    |                    | STL Chg Current 1    |     |
| STL   |       | STL Chg Voltage    |                      |     |
|       | MV    |                    | STL Chg Current 2    |     |
|       | HV    |                    | STL Chg Current 3    |     |
|       | PV    |                    | Pre-chg Current      |     |
|       | LV    |                    | RT Chg Current 1     |     |
| RT    |       | RT Chg Voltage     |                      |     |
|       | MV    |                    | RT Chg Current 2     |     |
|       | HV    |                    | RT Chg Current 3     |     |
|       | PV    |                    | Pre-chg Current      |     |
|       | LV    |                    | STH Chg Current 1    |     |
| STH   |       | STH Chg Voltage    |                      |     |
|       | MV    |                    | STH Chg Current 2    |     |
|       | HV    |                    | STH Chg Current 3    |     |
6

方案用户指南
| Preliminary |                                       SH366006 SBS |                   |     |     |
| ----------- | -------------------------------------------------- | ----------------- | --- | --- |
|             |                                                    |                   |     |     |
|             | PV                                                 | Pre-chg Current   |     |     |
|             | LV                                                 | HT Chg Current 1  |     |     |
| HT          | HT Chg Voltage                                     |                   |     |     |
|             | MV                                                 | HT Chg Current 2  |     |     |
|             | HV                                                 | HT Chg Current 3  |     |     |
| OT          | -                                                  | 0                 | 0   |     |
表4 基于温度区间和电压区间的ChargingVoltage() 和 ChargingCurrent()
低温充电
当 检测到温度处于 LT(JT1 ≤T＜JT2)温度范围时，进入低温充电，ChargingStatus() 的[LT]标志置位，设置
SH366006
ChargingVoltage()为LTChgVoltage，根据电芯电压范围设置ChargingCurrent()为LTChg Current 1，LT Chg Current 2或LT Chg Current 3。
低温充电的电流阈值设置要与预充模式类似，设置成比较低的值。当温度低于JT1或高于(JT2+Temp Hys)时，SH366006退出该模式，
[LT]标志位清除。
标准温度充电（低）
当 SH366006 检测到温度处于 STL(JT2≤T＜JT5)温度范围时，进入标准温度充电（低），ChargingStatus()的[STL]标志置位，设置
ChargingVoltage()为STLChgVoltage，根据电芯电压范围设置ChargingCurrent()为STLChg Current 1，STLChg Current 2或STLChg Current
3。当温度低于JT2或高于(JT5+Temp Hys)时，SH366006退出该模式，[STL]标志位清除。
推荐温度充电

当 检测到温度处于 RT(JT5≤T＜JT6)温度范围时，进入推荐温度充电，ChargingStatus()的[RT]标志置位，设置
SH366006
ChargingVoltage()为RTChgVoltage，根据电芯电压范围设置ChargingCurrent()为RTChg Current 1，RTChg Current 2或RT Chg Current 3。
当温度低于JT5或高于JT6时，SH366006退出该模式，[RT]标志位清除。
    标准温度充电（高）
当 SH366006检测到温度处于 STH(JT6≤T＜JT3)温度范围时，进入标准温度充电（高），ChargingStatus()的[STH]标志置位，设置
ChargingVoltage()为 STHChgVoltage，根据电芯电压范围设置 ChargingCurrent()为 STHChg Current 1，STHChg Current 2 或
STHChg
Current 3。当温度低于(JT6-Temp Hys)或高于JT3时，SH366006退出模式，[STH]标志位清除。
    高温充电
当 SH366006 检测到温度处于(JT3≤Temperature<JT4)温度范围时，进入高温充电， ChargingStatus()的[HT]标志置位，设置
ChargingVoltage()被设置为HT CHG电压，根据对应电芯电压设置为ChargingCurrent()为HT Chg Current 1、HT Chg Current 2、或HT Chg
Current 3。在放电或静置状态下，置位ChargingStatus()中的[CHGIN]旗标，将ChargingVoltage()和ChargingCurrent()设置为0。当温度低
于(JT3 - Temp Hys)或高于JT4， SH366006退出该模式，[HT]标志为清除。

7

方案用户指南
| Preliminary |     |                                       SH366006 SBS |     |     |     |     |     |
| ----------- | --- | -------------------------------------------------- | --- | --- | --- | --- | --- |
|             |     |                                                    |     |     |     |     |     |

图5 DSG/Relax模式下基于电芯电压的充电电流切换条件( I - LT/RT/ST/HT Chg Current1, I - LT/RT/ST/HT Chg Current2, I -
|     |     |     |     | XT1 |     | XT2 | XT3 |
| --- | --- | --- | --- | --- | --- | --- | --- |
LT/RT/ST/HT Chg Current3, I - Pre-chg Current, V -Pre-chg Start Voltage, V / V / V -Cell Voltage Threshold1/2/3, V -
|     | pre |     | PreStart |     | TH1 | TH2 TH3 | HYS |
| --- | --- | --- | -------- | --- | --- | ------- | --- |
Cell Voltage Thresh Hys.)

图6充电模式下基于电芯电压的充电电流切换条件(I - LT/RT/ST/HT Chg Current1, I - LT/RT/ST/HT Chg Current2, I -
|     |                             |                                     |     | XT1                  |                             | XT2 | XT3 |
| --- | --------------------------- | ----------------------------------- | --- | -------------------- | --------------------------- | --- | --- |
|     | LT/RT/ST/HT Chg Current3, I |                                     |     | - Pre-chg Current, V | -Pre-chg Start Voltage,     |     |     |
|     |                             |                                     |     | pre                  | PreStart                    |     |     |
|     | V / V                       | / V -Cell Voltage Threshold1/2/3, V |     |                      | - Cell Voltage Thresh Hys)  |     |     |
|     | TH1                         | TH2 TH3                             |     |                      | HYS                         |     |     |
8

方案用户指南
Preliminary SH366006 SBS
5.5.2 预充电模式
所有电芯在非充电状态电压低于Cell Voltage Threshold 1- Cell Voltage Thresh Hys或任一串电芯电压低于Precharge Start Voltage，
SH366006进入预充模式。
SH366006处于预充电状态时，通过检测 Operation CfgA中[PRECHG]位 0/1，决定使能/禁用预充 MOSFET。预充 MOSFET关闭
时，预充电流从充电MOS通过。
预充时ChargingStatus()的[PV]置位并且ChargingCurrent()()设为Pre-chg Current。在所有电芯电压高于等于Cell Voltage Threshold 1
后退出预充状态并且清除[PV]旗标。
Start
Y
In Precharge Mode ([PV]=1)?
N
N
Any cell voltage <
Pre-chg Start Voltage?
Y all cell voltage > N
Cell Voltage Threshold1?
N Not in charging and Y
all cell voltage< Cell Voltage
Threshold1 - Cell Voltage Hys?
Y
Exit Precharge Mode
ChargingStatus[PV]=0
Enter Precharge Mode
ChargingCurrent=JEITA Current
ChragingStatus[PV]=1
ChargingCurrent=Pre-chg Curren
Return
图7预充电模式的进入和退出流程
9

方案用户指南
Preliminary SH366006 SBS
5.5.3 充电抑制
SH366006在放电或静置状态([DSG]=1)时，如果Operation Cfg B中[HT_CHGIN_DIS]=0且温度低于JT1或高于JT3的限制，或者
Operation Cfg B中[HT_CHGIN_DIS]=1且温度低于JT1或高于JT4的限制，SH366006进入充电抑制模式，ChargingStatus() 的[CHGIN]
标志置位，设置ChargingCurrent()和ChargingVoltage()为0。SH366006处于充电抑制模式时，通过检测Operation CfgB中[CHGIN]位是
否为1，决定是否关闭充电和预充电MOSFET。
当Operation Cfg B中[HT_CHGIN_DIS]=0且JT2 + Temp Hys ≤ Temperature() ≤ JT3 – Temp或Operation Cfg B中[HT_CHGIN_DIS]=1
且JT2 + Temp Hys ≤ Temperature() ≤ JT4– Temp，SH366006恢复至正常充电状态，[CHGIN]标志清除。
图8 进入充电抑制模式
10

方案用户指南
Preliminary SH366006 SBS
5.5.4 充电暂缓
SH366006 充电过程中，检测到温度低于 JT1 或高于 JT4 时，进入充电暂缓模式，置位 ChargingStatus()的[CHGSU]，并且
ChargingCurrent()设成 0。SH366006 处于充电暂缓模式时，通过检测 Operation CfgB 中[CHGSU]位是否为 1，决定是否关闭充电
MOSFET。
当温度大于等于(JT1+Temp Hys)且小于等于(JT4-TempHys)时恢复至正常充电状态。充电MOS恢复至之前状态。SH366006检测到
保护或退出充电状态，它也会退出充电暂缓状态并清除[CHGSU]标志。
图9 进入充电暂缓模式
5.5.5 充电终止
在充电模式下，SH366006检测到以下条件后执行充电终止：
1) AverageCurrent() < Taper Current 持续 40 秒, 且
2) 同一个40秒内The accumulated coulomb ≥ 0.25mAh*2, 且
3) 同一个40秒内:Max cell voltage1...4 + Taper Voltage ≥ (ChargingVoltage() / 电芯串数)
进入终止充电状态后，会置位[TCA]、[FC]，设置ChargingCurrent()为0，ChargingStatus()中的[MCHG]置位。
另外，SH366006在充电终止状态根据标志位的配置有以下的动作：
 若 Operation Cfg B[CHGFET] = 1, 充电MOS关闭 , ChargingVoltage() 和 ChargingCurrent()为0。.
 若 Operation Cfg B[CHGFET] = 0, 充电MOS保持开启, ChargingCurrent() = M Chg Current.
11

方案用户指南
Preliminary SH366006 SBS
 若 Operation Cfg B[CSYNC] = 1, RemainingCapacity() = FullChargeCapacity().
 若 Operation Cfg C[RSOCL] = 1, RelativeStateOfCharge() 和 RemainingCapacity() 将锁在99% 直到充电终止发生。
进入充电终止之后才会显示100% 。
 若 Operation Cfg C[RSOCL] = 0, RelativeStateOfCharge() 和 RemainingCapacity() 将不会锁定在 99% 。百分数超过
99%后会显示100%
充电终止发生后，RelativeStateOfCharge()小于等于TCA Clear%，[TCA]标志被清除并且允许充电MOS打开。
5.5.6 五阶段模式
若Operation Cfg A寄存器中的 [FSMUT]、[FSMCC]或[FSMSOH] 置位，SH366006会根据电池总使用时间，CycleCount或SOH来
进一步优化ChargingVoltage() 和 ChargingCurrent()。这里根据电池的老化程度降低ChargingVoltage()和ChargingCurrent()，以此方式增
加电池的老化。该优化功能根据电池的使用时间定义了正常模式, 老化模式1, 老化模式2, 老化模式3 和老化模式4。
正常模式:
正常模式是系统的初始模式，ChargingVoltage() 和ChargingCurrent()遵循电芯的JEITA标准充电电压和电流，这个模式也表明没有
容量损耗。
老化模式1:
当 SH366006检测到电池总的使用时间大于 LS1 Set Usage Time(如果[FSMUT] 使能)或CycleCount() > LS1 Set CycleCount（[FSMCC]
使能），或SOH < LS1 Set SOH ([FSMSOH]使能), SH366006应用老化模式1 并且ChargingVoltage()将减少CV Degrade Threshold1。同时
若Operation Cfg A 的[DCC]标志位使能，ChargingCurrent() 也降低CC Degrade Threshold1 。
老化模式2:
当 SH366006检测到电池总的使用时间大于 LS2 Set Usage Time(如果[FSMUT] 使能)或CycleCount() > LS2 Set CycleCount（[FSMCC]
使能），或SOH < LS2 Set SOH ([FSMSOH]使能), SH366006应用老化模式2 并且ChargingVoltage()将减少CV Degrade Threshold2.同时若
Operation Cfg A 的[DCC]标志位使能，ChargingCurrent() 也降低CC Degrade Threshold2 。
老化模式3:
当 SH366006检测到电池总的使用时间大于 LS3 Set Usage Time(如果[FSMUT] 使能)或CycleCount() > LS3 Set CycleCount（[FSMCC]
使能），或SOH < LS3 Set SOH ([FSMSOH]使能), SH366006应用老化模式3 并且ChargingVoltage()将减少CV Degrade Threshold3.同时若
Operation Cfg A 的[DCC]标志位使能，ChargingCurrent() 也降低CC Degrade Threshold3 。
老化模式4:
当 SH366006检测到电池总的使用时间大于 LS4 Set Usage Time(如果[FSMUT] 使能)或CycleCount() > LS4 Set CycleCount（[FSMCC]
使能），或SOH < LS4 Set SOH ([FSMSOH]使能), SH366006应用老化模式4 并且ChargingVoltage()将减少CV Degrade Threshold4.同时若
Operation Cfg A 的[DCC]标志位使能，ChargingCurrent() 也降低CC Degrade Threshold4 。
注意:
a.同一个时间之内只能有一个使能。 [FSMSOH] 和 [FSMUT] 不能同时启用
b. 同一个时间之内只能有一个使能。 [FSMSOH] 和 [FSMCC] 不能同时启用
c. 当[FSMUT], [FSMCC] 和[TORC]全部置位，使用时间条件和CycleCount条件能在同一时间使用。两个条件为“或”的关系，有一
12

方案用户指南
|     | Preliminary |                                       SH366006 SBS |     |     |     |     |
| --- | ----------- | -------------------------------------------------- | --- | --- | --- | --- |
|     |             |                                                    |     |     |     |     |
个满足就执行该阶段的衰减。
  如下表格显示ChargingVoltage()和ChargingCurrent()如何在不同温度不同充放电或静置状态下衰减的：
| 放电&休息模式             |            | 正常模式  | 老化模式1  | 老化模式2  | 老化模式3  | 老化模式4  |
| ------------------- | ---------- | ----- | ------ | ------ | ------ | ------ |
| Charging Voltage()  |            | 0     | 0      | 0      | 0      | 0      |
| UT                  | [DCC] = 0  | 0     | 0      | 0      | 0      | 0      |
Charging Current()
|     | [DCC] = 1  | 0   | 0   | 0   | 0   | 0   |
| --- | ---------- | --- | --- | --- | --- | --- |
(LTChargeVoltage-CV  (LTChargeVoltage-CV  (LTChargeVoltage-CV  (LTChargeVoltage-CV
LTChargeVoltage * 电芯 Degrade Threshold1) * 电芯Degrade Threshold2) * 电芯Degrade Threshold3) * 电芯Degrade Threshold4) * 电芯
Charging Voltage()  0
|     |     | 串数  | 串数  | 串数  | 串数  | 串数  |
| --- | --- | --- | --- | --- | --- | --- |
LT
[DCC] = 0  LTChargeCurrent  LTChargeCurrent  LTChargeCurrent  LTChargeCurrent  LTChargeCurrent
Charging Current()
LTChargeCurrent*(1- CC  LTChargeCurrent*(1- CC  LTChargeCurrent*(1- CC  LTChargeCurrent*(1- CC
[DCC] = 1  LTChargeCurrent  Degrade Threshold1)  Degrade Threshold2)  Degrade Threshold3)  Degrade Threshold4)
STLChargeVoltage * 电 (STLChargeVoltage-CV  (STLChargeVoltage-CV  (STLChargeVoltage-CV  (STLChargeVoltage-CV
Charging Voltage()  Degrade Threshold1) * 电芯Degrade Threshold2) * 电芯Degrade Threshold3) * 电芯Degrade Threshold4) * 电芯
芯串数
|     |     |     | 串数  | 串数  | 串数  | 串数  |
| --- | --- | --- | --- | --- | --- | --- |
STL
[DCC] = 0  STLChargeCurrent  STLChargeCurrent  STLChargeCurrent  STLChargeCurrent  STLChargeCurrent
Charging Current()    STLChargeCurrent*(1- CC  STLChargeCurrent*(1- CC  STLChargeCurrent*(1- CC  STLChargeCurrent*(1- CC
|     | [DCC] = 1  | STLChargeCurrent  |     |     |     |     |
| --- | ---------- | ----------------- | --- | --- | --- | --- |
Degrade Threshold1)  Degrade Threshold2)  Degrade Threshold3)  Degrade Threshold4)
(RTChargeVoltage-CV  (RTChargeVoltage-CV  (RTChargeVoltage-CV  (RTChargeVoltage-CV
RTChargeVoltage * 电芯
Charging Voltage()  Degrade Threshold1) * 电芯Degrade Threshold2) * 电芯Degrade Threshold3) * 电芯Degrade Threshold4) * 电芯
串数
|     |     |     | 串数  | 串数  | 串数  | 串数  |
| --- | --- | --- | --- | --- | --- | --- |
RT
[DCC] = 0  RTChargeCurrent  RTChargeCurrent  RTChargeCurrent  RTChargeCurrent  RTChargeCurrent
Charging Current()
RTChargeCurrent*(1- CC  RTChargeCurrent*(1- CC  RTChargeCurrent*(1- CC  RTChargeCurrent*(1- CC
|     | [DCC] = 1  | RTChargeCurrent  |     |     |     |     |
| --- | ---------- | ---------------- | --- | --- | --- | --- |
Degrade Threshold1)  Degrade Threshold2)  Degrade Threshold3)  Degrade Threshold4)
(STHChargeVoltage-CV  (STHChargeVoltage-CV  (STHChargeVoltage-CV  (STHChargeVoltage-CV
STHChargeVoltage * 电
Charging Voltage()  Degrade Threshold1) * 电芯Degrade Threshold2) * 电芯Degrade Threshold3) * 电芯Degrade Threshold4) * 电芯
芯串数
|     |     |     | 串数  | 串数)  | 串数  | 串数  |
| --- | --- | --- | --- | ---- | --- | --- |
STH
[DCC] = 0  STHChargeCurrent  STHChargeCurrent  STHChargeCurrent  STHChargeCurrent  STHChargeCurrent
Charging Current()
STHChargeCurrent*(1- CC  STHChargeCurrent*(1- CC  STHChargeCurrent*(1- CC  STHChargeCurrent *(1- CC
|     | [DCC] = 1  | STHChargeCurrent  |     |     |     |     |
| --- | ---------- | ----------------- | --- | --- | --- | --- |
Degrade Threshold1)  Degrade Threshold2)  Degrade Threshold3)  Degrade Threshold4)
Charging Voltage()  HTChargeVoltage * 电 (HTChargeVoltage-CV  (HTChargeVoltage-CV  (HTChargeVoltage-CV  (HTChargeVoltage-CV
Degrade Threshold1) * 电芯Degrade Threshold2) * 电芯Degrade Threshold3) * 电芯Degrade Threshold4) * 电芯
芯串数
| (HT_CHGIN_DIS=1)  |     |     | 串数  | 串数  | 串数  | 串数  |
| ----------------- | --- | --- | --- | --- | --- | --- |
Charging Current()  [DCC] = 0  HTChargeCurrent  HTChargeCurrent  HTChargeCurrent  HTChargeCurrent  HTChargeCurrent
(HT_CHGIN_DIS=1)  [DCC] = 1  HTChargeCurrent  HTChargeCurrent*(1- CC  HTChargeCurrent*(1- CC  HTChargeCurrent*(1- CC  HTChargeCurrent*(1- CC
HT  Degrade Threshold1)  Degrade Threshold2)  Degrade Threshold3)  Degrade Threshold4)
Charging Voltage()
|     |     | 0   | 0   | 0   | 0   | 0   |
| --- | --- | --- | --- | --- | --- | --- |
(HT_CHGIN_DIS=0)
| Charging Current()  | [DCC] = 0  | 0   | 0   | 0   | 0   | 0   |
| ------------------- | ---------- | --- | --- | --- | --- | --- |
| (HT_CHGIN_DIS=0)    | [DCC] = 1  | 0   | 0   | 0   | 0   | 0   |
| Charging Voltage()  |            | 0   | 0   | 0   | 0   | 0   |
| OT                  | [DCC] = 0  | 0   | 0   | 0   | 0   | 0   |
Charging Current()
|     | [DCC] = 1  | 0   | 0   | 0   | 0   | 0   |
| --- | ---------- | --- | --- | --- | --- | --- |
表5 ChargingVoltage() 和 ChargingCurrent() (放电 & 休息模式)
13

方案用户指南
|                     |       | Preliminary |                                       SH366006 SBS |        |        |        |        |
| ------------------- | ----- | ----------- | -------------------------------------------------- | ------ | ------ | ------ | ------ |
|                     |       |             |                                                    |        |        |        |        |
|                     | 充电模式  |             | 正常模式                                               | 老化模式1  | 老化模式2  | 老化模式3  | 老化模式4  |
| Charging Voltage()  |       |             | 0                                                  | 0      | 0      | 0      | 0      |
| UT                  |       | [DCC] = 0   | 0                                                  | 0      | 0      | 0      | 0      |
Charging Current()
|     |     | [DCC] = 1  | 0   | 0   | 0   | 0   | 0   |
| --- | --- | ---------- | --- | --- | --- | --- | --- |
(LTChargeVoltage-CV  (LTChargeVoltage-CV  (LTChargeVoltage-CV  (LTChargeVoltage-CV
LTChargeVoltage * 电芯
Charging Voltage()  Degrade Threshold1) * 电芯Degrade Threshold2) * 电芯Degrade Threshold3) * 电芯Degrade Threshold4) * 电芯 0
串数
|     |     |     |     | 串数  | 串数  | 串数  | 串数  |
| --- | --- | --- | --- | --- | --- | --- | --- |
LT
[DCC] = 0  LTChargeCurrent  LTChargeCurrent  LTChargeCurrent  LTChargeCurrent  LTChargeCurrent
Charging Current()
LTChargeCurrent*(1- CC  LTChargeCurrent*(1- CC  LTChargeCurrent*(1- CC  LTChargeCurrent*(1- CC
|     |     | [DCC] = 1  | LTChargeCurrent  |     |     |     |     |
| --- | --- | ---------- | ---------------- | --- | --- | --- | --- |
Degrade Threshold1)  Degrade Threshold2)  Degrade Threshold3)  Degrade Threshold4)
(STLChargeVoltage-CV  (STLChargeVoltage-CV  (STLChargeVoltage-CV  (STLChargeVoltage-CV
STLChargeVoltage * 电 Degrade Threshold1) * 电芯Degrade Threshold2) * 电芯Degrade Threshold3) * 电芯Degrade Threshold4) * 电芯
Charging Voltage()
|     |     |     | 芯串数  | 串数  | 串数  | 串数  | 串数  |
| --- | --- | --- | ---- | --- | --- | --- | --- |
STL
[DCC] = 0  STLChargeCurrent  STLChargeCurrent  STLChargeCurrent  STLChargeCurrent  STLChargeCurrent
Charging Current()
STLChargeCurrent*(1- CC  STLChargeCurrent*(1- CC  STLChargeCurrent*(1- CC  STLChargeCurrent*(1- CC
[DCC] = 1  STLChargeCurrent  Degrade Threshold1)  Degrade Threshold2)  Degrade Threshold3)  Degrade Threshold4)
RTChargeVoltage * 电芯 (RTChargeVoltage-CV  (RTChargeVoltage-CV  (RTChargeVoltage-CV  (RTChargeVoltage-CV
Charging Voltage()  Degrade Threshold1) * 电芯Degrade Threshold2) * 电芯Degrade Threshold3) * 电芯Degrade Threshold4) * 电芯
串数
|     |     |     |     | 串数  | 串数  | 串数  | 串数  |
| --- | --- | --- | --- | --- | --- | --- | --- |
RT
[DCC] = 0  RTChargeCurrent  RTChargeCurrent  RTChargeCurrent  RTChargeCurrent  RTChargeCurrent
Charging Current()   RTChargeCurrent*(1- CC  RTChargeCurrent*(1- CC  RTChargeCurrent*(1- CC  RTChargeCurrent*(1- CC
|     |     | [DCC] = 1  | RTChargeCurrent  |     |     |     |     |
| --- | --- | ---------- | ---------------- | --- | --- | --- | --- |
Degrade Threshold1)  Degrade Threshold2)  Degrade Threshold3)  Degrade Threshold4)
(STHChargeVoltage-CV  (STHChargeVoltage-CV  (STHChargeVoltage-CV  (STHChargeVoltage-CV
STHChargeVoltage * 电
Charging Voltage()  Degrade Threshold1) * 电芯Degrade Threshold2) * 电芯Degrade Threshold3) * 电芯Degrade Threshold4) * 电芯
芯串数
|     |     |     |     | 串数  | 串数)  | 串数  | 串数  |
| --- | --- | --- | --- | --- | ---- | --- | --- |
STH
[DCC] = 0  STHChargeCurrent  STHChargeCurrent  STHChargeCurrent  STHChargeCurrent  STHChargeCurrent
Charging Current()
STHChargeCurrent*(1- CC  STHChargeCurrent*(1- CC  STHChargeCurrent*(1- CC  STHChargeCurrent*(1- CC
|     |     | [DCC] = 1  | STHChargeCurrent  |     |     |     |     |
| --- | --- | ---------- | ----------------- | --- | --- | --- | --- |
Degrade Threshold1)  Degrade Threshold2)  Degrade Threshold3)  Degrade Threshold4)
(HTChargeVoltage-CV  (HTChargeVoltage-CV  (HTChargeVoltage-CV  (HTChargeVoltage-CV
HTChargeVoltage * 电
Charging Voltage()  Degrade Threshold1) * 电芯Degrade Threshold2) * 电芯Degrade Threshold3) * 电芯Degrade Threshold4) * 电芯
|     |     |     | 芯串数  | 串数  | 串数  | 串数  | 串数  |
| --- | --- | --- | ---- | --- | --- | --- | --- |
HT
[DCC] = 0  HTChargeCurrent  HTChargeCurrent  HTChargeCurrent  HTChargeCurrent  HTChargeCurrent
Charging Current()
HTChargeCurrent*(1- CC  HTChargeCurrent*(1- CC  HTChargeCurrent*(1- CC  HTChargeCurrent*(1- CC
|     |     | [DCC] = 1  | HTChargeCurrent  |     |     |     |     |
| --- | --- | ---------- | ---------------- | --- | --- | --- | --- |
Degrade Threshold1)  Degrade Threshold2)  Degrade Threshold3)  Degrade Threshold4)
| Charging Voltage()  |     |            | 0   | 0   | 0   | 0   | 0   |
| ------------------- | --- | ---------- | --- | --- | --- | --- | --- |
| OT                  |     | [DCC] = 0  | 0   | 0   | 0   | 0   | 0   |
Charging Current()
|     |     | [DCC] = 1  | 0   | 0   | 0   | 0   | 0   |
| --- | --- | ---------- | --- | --- | --- | --- | --- |
表5 ChargingVoltage() 和 ChargingCurrent() (接上表, 充电模式)

14

方案用户指南
Preliminary SH366006 SBS
5.5.7 情景模式功能
电池在高压下长时间储存时，容易产生鼓包。 为了防止这种情况的发生，SH366006定义了情景模型功能，通过降低ChangingVoltage()
来降低电池的满充电压。 根据不同的最大电芯电压和温度定义了不同的情景模型，分别为情景模型1、情景模型2和情景模型3。 可以
通过在Operation Cfg C中置位[SM]来开启该功能。
情景模式 1:
当SH366006检测到max cell voltage > SM1 Voltage Threshold, SH366006会进入情景模式 1，同时SM1内部计时器开始计数（必须
先置位ManufacturingStatus[LF_EN]）。当计数器达到SM1 Time Threshold，SM1内部计时器会清0并且重新开始计数，SM1 Continuous
Time 的值会更新，新的值为：原SM1 Continuous Time+ SM1 Time Threshold.
当电压条件不再满足，SH366006将会退出情景模式 1，同时SM1 内部计时器也将清0.
情景模式1中，ChargingVoltage()将按照以下公式进行计算处理：
SM1.ChargingVoltage() = ChargingVoltage() – (SM1 Continuous Time / SM1 Time Threshold)*SM1 CV Degrade Threshold *电芯串数
情景模式 2:
当SH366006检测到Temperature() > SM Temperature1 和max cell voltage > SM2 Voltage Threshold, SH366006会进入情景模式 2，同
时SM2内部计时器开始计数（必须先置位ManufacturingStatus[LF_EN]）。当计数器达到 SM2 Time Threshold，SM2内部计时器会清0
并且重新开始计数，SM2 Continuous Time 的值会更新，新的值为：原SM2Continuous Time+ SM2 Time Threshold.
当电压条件不再满足，SH366006将会退出情景模式 2，同时SM2 内部计时器也将清0.
情景模式2中，ChargingVoltage()将按照以下公式进行计算处理：
SM2.ChargingVoltage = ChargingVoltage() – (SM2 Continuous Time / SM2 Time Threshold)*SM2 CV Degrade Threshold *电芯串数.
情景模式 3:
当SH366006检测到 Temperature() > SM Temperature2 和 max cell voltage > SM3 Voltage Threshold, SH366006会进入情景模式 3，同
时SM3内部计时器开始计数（必须先置位ManufacturingStatus[LF_EN]）。当计数器达到 SM3 Time Threshold，SM3内部计时器会清0
并且重新开始计数，SM3Continuous Time 的值会更新，新的值为：原SM3Continuous Time+ SM3Time Threshold.
当电压条件不再满足，SH366006将会退出情景模式 3，同时SM3 内部计时器也将清0.
情景模式3中，ChargingVoltage()将按照以下公式进行计算处理：
SM3.ChargingVoltage = ChargingVoltage() – (SM3 Continuous Time / SM3 Time Threshold)*SM3 CV Degrade Threshold *电芯串数.
最终SBS显示的.ChargingVoltage() = Min(SM1.ChargingVoltage, SM2.ChargingVoltage, SM3ChargingVoltage).
5.5.8 充电损耗补偿
SH366006能修改ChargingVoltage()和ChargingCurrent()来补偿因MOS、FUSE、采样电阻造成的损耗，该补偿通过直接量测电芯电
压来相应调整ChargingCurrent()和ChargingVoltage()。
在恒流充电模式，SH366006可以增加ChargingVoltage()的值达到补偿压降损耗。该功能通过设置Operation CfgA的[CCC]= 1和配
置CCCCurrent Threshold来启用。
若Current()>CCC Current Threshold 且 Voltage()< Charging alogrithm voltage， SH366006 启用充电损耗补偿功能。此时，ChargingStatus()
的[CCC]标志置位并且 ChargingVoltage()设置为 Charging algorithm voltage + (PackVoltage() – Voltage())。同时如果 PackVoltage() –
Voltage() >CCC Voltage ,ChargingVoltage()的值限定在Charging algorithm voltage + CCC Voltage Threshold。
15

方案用户指南
Preliminary SH366006 SBS
5.5.9 等效FCC功能
在用户第一次使用笔记本电脑时为了增强用户体验，SH366006能通过SBS中的FullChargeCapacity()报告等效FCC值以确保第三方
软件如鲁大师计算SOH (SOH = SBS.FullChargeCapacity() / DesignCapacity()) 高于或等于100%。该功能的工作原理如下：
1. 当 CycleCount() < FCC EQU Update CC (default=10),
SBS.FullChargeCapacity() = max(State-of-Health FCC, DesignCapacity);
2. 当 CycleCount() ≥ FCC EQU Update CC + FCC EQU Delta CC,
SBS.FullChargeCapacity() = SBS. RealFullChargeCapacity();
3. 当 FCC EQU Update CC ≤ CycleCount() < FCC EQU Update CC+ FCC EQU Delta CC, 计算公式如下：
a = FCC EQU Delta CC (default=5);
b = CycleCount() - FCC EQU Update CC (default=10);
SBS.FullChargeCapacity() = (State-of-Health FCC * (a - b) + SBS. RealFullChargeCapacity * b) / a;
FCC EQU Update CC 和 FCC EQU Delta CC 是算法参数，只能由中颖来配置参数。将 FCC EQU Update CC和 FCC EQU Delta CC 配
置为0可以禁用该功能。
5.5.10 RSOC锁定功能
电池满充后，在插着充电器时 RSOC 低于 100%，会引起客户的投诉。满充后，在 RSOC Keeping Time 时间内 BMU 要保持
RSOC=100%，一直到有效放电电流被检测到。
功能的详细介绍如下：
启用：当电池满充后，系统会启用RSOC锁定功能，RSOC在RSOC Keeping Time 内锁定在100%。锁定时间超过RSOC Keeping Time
后，在1000s内平滑下降至真实的RSOC。
退出：放电时Current > RSOC Keeping Exit Current2(默认20mA)持续RSOC Keeping Exit Time (默认 30s)或放电时Current >
RSOC Keeping Exit Current (默认 100mA)或锁定时间超过RSOC Keeping Time
可以通过将RSOC Keeping Time配置为0来禁用该功能。
5.5.11 CHG SMOOTH 100 Function
为了解决充电过程中 RelativeStateOfCharge 跳变 100%的问题，使用该功能让 RelativeStateOfCharge 平滑到达 100%。通过设置
Operation Cfg B[CS100] =1，启用该功能。
功能描述:
1. 充电终止功能是在持续两个40s的时间内满足所有电压、电流和容量条件的情况下触发的
2. 如果Operation Cfg B[CS100]=1, CHG SMOOTH 100 function在充电终止过程的第一个40秒结束时激活。
3.RemainingCapacity值在40s的时间内平滑至FullChargeCapacity，而RelativeStateOfCharge值平滑至100%
5.5.12 电芯平衡
SH366006提供电芯平衡功能，在没有一级二级保护触发的前提下，当充电时检测到各节电芯之间存在容量差后，开启电芯平衡。
电芯平衡算法描述如下：
 找到容量最低的电芯，计算它与其他电芯之间的容量差，dQ
 利用▲dQ计算均衡时间，打开均衡电路，均衡掉容量差。
16

方案用户指南
Preliminary SH366006 SBS
 旁路时间基于MinCellDeviation计算得到, 即 time=dQ x MinCellDeviation.
MinCellDeviation定义为计算每节电芯平衡时间的转换因数，单位为mAh。当MinCellDeviation=0时，则禁用平衡功能并且所有的
旁路FETs保持关闭。
均衡时间需对每串电芯进行计算: Min Cell Deviation = R / (duty_cycle * Rating_Voltage) * 3.6 s/mAh
上述的:
R = SH366006内部旁路 FET 电阻200Ω (典型值) + 2 串输入滤波电阻 Rc. 例如：输入滤波阻抗 Rc的值为 100Ω, R = 200 + 2 x Rc = 400.
Rating_Voltage = 3.7V
duty_cycle = 0.6type.
用默认值来计算 Min Cell Deviation默认值的公式如下：
Min Cell Deviation = (200 + (2 x Rc)) / (0.6 * 3.7V) * 3.6 s/mAh = 648 s/mAh, 四舍五入后的有效值为 700s/mAh
5.5.13 充电异常
SH366006可通过BatteryStatus()报告充电异常
放电和充电警报
下表是SH366006使能或者清除BatteryStatus()中[TCA], [FC], [TDA, [FD]和 [OTA]的条件汇总
旗标 置位条件 清除条件
SafetyStatus()[SCC],[COV],[OCC1],[OCC2],[OTC], [OCPC], [OTF] 或[UTC] 或
Any PFStatus() = 1或 所有条件都不满足且
TCA
OperationStatus()[PRES] = 0 或 RSOC ≤ TCA Clear %
发生充电终止
FC 发生充电终止 RSOC ≤ TCA Clear %
SafetyStatus()[AOCD],[SCD],[CUV],[OCD1], [OCD2], [OTD], [OTF],或 [UTD] = 1 或
所有条件都不满足且
Any PFStatus() = 1 或
RSOC ≥ TDA Clear %且
TDA OperationStatus()[PRES] = 0 或
Min Cell Voltage 1…4 ≥ TDA Clear
RSOC ≤ TDA Set % 或
Volt
Min Cell Voltage 1…4 ≤ TDA Set Volt Threshold
SafetyStatus()[CUV] = 1 或
所有条件都不满足且
FD PFStatus()[SUV] = 1 或
RSOC ≥ FD Clear %
RSOC ≤ FD Set %
SafetyStatus()[OTC],[OTD],or [OTF] =1 或
OTA 所有条件都不满足
PFStatus()[SOTC], or [SOTF] = 1
表6 放电警报和充电警报
17

方案用户指南
Preliminary SH366006 SBS
5.6 一级保护
SH366006支持广泛的电池和系统保护，这些保护很容易在集成的DF中配置。保护被触发时，充电和放电FET会被关闭以防止电
池损坏。一级保护包括电压保护、电流保护和温度保护。所有的保护都可以在“Protection Cfg A &B”中配置启用或禁用。发生一级保护
和二级保护时，依据安全保护的类型置位BatteryStatus() 的 [TCA]、[TDA]、[FD]、 [OTA]。
5.6.1 电压保护
过压保护 (COV)
SH366006 能侦测电芯过压保护电池收到潜在的损害。如果过压持续超过 COV Time，SH366006 进入过压保护状态并且关闭充电
MOS。
遵循JEITA规范，过压的阈值在不同的温度范围也不同。
状态 条件 动作
正常
ChargingStatus()[UT] 或 Max cell voltage 1…4 < LT COV Threshold
[LT] = 1
正常
Max cell voltage 1…4 < STL COV Threshold
ChargingStatus()[STL] = 1
正常
Max cell voltage 1…4 < RT COV Threshold BatteryStatus()[TCA] = 0
ChargingStatus()[RT] = 1
正常
Max cell voltage 1…4 < STH COV Threshold
ChargingStatus()[STH] = 1
正常
ChargingStatus()[HT] 或 Max cell voltage 1…4 < HT COV Threshold
[OT] = 1
触发
Max cell voltage 1…4 ≥ LT COV Threshold 持续 COV
ChargingStatus()[UT] 或[LT] Time
= 1
触发 Max cell voltage 1…4 ≥ STL COV Threshold 持续 COV
Time
ChargingStatus()[STL] = 1
SafetyStatus()[COV] = 1
触发 Max cell voltage 1…4 ≥ RT COV Threshold 持续 COV
BatteryStatus()[TCA] = 1
Time
ChargingStatus()[RT] = 1
OperationStatus()[XCHG] = 1
触发
Max cell voltage 1…4 ≥ STH COV Threshold 持续 COV
ChargingStatus()[STH] = 1 Time
触发
Max cell voltage 1…4 ≥ HT COV Threshold 持续 COV
ChargingStatus()[HT] 或 Time
[OT] = 1
18

方案用户指南
|                             | Preliminary |                                       SH366006 SBS |         |                    |     |     |     |
| --------------------------- | ----------- | -------------------------------------------------- | ------- | ------------------ | --- | --- | --- |
|                             |             |                                                    |         |                    |     |     |     |
|                             | 恢复          | SafetyStatus()[COV] = 1 且                          |         |                    |     |     |     |
| ChargingStatus()[UT] 或[LT]  |             | (Max  cell  voltage                                | 1…4  ≤  | LT  COV  Recovery  | 或   |     |     |
|                             | = 1         | ChargingStatus()[UT] 和 [LT] = 0)                   |         |                    |     |     |     |
|                             | 恢复          | SafetyStatus()[COV] = 1 且                          |         |                    |     |     |     |
| ChargingStatus()[STL] = 1   |             | (Max  cell  voltage                                | 1…4  ≤  | STL  COV  Recovery | 或   |     |     |
ChargingStatus() [STL] = 0)
|                            | 恢复  | SafetyStatus()[COV] = 1 且   |              |                   | SafetyStatus()[COV] = 0      |     |     |
| -------------------------- | --- | --------------------------- | ------------ | ----------------- | ---------------------------- | --- | --- |
| ChargingStatus()[RT] = 1   |     |                             |              |                   | 或 BatteryStatus()[TCA] = 0   |     |     |
|                            |     | Max  cell  voltage          | 1…4  ≤       | RT  COV  Recovery |                              |     |     |
|                            |     | ChargingStatus() [RT] = 0)  |              |                   | OperationStatus()[XCHG] = 0  |     |     |
|                            | 恢复  | SafetyStatus()[COV] = 1 且   |              |                   |                              |     |     |
| ChargingStatus()[STH] = 1  |     | Max  cell  voltage          | 1…4  ≤  STH  | COV  Recovery     | 或                            |     |     |
ChargingStatus() [STH] = 0)
|                        | 恢复  | SafetyStatus()[COV] = 1 且         |         |                   |     |     |     |
| ---------------------- | --- | --------------------------------- | ------- | ----------------- | --- | --- | --- |
| ChargingStatus()[HT] 或 |     | Max  cell  voltage                | 1…4  ≤  | HT  COV  Recovery | 或   |     |     |
| [OT] = 1               |     | ChargingStatus()[HT] 和 [OT] = 0)  |         |                   |     |     |     |
过压保护中，充电FET在放电期间应保持开启(Current() ≤ - Dsg Current Threshold)，以避免自身过热。

欠压保护 (CUV)
SH366006可检测电池欠压，防止电池进一步放电，保护电池不受潜在损害。
|     | 状态  |     | 条件  |     |     | 动作  |     |
| --- | --- | --- | --- | --- | --- | --- | --- |
正常  Min cell voltage 1…4 > CUV Threshold  BatteryStatus()[TDA] = 0
SafetyStatus()[CUV] = 1
触发  Min cell voltage 1…4 ≤ CUV Threshold 持续 CUV Time  BatteryStatus()[TDA] = 1, [FD] = 1
 [XDSG] = 1
条件 1:
SafetyStatus()[CUV] = 1 且
Min cell voltage 1…4  ≥  CUV Recovery 且
SafetyStatus()[CUV] = 0
Operation Cfg A [CUVRC] = 0
|     | 恢复  |     |     |     | BatteryStatus()[TDA] = 0, [FD] = 0  |     |     |
| --- | --- | --- | --- | --- | ----------------------------------- | --- | --- |
或 条件2:
[XDSG] = 0,
SafetyStatus()[CUV] = 1 且
Min cell voltage 1…4  ≥ CUV Recovery 且
Operation Cfg A [CUVRC] = 1 且 In CHG mode
SH366006在发生欠压保护后，如果出现有效充电电流，则开启放电MOSFET防止内部的二极管过热。

19

方案用户指南
|     | Preliminary |                                       SH366006 SBS |     |     |     |     |
| --- | ----------- | -------------------------------------------------- | --- | --- | --- | --- |
|     |             |                                                    |     |     |     |     |
5.6.2 温度保护
SH366006提供电芯和FET的过温保护，电芯低温保护以及相对应的警报和FET关闭操作。
SH366006 默认支持最多 4 个外部测温通道，来采集温度。没有使用的热敏电阻必须清除与之相应的 Operation Cfg
C[TS4],[TS3],[TS2],[TS1]标志位使其禁用。
| 每一个外部热敏电阻都可以单独的设置为电芯温度或 |     |     | FET 采集通道。 | 可以把相应的标志 | Operation  | Cfg  |
| ----------------------- | --- | --- | --------- | -------- | ---------- | ---- |
C[TS4M][TS3M][TS2M][TS1M] 设置为1，把其配置成相应的FET采集通道。清除对应旗标就是采集电芯温度。可以通过配置Operation
Cfg A [FTEMP]为1，使用户可以通过温度传感器获得温度的最大值（设置为0）或平均值（设置为1）。
通过配置Operation Cfg A[CTEMP1][CTEMP0] Bit位，可以让用户来决定SBS上的Temperature()显示哪个通道的温度（（1，0）显
示最低温度，（0，1）显示平均温度，（0，0）显示最高温度）。电芯温度保护会自动开启以便检查低温时使用最低温度，检查高温时
使用最高温度。Temperature()命令返回电芯温度的测量值。通过扩展指令DAStatus()从测温通道TS1,TS2,TS3和TS4对应的温度值，以
及电芯和MOS的温度值。
充电过温保护
充电模式下SH366006可检测所有电芯的过温保护
|     | 状态  |     | 条件  |     | 动作  |     |
| --- | --- | --- | --- | --- | --- | --- |
Max cell temperature < Over Temp Chg 或 系统处于
|     | 正常  |     |     | BatteryStatus()[TCA] = 0  |     |     |
| --- | --- | --- | --- | ------------------------- | --- | --- |
DSG/Relax模式
SafetyStatus()[OTC] = 1
Max cell temperature  ≥  Over Temp Chg 且
BatteryStatus()[TCA] = 1, [OTA] = 1
触发
|     |     | 系统处于充电模式持续 OTC Time  |     | 如果 Operation Cfg B[OTFET] = 1 |     | 则   |
| --- | --- | -------------------- | --- | ----------------------------- | --- | --- |
[XCHG] = 1
SafetyStatus()[OTC] = 0
SafetyStatus[OTC] = 1 且
|     | 恢复  |     |     | BatteryStatus()[TCA] = 0, [OTA] = 0  |     |     |
| --- | --- | --- | --- | ------------------------------------ | --- | --- |
Max cell temperature  ≤ OTC Recovery
[XCHG] = 0
SH366006在发生充电过温保护后，如果出现有效放电电流，则开启充电MOSFET，防止内部二极管过热。

放电过温保护
DSG/Relax模式下SH366006可检测所有电芯的过温保护
|     | 状态  |     | 条件  |     | 动作  |     |
| --- | --- | --- | --- | --- | --- | --- |
Max cell temperature < Over Temp Dsg 或 系统处于充电
|     | 正常  |     |     | BatteryStatus()[TDA] = 0  |     |     |
| --- | --- | --- | --- | ------------------------- | --- | --- |
模式
SafetyStatus()[OTD] = 1
Max cell temperature  ≥  Over Temp Dsg 且
BatteryStatus()[TDA] = 1, [OTA] = 1
触发
|     |     | 系统处于非充电模式并持续 OTD Time  |     |  如果 |     | 则   |
| --- | --- | ---------------------- | --- | --- | --- | --- |
Operation Cfg B[OTFET] = 1
[XDSG] = 1
20

方案用户指南
Preliminary SH366006 SBS
SafetyStatus()[OTD] = 0
SafetyStatus[OTD] = 1 且
恢复 BatteryStatus()[TDA] = 0, [OTA] = 0
Max cell temperature ≤ OTD Recovery
[XDSG] = 0
SH366006在发生放电过温保护后，如果出现有效充电电流，则开启放电MOSFET，防止内部二极管过热。
FET 过温保护
SH366006可检测FET过温保护来限制FET的温度
状态 条件 动作
BatteryStatus()[TDA] = 0
正常 FET 温度的 DAStatus2() < OTF Temp Threshold
BatteryStatus()[TCA] = 0
SafetyStatus()[OTF] = 1
BatteryStatus()[TDA] = 1, [TCA]=1,[OTA]
FET 温度的 DAStatus2() ≥ OTF Temp Threshold 且持续 = 1
触发
OTF Time
如果Operation Cfg B[OTFET] = 1
则 [XCHG] [XDSG] = 1
SafetyStatus()[OTF] = 0
SafetyStatus[OTF] = 1 且
BatteryStatus()[TDA] = 0,[TCA]=0, [OTA]
恢复
FET 温度的 DAStatus2() ≤ OTF Recovery Temp = 0
[XDSG] = 0,[XCHG]=0
充电欠温保护
充电模式下SH366006可检测所有电芯的欠温保护
状态 条件 动作
Min cell temperature > Under Temp Chg 且系统处于
正常 SafetyStatus()[UTC] = 0
DSG/Relax模式
Min cell temperature ≤ Under Temp Chg 且
触发 SafetyStatus()[UTC] = 1[XCHG] = 1
系统处于充电模式并持续 UTC Time
SafetyStatus[UTC] = 1 且 SafetyStatus()[UTC] = 0
恢复
Min cell temperature ≥ UTC Recovery [XCHG] = 0
SH366006在发生充电欠温保护后，如果出现有效放电电流，则开启充电MOSFET，防止内部二极管过热。
21

方案用户指南
Preliminary SH366006 SBS
放电欠温保护
放电模式下SH366006可检测所有电芯的欠温保护
状态 条件 动作
Min cell temperature > Under Temp Dsg 且系统处于充电
正常 SafetyStatus()[UTD] = 0
模式
Min cell temperature ≤ Under Temp Dsg 且 SafetyStatus()[UTD] = 1
触发
系统处于DSG/Relax模式并持续UTD Time [XDSG] = 1
SafetyStatus[UTD] = 1 且 SafetyStatus()[UTD] = 0
恢复
Min cell temperature ≥ UTD Recovery [XDSG] = 0
SH366006在发生放电欠温保护后，如果出现有效充电电流，则开启放电MOSFET，防止内部二极管过热。
5.6.3 电流保护
SH366006提供四种电流保护：预充电过流保护、充电过流保护、放电过流保护和硬件放电过载保护
预充电过流保护(OCPC)
SH366006在预充电模式下可以检测过流保护来停止充电
状态 条件 动作
正常 Current() < OCPC Threshold 且 ChargingStatus[PV] = 1 BatteryStatus()[TCA] = 0
SafetyStatus()[OCPC] = 1
Current() ≥ OCPC Threshold 持续 OCPC Time 且
触发 BatteryStatus[TCA] = 1
ChargingStatus[PV] = 1
[XCHG] = 1
SafetyStatus[OCPC] = 1 且
Current() ≤ OCPC Recovery 持续 OCPC Recovery Time SafetyStatus()[OCPC] = 0
恢复
且 [XCHG] = 0
ChargingStatus[PV] = 1
在预充过流保护模式下，如果出现有效放电电流，应该开启充电MOSFET,以防止内部二极管温度过热。
充电过流保护(OCC1/OCC2)
SH366006在充电模式下可以检测两种独立的过流保护，可设置不同的电流阈值和延迟时间，来适应不同的充电行为。
状态 条件 动作
正常 Current() < OCC1 Threshold SafetyStatus()[OCC1] = 0
正常 Current() < OCC2 Threshold SafetyStatus()[OCC2] = 0
22

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |     |     |
| ----------- | -------------------------------------------------- | --- | --- | --- | --- |
|             |                                                    |     |     |     |     |
SafetyStatus()[OCC1] = 1
触发  Current() ≥ OCC1 Threshold 持续 OCC1 Time   BatteryStatus[TCA] = 1
[XCHG] = 1
SafetyStatus()[OCC2] = 1
触发  Current() ≥ OCC2 Threshold 持续 OCC2 Time  BatteryStatus[TCA] =1
 [XCHG] = 1
|     | SafetyStatus[OCC1] = 1 且  |     | SafetyStatus()[OCC1] = 0  |     |     |
| --- | ------------------------- | --- | ------------------------- | --- | --- |
恢复
|     | Current() ≤ OCC Recovery 持续 OCC Recovery Time   |     |  [XCHG] = 0               |     |     |
| --- | ----------------------------------------------- | --- | ------------------------- | --- | --- |
|     | SafetyStatus[OCC2] = 1 且                        |     | SafetyStatus()[OCC2] = 0  |     |     |
恢复
|     | Current() ≤ OCC Recovery 持续 OCC Recovery Time   |     | [XCHG] = 0  |     |     |
| --- | ----------------------------------------------- | --- | ----------- | --- | --- |
在充电过流保护模式下，如果出现有效放电电流，应该开启充电MOSFET,以防止内部二极管温度过热。

放电过流保护 (OCD1/OCD2)
SH366006在放电模式下可以检测两种独立的过流保护，可设置不同的电流阈值和延迟时间，来适应不同的放电行为。
| 状态  |     | 条件  |     | 动作  |     |
| --- | --- | --- | --- | --- | --- |
正常
|     | Current() > OCD1 Threshold   |     | SafetyStatus()[OCD1] = 0  |     |     |
| --- | ---------------------------- | --- | ------------------------- | --- | --- |
| 正常  | Current() > OCD2 Threshold   |     | SafetyStatus()[OCD2] = 0  |     |     |
SafetyStatus()[OCD1] = 1
触发  Current() ≤ OCD1 Threshold 持续 OCD1 Time   BatteryStatus[TDA] = 1
 [XDSG] = 1
SafetyStatus()[OCD2] = 1
触发  Current() ≤ OCD2 Threshold 持续 OCD2 Time  BatteryStatus[TDA] =1
 [XDSG] = 1
SafetyStatus[OCD1] = 1 且
SafetyStatus()[OCD1] = 0
恢复
|     | Current() ≤ OCD Recovery 持续 OCD Recovery Time   |     |  [XDSG] = 0               |     |     |
| --- | ----------------------------------------------- | --- | ------------------------- | --- | --- |
|     | SafetyStatus[OCD2] = 1 且                        |     | SafetyStatus()[OCD2] = 0  |     |     |
恢复
|     | Current() ≤ OCD Recovery 持续 OCD Recovery Time   |     | [XDSG] = 0  |     |     |
| --- | ----------------------------------------------- | --- | ----------- | --- | --- |
在放电过流保护模式下，如果出现有效充电电流，应该开启放电MOSFET,以防止内部二极管温度过热。

放电过载保护 (AOCD)

SH366006在放电模式下具有电流和延时可调的硬件过载保护检测功能。
| 状态  |     | 条件  |     | 动作  |     |
| --- | --- | --- | --- | --- | --- |
23

方案用户指南
Preliminary SH366006 SBS
正常 Current() > -(AFE OC Dsg[4:0]/ R ) SafetyStatus()[AOCD] = 0
SENSE
Current() ≤ -(AFE OC Dsg[4:0]/ R )持续AFE OC
触发 SENSE SafetyStatus()[AOCD] = 1, [XDSG] = 1
Dsg Time [3:0]
恢复 SafetyStatus[AOCD] = 1持续AOCD Recovery Time SafetyStatus()[AOCD] = 0,[XDSG] = 0
5.6.4 短路保护
SH366006的充电短路保护和放电短路保护是由 AFE控制的。[NR]=1时，短路保护有两个解除方式。另外，将 OperationCfgC中
[RSNS]置位后可以将SCC和SCD的保护阈值减半。
充电短路保护(SCC)
SH366006在充电模式下具有电流和延时可调的硬件短路保护检测功能。
状态 条件 动作
正常 Current() < (AFE SC Chg Cfg[7:4]/ R ) SafetyStatus()[SCC] = 0
SENSE
Current() ≥ (AFE SC Chg Cfg[7:4]R ) 持续 AFE SC SafetyStatus()[SCC] = 1
触发 SENSE
Chg Cfg[3:0] [XCHG] = 1
SafetyStatus()[SCC] = 0
退出 SafetyStatus[SCC] = 1持续SCC Recovery Time
[XCHG] = 0
在充电短路保护模式下，如果出现有效放电电流，应该开启充电MOSFET,以防止内部二极管温度过热。
放电短路保护(SCD)
SH366006在放电模式下具有电流和延时可调的硬件短路保护检测功能。
状态 条件 动作
Normal Current() > -(AFE SC Dsg Cfg[7:4]/ R ) SafetyStatus()[SCD] = 0
SENSE
Current() ≤ -(AFE SC Dsg Cfg[7:4]/ R ) 持续 AFE SC SafetyStatus()[SCD] = 1
Trip SENSE
Dsg Cfg [3:0] [XDSG] = 1
SafetyStatus()[SCD] = 0
Recovery SafetyStatus[SCD] = 1 持续 SCD Recovery Time
[XDSG] = 0
在放电短路保护模式下，如果出现有效充电电流，应该开启放电MOSFET,以防止内部二极管温度过热。
5.6.5 AFE 看门狗
如果AFE的WDF 引脚没有收到SH366006的32KHz时钟，模拟前端自动关闭充电FET、放电FET。当模拟前端产生内部中断，
SH366006读取模拟前端中 STATUS寄存器，若其中[WDF]标志置位，SH366006在 SafetyStatus中置位[WDF]标志并定期验证模拟前端
内的 RAM。如果集成模拟前端内的 RAM校验失败，FET将关闭，定期检验模拟前端中各个寄存器的位，每秒校验一次，如果校验通
24

方案用户指南
Preliminary SH366006 SBS
过，则WDF标志清除，FET返回正常工作。
.
5.7 二级保护
SH366006 提供了二级保护功能，当系统处于危险的条件下，如严重的过压，MOSFETs 故障等，SH366006 会通过永久关闭
CHG/DSG FETs，永久性地禁用充放电功能。可通过Perman ent Failure Cfg开启或关闭各项二级保 护烧保险丝功能。
5.7.1 二级保护介绍
如果监视到达到或超过保护的阈值并超过警告时间，SH366006 能永久禁用电池包，报告二级保护并设置相应 PFStatus()标志。除
了IFC和DFF，二级保护的检查可以通过PF Enable Cfg A和PF Enable Cfg B相应的标志位来单独设置使能或禁用。除了IFC和DFF，
ManufacturingStatus()的[PF_EN]置位后，所有二级保护检查才能使用。第一次发生的PF, PFStatus()的值会记录在PF Flags 1 和PF Flags
2。后面又新的PF时，新的PFStatus()只增加到PF Flags 1 而不会增加到PF Flags 2。
PFStatus()从0x00改变时就说明有PF,采取的执行顺序如下：
a. 充放电，预充MOS关闭。
b. BatteryStatus()的[TCA], [TDA] 和OperationStatus()的[PF], [XCHG], [XDSG] 标志都会置位
c. ChargingCurrent() 和ChargingVoltage() 设置为0
d. Data Flash只能读不能写
e. FUSE脚持续输出高电平，保险丝会烧断(通过配置Fuse Blow Cfg A 或Fuse Blow Cfg B来启用该功能).
5.7.2 二级保护状态
SH366006 侦测工作环境如电流，电压，温度，和时钟等并且提供保护如安全低压保护(SUV), 安全过压保护(SOV), 电芯平衡故障
(CIM), 安全过流保护 (SOCC & SOCD), 安全过温保护 (SOTC & SOTF), FET故障保护 (CFETF & DFETF), 二级保护IC启动(PFIN), AFE
失效保护， Flash失效 (DFF & IFC), 温度电阻失效 (TS1, TS2, TS3, TS4)和其他的永久失效(ISD/TDD/OWB)等等。
安全欠压保护 (SUV)
SH366006可以检测任一电芯的严重欠压，并且永久禁用电池组的使用。
状态 条件 动作
正常 Min cell voltage1…4 > SUV Threshold BatteryStatus()[TDA] = 0
PFStatus()[SUV] = 1
触发 Min cell voltage1…4 ≤ SUV Threshold 持续 SUV Time
BatteryStatus()[FD] = 1
注意：如果任意一个电池电压低于SUV Threshold，外接充电器时，SH366006从掉电模式唤醒(min cell voltage < shutdown voltage
超过关机时间)，为避免电芯电压被拉升到SUV Threshold之上，保持充电MOS关闭到SUV状态被检测到为止。如果所有电池电压均
高于SUV Voltage Threshold, 则POR后C-FET关闭将解除，由其他功能控制。
安全过压保护 (SOV)
SH366006可以检测任一电芯的严重过压，并且永久禁用电池包。
25

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |     |     |
| ----------- | -------------------------------------------------- | --- | --- | --- | --- |
|             |                                                    |     |     |     |     |
| 状态          |                                                    | 条件  |     | 动作  |     |
正常  Max cell voltage1…4 < SOV Threshold  PFStatus()[SOV] = 0
Max cell voltage1…4 ≤ SOV Threshold 持续持续SOV
| 触发  |     |     | PFStatus()[SOV] = 1  |     |     |
| --- | --- | --- | -------------------- | --- | --- |
Time

  安全充电过流保护(SOCC)
SH366006可以检测严重的充电过流，并且永久禁用电池包。
| 状态  |     | 条件  |     | 动作  |     |
| --- | --- | --- | --- | --- | --- |
正常
|     | Current() < SOCC Threshold              |     | BatteryStatus()[TCA] = 0  |     |     |
| --- | --------------------------------------- | --- | ------------------------- | --- | --- |
| 触发  | Current() ≤  SOCC Threshold持续SOCC Time  |     |                           |     |     |
PFStatus()[SOCC] = 1

  安全放电过流保护 (SOCD)
SH366006可以检测严重的放电过流，并且永久禁用电池包。
| 状态  |                             | 条件  |                           | 动作  |     |
| --- | --------------------------- | --- | ------------------------- | --- | --- |
| 正常  | Current() > SOCD Threshold  |     | BatteryStatus()[TDA] = 0  |     |     |
触发  Current() ≤  SOCD Threshold持续SOCD Time  PFStatus()[SOCD] = 1

安全电芯过温保护 (SOTC)
SH366006可以检测电芯的严重过温，并且永久禁用电池包。
| 状态  |     | 条件  |     | 动作  |     |
| --- | --- | --- | --- | --- | --- |
PFStatus()[SOTC] = 0
| 正常  | Max Cell Temperature < SOT Cell  |     |     |     |     |
| --- | -------------------------------- | --- | --- | --- | --- |
BatteryStatus()[OTA] =0
PFStatus()[SOTC] = 1
| 触发  | Max Cell Temperature ≥ SOT Cell持续SOT Cell Time  |     |     |     |     |
| --- | ----------------------------------------------- | --- | --- | --- | --- |
BatteryStatus()[OTA] = 1

FET安全过温保护 (SOTF)
SH366006可以检测FET的严重过温，并且永久禁用电池包。
| 状态  |     | 条件  |     | 动作  |     |
| --- | --- | --- | --- | --- | --- |
PFStatus()[SOTF] = 0
| 正常  | FET Temperature in DAStatus2() < SOT FET  |     |     |     |     |
| --- | ----------------------------------------- | --- | --- | --- | --- |
BatteryStatus()[OTA] = 0
FET Temperature in DAStatus2()  ≤  SOT FET持续SOT
| 触发  |     |     | PFStatus()[SOTF] = 1  |     |     |
| --- | --- | --- | --------------------- | --- | --- |
FET Time
26

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |     |     |
| ----------- | -------------------------------------------------- | --- | --- | --- | --- |
|             |                                                    |     |     |     |     |
BatteryStatus()[OTA] = 1

充电FET失效保护 (CFETF)
SH366006可以检测充电FET失效，并且永久禁用电池包。
| 状态  |     | 条件  |     | 动作  |     |
| --- | --- | --- | --- | --- | --- |
正常  CHG FET off  且 Current() < CFET Fail Currrent  PFStatus()[CFETF] = 0
CHG FET off  且 Current() ≥  CFET Fail Currrent持续
| 触发  |     |     | PFStatus()[CFETF] = 1  |     |     |
| --- | --- | --- | ---------------------- | --- | --- |
CFET Fail Time

放电FET失效保护(DFETF)
SH366006可以检测放电FET失效，并且永久禁用电池包。
| 状态  |                                                | 条件  |     | 动作  |     |
| --- | ---------------------------------------------- | --- | --- | --- | --- |
| 正常  | DSG FET off  且 Current() > DFET Fail Currrent  |     |     |     |     |
PFStatus()[DFETF] = 0
DSG FET off  且 Current() ≤  DFET Fail Currrent持续
| 触发  |     |     | PFStatus()[DFETF] = 1  |     |     |
| --- | --- | --- | ---------------------- | --- | --- |
DFET Fail Time

二级保护IC输入 (PFIN)
SH366006可通过监控PFIN引脚来检测外部保护设备，如二段保护IC
| 状态  |     | 条件  |     | 动作  |     |
| --- | --- | --- | --- | --- | --- |
正常  PFIN pin is driven high 且 No FUSE trigger by firmware  PFStatus()[PFIN] = 0
PFIN pin is driven low持续PFIN Detect Time 且
| 触发  |     |     | PFStatus()[PFIN] = 1  |     |     |
| --- | --- | --- | --------------------- | --- | --- |
固件没有FUSE触发

    AFE 通讯失效保护(AFEC)
SH366006定期验证它与AFE的读和写通信。 如果读或写验证失败，内部的AFE_Fail_Counter计数加1。 如果AFE_Fail_Counter
达到AFE Fail Limit, SH366006永久禁用电池包的使用。
| 状态  |                                    | 条件  |                       | 动作  |     |
| --- | ---------------------------------- | --- | --------------------- | --- | --- |
| 正常  | AFE_Fail_Counter = 0               |     | PFStatus()[AFEC] = 0  |     |     |
| 触发  | AFE_Fail_Counter ≥ AFE Fail Limit  |     | PFStatus()[AFEC] = 1  |     |     |

27

方案用户指南
Preliminary SH366006 SBS
AFE 寄存器失效保护(AFER)
SH366006执行全复位时，当连续两次从模拟前端寄存器中读取的初始增益值的差值或者偏移量的差值，最大超过了20，则触发模
拟前端寄存器失效保护，PFStatus()的[AFER]置位。
当PF Enable Cfg B中的[AFER]使能位清零，该功能禁用。
程序代码校验和验证失败保护(IFC)
SH366006 发生复位时会对程序中的代码执行校验和验证，验证失败时触发程序代码校验和验证失败保护，PFStatus()的[IFC]置
位。
DataFlash参数失效保护(DFF)
SH366006检测到对DataFlash参数区写操作或者檫除操作失败时，触发DataFlash参数区失效保护，PFStatus()的[DFF]置位。
化学保险丝永久失效 (FUSE)
SH366006可以检测没有熔断的保险丝。 它不能永久禁用电池组，但可以记录该事件进行分析。
状态 条件 动作
PFStatus() ≠0 且 Fuse Blow Timeout expired 且
正常 PFStatus()[FUSE] = 0
|Current()| < FUSE Fail Currrent
PFStatus() ≠0 且 Fuse Blow Timeout expired 且
触发 PFStatus()[FUSE] = 1
|Current()| ≥ FUSE Fail Currrent 持续FUSE Fail Time
老弱电池 (OWB)
OWB保护发生在：Lifetme数据中的Total Usage Time > OWB Time且SOH (FCC/Design Capacity) < OWB SOH Threshold.
在OWB保护时，PFStatus()的 [OWB] 置位。如果PF Enable CfgB的[OWB]位清除，这个功能禁用。
热敏电阻失效 (TS1, TS2, TS3, TS4)
当温度传感器采集的温度大于等于 130度或小于等于-50度时，热敏电阻可能短路或断路，则 SH366006应响应 TSx(即 TS1, TS2,
TS3或TS4)热敏电阻永久性失效。
状态 条件 动作
正常-TS1 TS1 Temperature < 130 ℃且 TS1 Temperature > -50 ℃ PFStatus[TS1] = 0
正常-TS2 TS2 Temperature < 130 ℃ 且 TS2 Temperature > -50 ℃ PFStatus[TS2] = 0
正常-TS3 TS3 Temperature < 130 ℃ 且 TS3 Temperature > -50 ℃ PFStatus[TS3] = 0
正常-TS4 TS4 Temperature < 130 ℃ 且 TS4 Temperature > -50 ℃ PFStatus[TS4] = 0
TS1 Temperature ≥ 130 ℃ 且 TS1 Temperature ≤ -50 ℃
触发-TS1 PFStatus[TS1] = 1
持续 Thermistor Error Time
TS2 Temperature ≥ 130 ℃ 且 TS2 Temperature ≤ -50 ℃
触发-TS2 PFStatus[TS2] = 1
持续 Thermistor Error Time
TS3 Temperature ≥ 130 ℃ 且 TS3 Temperature ≤ -50 ℃
触发-TS3 PFStatus[TS3] = 1
持续 Thermistor Error Time
28

方案用户指南
Preliminary SH366006 SBS
TS4 Temperature ≥ 130 ℃ 且 TS4 Temperature ≤ -50 ℃
触发-TS4 PFStatus[TS4] = 1
持续 Thermistor Error Time
电芯失衡 (CIM)
在复位时SH366006可检测严重的电芯失衡并且永久禁用电池包
状态 条件 动作
Max cell voltage1…4 < Cell Imbalance Check Voltage 且
|Current()| > Cell Imbalance Current 且
正常 PFStatus()[CIM] = 0
Max cell voltage1…4 – Min cell voltage1…4 < Cell
Imbalance Fail Voltage
Max cell voltage1…4 ≥ Cell Imbalance Check Voltage 且
|Current()| ≤ Cell Imbalance Current 持续 Battery Rest
触发 Time 且 PFStatus()[CIM] = 1
Max cell voltage1…4 – Min cell voltage1…4 ≥ Cell
Imbalance Fail Voltage 持续 Cell Imbalance Time
5.7.3 二段保护解除
SH366006永久故障可以通过在unsealed模式下通过manufaceraccess()发送PF数据复位子命令(0x0029)来清除。
发送该子命令后，除PF Flags 2和PFStatus()标志外的所有PF数据将被清除，系统将恢复到以前的状态。
5.7.4 保险丝熔断功能
当确认Fuse Blow Cfg A和Fuse Blow Cfg B中指定失效发生且Voltage> Min Blow Fuse Voltage 或发生CFETF\DFETF 时FUSE引脚
输出高。FUSE引脚将保持高电平直到维持时间超过Fuse Blow Time。
5.7.5 PF数据记录器
当永久故障发生时，PF数据记录电池包信息，用于永久故障分析。 在禁用DataFlash更新之前，将此信息写入DataFlash。
●PF Status 1
●PF Status 2
●Cell1 Voltage/Cell2 Voltage/Cell3 Voltage/Cell4 Voltage
●Pack Voltage
● Current()
●TS1, TS2, TS3, TS4 temperature in DAStatus2
5.8 Lifetime 数据收集
为有助于分析，SH366006具有记录电池包整个生命周期事件的功能。可以通过设置ManufacturingStatus[LF_EN]=1来使能Lifetime
数据收集功能。数据被收集在RAM中，为了防止磨损Dataflash，只有在以下状态时才会写入到Dataflash中。
•每10个小时如果 RAM内容与Dataflash不同时,更新一次
29

方案用户指南
Preliminary SH366006 SBS
• 永久性失效时，dataflash更新被禁用前
•复位计数器增加。Lifetime 对应RAM数据被复位时，只有复位计数器更新到Dataflash。
•指令关机前
•在低压关机前，并且电压大于Flash Update OK Voltage时
Lifetime在以下条件停止数据收集：
• 永久性失效发生后
• Lifetime数据收集通过设置ManufacturingStatus的[LF_EN] = 0来禁用。
总使用时间计时器在启用Lifetime数据时才会启动。
• 电压
– 每串最高电压
– 每串最低电压
• 电流
– 最大充电电流
– 最大放电电流
• 温度
– 电芯最高温度
– 电芯最低温度
– 最高FET温度
•有安全事件触发SafetyStatus()
– 安全事件的数量
–最后一次安全事件发生时的CycleCount()
30

方案用户指南
Preliminary SH366006 SBS
5.9 系统安全
SH366006具有三个级别的安全工作模式，分别为全访问(Full Access)、解密(Unsealed)、加密(Sealed)。
5.9.1 访问权限
SH366006处于不同的工作模式时，SMBus所具有的权限不同。详细权限如下所述：
安全模式 标准SBS 扩展SBS DataFlash
全访问 全部命令 全部命令 全部命令
解密 全部命令 部分命令 全部命令
加密 全部命令 部分命令 禁止操作
5.9.2 全访问(Full Access)或解密(Unsealed)到加密(Sealed)
在SH366006接收到加密命令(Seal Device)后，SH366006进入加密模式(Sealed)，置位[SS]。
SH366006在加密模式(Sealed)下，允许其它设备访问标准SBS命令查询电池信息，但禁止其它设备访问拓展SBS命令和DataFlash
参数。
SH366006一旦进入加密模式(Sealed)，将无法永久恢复到解密(Unsealed)或全访问模式(Full Access)。
5.9.3 加密(Sealed)到解密(UnSealed)
在SH366006接收到解密密钥(Unseal Key)后，SH366006进入解密模式(Unsealed)，清零[SS]。
SH366006在解密模式(Unsealed)下，所有数据，SBS，和DataFlash都有读/写访问权限。
SH366006可通过解密命令解除加密状态，即通过ManufacturerAccess(0x00)，先后发送UnsealKey的第一个双字节组合和第二个双
字节组合。例如，如果解码UnsealKey()是0x56781234, key1 是0x5678 和 key2 是 0x1234。那么ManufacturerAccess()应该以0x7856 和
0x3412去解密。复位或加密指令都会让SH366006回到加密模式。
SH366006在全访问模式 (Full Access) 时，可通过拓展SBS命令UnSealKey读取或修改解密密钥。
5.9.4 解密(Unsealed)到全访问(Full Access)
SH366006在接收到全访问密钥(Full Access Key)后，进入全访问模式(Full Access)并有访问所有SBS指令和DataFlash权限。
SH366006可通过全访问密钥进入全访问模式，即通过 ManufacturerAccess(0x00)，先后发送 FullAccessKey的第一个双字节组合和
第二个双字节组合。复位或加密指令(Seal Device)，都会让SH366006回到加密模式。SH366006在全访问模式 (Full Access) 时，可通过
拓展SBS命令FullAccessKey读取或修改解密密钥。SH366006出货时默认是处于全访问模式(Full Access)。SH366006可以接收BootRom
命令跳转到引导区。
5.10 SMBus 通讯
SH366006兼容SBData v1.1命令，默认通讯地址为0x16。SH366006支持PEC校验，数据格式遵循CRC8计算方式。
5.11 标准 SBS 指令
SH366006 SBS命令集遵循SBD v1.1规范。 智能电池主机通过向SH366006发送相应的命令获取电池信息。 下面列出了SBData命
令。
31

方案用户指南
Preliminary SH366006 SBS
SBS 权限
名称 格式 字节 Min Max 默认值 单位
指令 SE US FA
0x00 R/W R/W R/W ManufacturerAccess Hex 2 0x0000 0xffff - hex
mAh or
0x01 R/W R/W R/W RemainingCapacityAlarm Unsigned int 2 0 65535 -
cWh
0x02 R/W R/W R/W RemainingTimeAlarm Unsigned int 2 0 65535 - min
0x03 R/W R/W R/W BatteryMode Hex 2 0x0000 0xffff - hex
mA or
0x04 R/W R/W R/W AtRate Signed int 2 -32768 32767 -
cW
0x05 R R R AtRateTimeToFull Unsigned int 2 0 65535 - min
0x06 R R R AtRateTimeToEmpty Unsigned int 2 0 65535 - min
0x07 R R R AtRateOK Unsigned int 2 0 65535 - -
0x08 R R R Temperature Unsigned int 2 0 65535 - 0.1°K
0x09 R R R Voltage Unsigned int 2 0 20000 - mV
0x0A R R R Current Unsigned int 2 -32768 32767 - mA
0x0B R R R AverageCurrent Unsigned int 2 -32768 32767 - mA
0x0C R R R MaxError Unsigned int 2 0 100 - %
0x0D R R R RelativeStateOfCharge Unsigned int 1 0 100 - %
0x0E R R R AbsoluteStateOfCharge Unsigned int 1 0 100 - %
mAh or
0x0F R R R RemainingCapacity Unsigned int 2 0 65535 -
cWh
mAh or
0x10 R R R FullChargeCapacity Unsigned int 2 0 65535 -
cWh
0x11 R R R RunTimeToEmpty Unsigned int 2 0 65535 - min
0x12 R R R AverageTimeToEmpty Unsigned int 2 0 65535 - min
0x13 R R R AverageTimeToFull Unsigned int 2 0 65535 - min
0x14 R R R ChargingCurrent Unsigned int 2 0 65535 - mA
0x15 R R R ChargingVoltage Unsigned int 2 0 65535 - mV
0x16 R R R BatteryStatus Unsigned int 2 0x0000 0xffff - hex
0x17 R R/W R/W CycleCount Unsigned int 2 0 65535 - -
mAh or
0x18 R R/W R/W DesignCapacity Unsigned int 2 0 65535 -
cWh
0x19 R R/W R/W DesignVoltage Unsigned int 2 700 16000 14400 mV
0x1A R R/W R/W SpecificationInfo Unsigned int 2 0x0000 0xffff 0x0031 hex
0x1B R R/W R/W ManufactureDate Unsigned int 2 0 65535 0 -
0x1C R R/W R/W SerialNumber Hex 2 0x0000 0xffff 0x0001 hex
0x1D R R R Real RemainingCapacity Unsigned int 2 0 65535 - mAh or
32

方案用户指南
Preliminary SH366006 SBS
cWh
mAh or
0x1E R R R Real FullChargeCapacity Unsigned int 2 0 65535 -
cWh
0x20 R R R ManufacturerName String 16+1 - - Sinowealth ASCII
0x21 R R R DeviceName String 15+1 - - SH366006 ASCII
0x22 R R R DeviceChemistry String 4+1 - - LION ASCII
0x23 R R R ManufacturerData Block - - - - ASCII
0x2F R/W R/W R/W Authenticate Block 20+1 - - - ASCII
0x3C R R R CellVoltage4 Unsigned int 2 0 65535 - mV
0x3D R R R CellVoltage3 Unsigned int 2 0 65535 - mV
0x3E R R R CellVoltage2 Unsigned int 2 0 65535 - mV
0x3F R R R CellVoltage1 Unsigned int 2 0 65535 - mV
表7 SBData 列表
33

方案用户指南
Preliminary SH366006 SBS
5.11.1 ManufacturerAccess (0x00) 和 ManufacturerBlockAccess (0x44)
在ManufacturerAccess（MAC）系统有两个读写数据的方法。
一是通过ManufacturerBlockAccess()指令，MAC指令由SMBus块协议通过ManufacturerBlockAccess()发送. 结果由SMBus块读取通过
ManufacturerBlockAccess()读取。
例: 通过ManufacturerBlockAccess()发送一个MAC永久性失效子命令去使能所有永久性失效检查
1. 发送永久性失效（0x0024）到ManufacturerBlockAccess()，让侦测失效功能禁用
a) SMBus块写入。命令 = 0x44，数据= 24 00 (数据必须以低位优先方式发送)
2. 使能永久性失效侦测并且ManufacturerStatus()的[PF_EN] = 1。
例:通过ManufacturerBlockAccess()读取化学ID (0x0006)。
1. 发送化学ID子命令到ManufacturerBlockAccess().
a) SMBus块写入。Command = 0x44. Data sent = 06 00 (数据必须以低位优先方式发送)
2.从ManufacturerBlockAccess()读取结果。
a) SMBus块读取。Command = 0x44. Data read = 06 00 51 50 (所有返回的数据都是低位优先).
b) 第一个两字节“06 00”是MAC命令
c) 第二个两字节 “51 50”,是以低位优先返回化学ID,化学ID是0x5051。
另一种方法是通过ManufacturerAccess() 和ManufacturerData(). MAC命令由SMBus写入字协议通过ManufacturerAccess()发送指令，由
SMBus块读取协议通过ManufacturerData()返回数据。注意从ManufacturerData()返回的结果包含MAC 命令。
例: 通过ManufacturerAccess()发送一个MAC永久性失效子命令去使能所有永久性失效检查
1. 发送永久性失效（0x0024）到ManufacturerAccess()，让侦测失效功能禁用
a) SMBus字写入。命令 = 0x00，数据= 0024 (数据不是低位优先)
2. 使能永久性失效侦测并且ManufacturerStatus()的[PF_EN] = 1。
例:通过ManufacturerAccess()读取化学ID (0x0006)。
1. 发送化学ID子命令到ManufacturerAccess().
a) SMBus字写入。Command = 0x00. Data sent = 0006 (数据不是低位优先)
2.从ManufacturerData()读取结果。
a) SMBus块读取。Command = 0x23 Data read = 51 50 (返回的数据都是低位优先).
b)化学ID是0x5051。
ManufacturerAccess()和ManufacturerBlockAccess() 可内部转换。结果可以从ManufacturerData() 或ManufacturerBlockAccess()读取, 与
MAC指令发送方式无关。
34

方案用户指南
|         | Preliminary                  |                                       SH366006 SBS |           |          |      |               |
| ------- | ---------------------------- | -------------------------------------------------- | --------- | -------- | ---- | ------------- |
|         |                              |                                                    |           |          |      |               |
|         |                              | 数据通过0x44                                           | 数据通过0x2F  |          |      |               |
| 子指令     | 名称                           | 权限  格式                                             |           | 加密模式下可用  |      | 类型  单位        |
|         |                              |                                                    | 或 0x23读取  | 读取       |      |               |
| 0x0001  | Device Type                  | R  Block                                           | Yes       | -        | Yes  | Hex  -        |
| 0x0002  | Firmware Version             | R  Block                                           | Yes       | -        | Yes  | Hex  -        |
| 0x0003  | Hardware Version             | R  Block                                           | Yes       | -        | Yes  | Hex  -        |
| 0x0004  | IF CheckSum                  | R  Block                                           | Yes       | -        | Yes  | Hex  -        |
| 0x0005  | Static DF Checksum           | R  Block                                           | Yes       | -        | Yes  | Hex  -        |
| 0x0006  | Chemistry ID                 | R  Block                                           | Yes       | -        | Yes  | Hex  -        |
| 0x0008  | Cell Para Checksum           | R  Block                                           | Yes       | -        | Yes  | Hex  -        |
| 0x0009  | All DF Checksum              | R  Block                                           | Yes       | -        | Yes  | Hex  -        |
| 0x0010  | Shutdown                     | W  -                                               | -         | -        | Yes  | Hex  -        |
| 0x0011  | Sleep Command                | W  -                                               | -         | -        | -    | Hex  -        |
| 0x001d  | Fuse Toggle                  | W  -                                               | -         | -        | -    | Hex  -        |
| 0x001e  | PCHG FET Toggle              | W  -                                               | -         | -        | -    | Hex  -        |
| 0x001f  | CHG FET Toggle               | W  -                                               | -         | -        | -    | Hex  -        |
| 0x0020  | DSG FET Toggle               | W  -                                               | -         | -        | -    | Hex  -        |
| 0x0022  | FET Control                  | W  -                                               | -         | -        | -    | Hex  -        |
| 0x0023  | Lifetime Data Collection     | W  -                                               | -         | -        | -    | Hex  -        |
| 0x0024  | Permanent Failure Detection  | W  -                                               | -         | -        | -    | Hex  -        |
| 0x0026  | Fuse Control                 | W  -                                               | -         | -        | -    | Hex  -        |
| 0x0028  | Lifetime Data Reset          | W  -                                               | -         | -        | -    | Hex  -        |
| 0x0029  | PF Data Reset                | W  -                                               | -         | -        | -    | Hex  -        |
| 0x0030  | Seal Device                  | W  -                                               | -         | -        | -    | Hex  -        |
| 0x0035  | Security Keys                | R/W  Block                                         | Yes       | -        | -    | Hex  -        |
| 0x0037  | Authentication Key           | R/W  Block                                         | -         | Yes      | -    | Hex  -        |
| 0x0040  | Calibration Mode             | W  -                                               | -         | -        | -    | Hex  -        |
| 0x0041  | Device Reset                 | W  -                                               | -         | -        | -    | Hex  -        |
| 0x0045  | FastFlashUpdate              | W  -                                               | -         | -        | Yes  | Hex  -        |
| 0x0051  | SafetyStatus                 | R  Block                                           | Yes       | -        | Yes  | Mixed  Mixed  |
| 0x0053  | PFStatus                     | R  Block                                           | Yes       | -        | Yes  | Mixed  Mixed  |
0x0054  OperationStatus  R  Block  Yes  -  Yes  Mixed  Mixed
| 0x0055  | ChargingStatus  | R  Block  | Yes  | -   | Yes  | Mixed  Mixed  |
| ------- | --------------- | --------- | ---- | --- | ---- | ------------- |
0x0057  ManufacturingStatus  R  Block  Yes  -  Yes  Mixed  Mixed
| 0x0058  | AFE Data  | R  Block  | Yes  | -   | Yes  | Hex  -  |
| ------- | --------- | --------- | ---- | --- | ---- | ------- |
0x0060  Liftime Data Block 1  R  Block  Yes  -  Yes  Mixed  Mixed
35

方案用户指南
|     | Preliminary |                                       SH366006 SBS |     |     |     |     |
| --- | ----------- | -------------------------------------------------- | --- | --- | --- | --- |
|     |             |                                                    |     |     |     |     |
0x0061  Liftime Data Block 2  R  Block  Yes  -  Yes  Mixed  Mixed
0x0062  Liftime Data Block 3  R  Block  Yes  -  Yes  Mixed  Mixed
| 0x0070  | ManufacturerInfo  | R  Block  | Yes  | -   | Yes  | Hex  -        |
| ------- | ----------------- | --------- | ---- | --- | ---- | ------------- |
| 0x0071  | DAStatus1         | R  Block  | Yes  | -   | Yes  | Mixed  Mixed  |
| 0x0072  | DAStatus2         | R  Block  | Yes  | -   | Yes  | Mixed  Mixed  |
| 0x0073  | GaugeStatus1      | R  Block  | Yes  | -   | Yes  | Mixed  Mixed  |
| 0x0074  | GaugeStatus2      | R  Block  | Yes  | -   | Yes  | Mixed  Mixed  |
| 0x0075  | GaugeStatus3      | R  Block  | Yes  | -   | Yes  | Mixed  Mixed  |
0x0078  GaugeCapacityInfo  R  Block  Yes  -  Yes  Mixed  Mixed
| 0x0079  | GaugeDebugInfo  | R  Block  | Yes  | -   | Yes  | Mixed  Mixed  |
| ------- | --------------- | --------- | ---- | --- | ---- | ------------- |
| 0x00F0  | IATA_Shutdown   | W  -      | -    | -   | Yes  | -  -          |
| 0x00F1  | IATA_RC         | R  Block  | Yes  | -   | Yes  | Mixed  Mixed  |
| 0x00F2  | IATA_FCC        | R  Block  | Yes  | -   | Yes  | Mixed  Mixed  |
表8 ManufacturerAccess 子指令
1) ManufactureAccess () 0x0000 默认
只读命令返回OperationStatus()数据
2) ManufactureAccess () 0x0001 Device Type
SH366006可以检测IC的料号。读取设备信息后以格式：aa AA返回在ManufacturerBlockAccess()或ManufacturerData()上
3) ManufactureAccess () 0x0002 Firmware Version
SH366006可以检测软件版本号。读取设备信息后返回在ManufacturerBlockAccess()或ManufacturerData()上
4) ManufactureAccess () 0x0003 Hardware Version
SH366006可以检测硬件版本号。读取设备信息后返回在ManufacturerBlockAccess()或ManufacturerData()上
5) ManufactureAccess () 0x0004 IF Checksum
SH366006可以返回指令DataFlash校验和。读取设备信息后返回在ManufacturerBlockAccess()或ManufacturerData()上
6) ManufactureAccess () 0x0005 Static DF Checksum
SH366006可以返回静态DataFlash校验和。读取设备信息后返回在ManufacturerBlockAccess()或ManufacturerData()上
7) ManufactureAccess () 0x0006 Chemical ID
返回在电量计量算法中使用的OCV表的化学ID。读取设备信息后返回在ManufacturerBlockAccess()或ManufacturerData()上
8) ManufactureAccess () 0x0008 Cell Para Checksum
SH366006可以返回所有相关电芯计算的电芯参数校验和。读取设备信息后返回在ManufacturerBlockAccess()或ManufacturerData()上
9) ManufactureAccess () 0x0009 All DF Checksum
SH366006可以返回所有Dataflash计算的参数校验和。读取设备信息后返回在ManufacturerBlockAccess()或ManufacturerData()上
36

方案用户指南
Preliminary SH366006 SBS
10) ManufactureAccess () 0x0010 Shutdown Command
发送指令指示SH366006进入掉电模式。
11) ManufactureAccess () 0x0011 Sleep Command
发送指令指示SH366006进入休眠模式。
12) ManufactureAccess () 0x001D Fuse Toggle
该指令可以手动的激活或取消FUSE引脚的输出。若OperationStatus()的[FUSE] = 0指示 FUSE输出低，发送该命令FUSE输出变高
并且OperationStatus()[FUSE] =1，反之亦然。
13) ManufactureAccess () 0x001E PCHG FET Toggle
该指令可以手动的打开或关闭预充 MOS。若 ManufacturingStatus()的[PCHG_T] = 0，发送该指令会打开预充 MOS 并且
ManufacturingStatus()的[PCHG_T] = 1，反之亦然。该命令只在ManufacturingStatus()的[FET_EN] = 0可用，说明软件控制FET没有激活
并且允许手动控制。复位会清除掉ManufacturingStatus()的[PCHG_T]并且关闭预充MOS。
14) ManufactureAccess () 0x001F CHG FET Toggle
该指令可以手动的打开或关闭充电 MOS。若 ManufacturingStatus()的[CHG_T] = 0，发送该指令会打开充电 MOS 并且
ManufacturingStatus()的[CHG_T] = 1，反之亦然。该命令只在ManufacturingStatus()的[FET_EN] = 0可用，说明软件控制FET没有激活
并且允许手动控制。复位会清除掉ManufacturingStatus()的[CHG_T]并且关闭充电MOS。
15) ManufactureAccess () 0x0020 DSG FET Toggle
该指令可以手动的打开或关闭放电 MOS。若 ManufacturingStatus()的[DSG_T] = 0，发送该指令会打开放电 MOS 并且
ManufacturingStatus()的[DSG_T] = 1，反之亦然。该命令只在ManufacturingStatus()的[FET_EN] = 0可用，说明软件控制FET没有激活并
且允许手动控制。复位会清除掉ManufacturingStatus()的[DSG_T]并且关闭放电MOS。
16) ManufactureAccess () 0x0022 FET Control
该命令由软件控制关闭或开启充放电 MOS 和预充 MOS。初始设定从 Init Mfg Status[FET_EN]加载。若 ManufacturingStatus()的
[FET_EN] = 0，发送该指令会打开充放电MOS和预充MOS并且ManufacturingStatus()的[FET_EN] = 1，反之亦然。
在解密模式，收到指令后ManufacturingStatus()的[FET_EN]状态被复制到Init Mfg Status[FET_EN] 。复位前SH366006保持最新的
FET控制状态。
17) ManufactureAccess () 0x0023 Lifetime Data Collection
该命令由软件控制关闭或开启Lifetime数据收集功能。初始设定从Init Mfg Status[LF_EN]加载。若ManufacturingStatus()的[LF_EN]
= 0，发送该指令开始数据收集并且ManufacturingStatus()的[LF_EN] = 1，反之亦然。在解密模式，收到指令后ManufacturingStatus()的
[LF_EN]状态被复制到Init Mfg Status[LF_EN] 。复位前SH366006保持最新的LF控制状态。
18) ManufactureAccess () 0x0024 Permanent Failure Detection
该命令关闭或开启永久性失效侦测。初始设定从Init Mfg Status[PF_EN]加载。若ManufacturingStatus()的[PF_EN] = 0，发送该指令
使能永久性失效侦测ManufacturingStatus()的[PF_EN] = 1，反之亦然。
在解密模式，收到指令后ManufacturingStatus()的[PF_EN]状态被复制到Init Mfg Status[PF_EN] 。复位前SH366006保持最新的PF
37

方案用户指南
Preliminary SH366006 SBS
侦测控制状态。
19) ManufactureAccess () 0x0026 Fuse Control
该命令禁用或使能基于软件激活FUSE脚。初始设定从Init Mfg Status[FUSE_EN]加载。若ManufacturingStatus()的[FUSE_EN] = 0，
发送该指令允许软件控制FUSE输出并且ManufacturingStatus()的[FUSE_EN] = 1，反之亦然。
在解密模式，收到指令后ManufacturingStatus()的[FUSE_EN]状态被复制到Init Mfg Status[FUSE_EN] 。复位前SH366006保持最新
的FUSE控制状态。
20) ManufactureAccess () 0x0028 Lifetime Data Reset
发送该指令复位所有的Flash中的Lifetime数据。
21) ManufactureAccess () 0x0029 Permanent Fail Data Reset
发送该指令复位所有的Flash中的PF数据。
22) ManufactureAccess () 0x0030 Seal Device
发送该指令让SH366006进入加密模式。当SH366006被加密后，OperationStatus()的[FAS] = 1 和[SS] = 1，禁止部分的SBS命令访
问dataflash。
23) ManufactureAccess () 0x0035 Security Keys
这是一个双字节解密和全解密安全密钥的读或写指令。
安全密钥可以从ManufacturerData() 或ManufacturerBlockAccess()读取. SH366006必须在全解密模式读取安全密钥。密钥以如下的格
式aaAAbbBBccCCddDD返回, 定义如下：
码值 描述 默认值
AAaa 解密密钥的第一个WORD 0x5678
BBbb 解密密钥的第二个WORD 0x1234
CCcc 全解密密钥的第一个WORD 0xCDEF
DDdd 全解密密钥的第二个WORD 0x90AB
强烈建议更改解密密钥和全解密密钥。密钥只能通过ManufacturerBlockAccess()更改.
例: 更改解密密钥为 0x695A, 0xA596, 全解密密钥为默认值。
发送SMBus块写入命令Command = 0x44。
Data = MAC指令+ 新的解密密钥+ 新的全解密密钥= 35 00 5A 69 96 A5 EF CD AB 90
24) ManufactureAccess () 0x0037 Authentication Key
该只能更新认证密钥到SH366006. SH366006必须在全解密的模式下更新认证密钥。
更新认证密钥有两种方式：
a.发送AuthenticationKey() + ManufacturerBlockAccess().
b. 发送AuthenticationKey()到ManufacturerAccess(), 然后发送新的128位认证密钥到Authentication()。
不能直接读取访问认证密钥。写完新的认证密钥到SH366006, SH366006会生成新的全0数据并提供相应的响应值。
认证新密钥也有两种方式：
38

方案用户指南
Preliminary SH366006 SBS
a.更新新认证密钥后从ManufacturerBlockAccess()读取响应
b. 更新新认证密钥后从Authentication()读取响应
25) ManufactureAccess () 0x0040 Calibration Mode
该指令指示SH366006进入校准模式
26) ManufactureAccess () 0x0041 Device Reset
复位SH366006.
27) ManufactureAccess () 0x0045 Fast Flash Update
该指令指示SH366006立即更新dataflash参数
28) ManufactureAccess () 0x0051 SafetyStatus
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回SafetyStatus()标志位。详见5.12.4章节SafetyStatus(0x51)
29) ManufactureAccess () 0x0053 PFStatus
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回PFStatus()标志位。详见5.12.5章节的PFStatus(0x53)
30) ManufactureAccess () 0x0054 OperationStatus
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回OperationStatus()标志位。详见5.12.6章节的OperationStatus(0x54)
31) ManufactureAccess () 0x0055 ChargingStatus
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回ChargingStatus()标志位。详见5.12.7章节的ChargingStatus(0x55)
32) ManufactureAccess () 0x0057 ManufacturingStatus
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回ManufacturingStatus()标志位。详见5.12.8章节的
ManufacturingStatus(0x57)
33) ManufactureAccess () 0x0058 AFE Data
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回AFE数据。详见5.12.9章节的AFE Data(0x58)
34) ManufactureAccess () 0x0060 Liftime Data Block 1
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回第一个Lifetime数据块。详见5.12.17章节的Liftime Data Block
1(0x60)
35) ManufactureAccess () 0x0061 Liftime Data Block 2
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回第二个Lifetime数据块。详见5.12.18章节的Liftime Data Block
2(0x61)
36) ManufactureAccess () 0x0062 Liftime Data Block 3
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回第三个Lifetime数据块。详见5.12.19章节的Liftime Data Block
3(0x62)
37) ManufactureAccess () 0x0070 ManufacturerInfo
39

方案用户指南
Preliminary                                       SH366006 SBS
|     |     |     |     |
| --- | --- | --- | --- |
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回制造商信息。详见5.12.20章节的ManufacturerInfo(0x70)
38) ManufactureAccess () 0x0071 DAStatus1
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回电芯电压，电池输出电压，功率和平均功率。详见5.12.21章节的
DAStatus1(0x71)
39) ManufactureAccess () 0x0072 DAStatus2
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回TS1,TS2,TS3,TS4温度，电芯温度和FET温度。详见5.12.22章节的
DAStatus2(0x72)
40) ManufactureAccess () 0x0073 GaugeStatus1
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回Fusion Gauge算法相关的底层信息。详见5.12.23章节的
GaugeStatus1(0x73)
41) ManufactureAccess () 0x0074 GaugeStatus2
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回Fusion Gauge算法相关的第二层信息。详见5.12.24章节的
GaugeStatus2(0x74)
42) ManufactureAccess () 0x0075 GaugeStatus3
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回Fusion Gauge算法相关的模型信息。详见5.12.25章节的
GaugeStatus3(0x75)
43) ManufactureAccess () 0x0078 GaugeCapacityInfo
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回32字节的电量计容量信息格式为：
aaAAbbBBccCCddDDeeEEffFFggGGhhHHiiIIjjJJkkKKllLLmmMMnnNNooOOppPP.
| 码值                            |     | 描述  | 单位   |
| ----------------------------- | --- | --- | ---- |
| AAaa  真实剩余容量算法根据滤波后仿真得到的剩余容量  |     |     | mAh  |
| BBbb  真实满充容量算法根据滤波后仿真得到的剩余容量  |     |     | mAh  |
| CCcc  真实剩余能量算法根据滤波后仿真得到的剩余能量  |     |     | cWh  |
| DDdd  真实满充能量算法根据滤波后仿真得到的剩余容量  |     |     | cWh  |
| EEee  等效剩余容量                  |     |     | mAh  |
| FFff  等效满充容量                  |     |     | mAh  |
等效剩余能量
| GGgg          |     |     | cWh  |
| ------------- | --- | --- | ---- |
| HHhh  等效满充能量  |     |     | cWh  |
| IIii  原始剩余容量  |     |     | mAh  |
原始满充容量
| JJjj          |     |     | mAh  |
| ------------- | --- | --- | ---- |
| KKkk  原始剩余能量  |     |     | cWh  |
| LLll  原始满充能量  |     |     | cWh  |
40

方案用户指南
|       | Preliminary |                                       SH366006 SBS |     |     |     |      |
| ----- | ----------- | -------------------------------------------------- | --- | --- | --- | ---- |
|       |             |                                                    |     |     |     |      |
| MMmm  | FCC的健康度     |                                                    |     |     |     | mAh  |
| NNnn  | FCE的健康度     |                                                    |     |     |     | cWh  |
| OOoo  | 保留          |                                                    |     |     |     | -    |
| PPpp  | 保留          |                                                    |     |     |     | -    |
表9 电量计容量信息表
44) ManufactureAccess () 0x0079 GaugeDebugInfo
该指令在ManufacturerBlockAccess()或ManufacturerData()中返回32字节的电量计调试信息，格式为：GaugeDebugInfo[0...31]
45) ManufactureAccess () 0x00F0 IATA_SHUTDOWN
该指令与IATA Flag结合使用时，使SH366006进入IATA关闭
46) ManufactureAccess () 0x00F1 IATA_RC
针对IATA使用此命令，读取存储的IATA_RC值。
47) ManufactureAccess () 0x00F2 IATA_FCC
针对IATA使用此命令，读取存储的IATA_FCC值。
5.11.2 RemainingCapacityAlarm (0x01)
设定或读取剩余容量报警值。如果RemainingCapacity() <RemainingCapacityAlarm，[RCA]置1，并广播至SMBus主机。设为0可禁
用剩余电量报警功能。
5.11.3 RemainingTimeAlarm (0x02)
设定或读取剩余时间报警值。当AverageTimeToEmpty小于剩余时间报警值时，当AverageTimeToEmpty()<RemainingTimeAlarm时，
[RTA]置1，并广播至SMBus主机。设为0可禁用剩余时间报警功能。
5.11.4 BatteryMode (0x03)
设定电池的工作模式，并向主机报告电池的容量、工作模式及运行状况信息。
命令划分成高字节和低字节，高字节可读写，低字节只读。
|                                 | 电池工作模式    |     | 位    | 读写格式       | Allowable Values  |     |
| ------------------------------- | --------- | --- | ---- | ---------- | ----------------- | --- |
| INTERAL_CHARGE_CONTROLLER(ICC)  |           |     | 0    | Read Only  | 总是1               |     |
| PRIMARY_BATTERY_SUPPORT(PBS)    |           |     | 1    | Read Only  | 总是0               |     |
|                                 | Reserved  |     | 2-6  | -          | 总是0               |     |
0:系统 OK
|     | CONDITION_FLAG（CF）  |     | 7   | Read Only  |     |     |
| --- | ------------------- | --- | --- | ---------- | --- | --- |
1: 需要作容量误差修正
| CHARGE_CONTROLLER_ENABLED(CC)  |                      |     | 8      | R/W  | 总是0  |     |
| ------------------------------ | -------------------- | --- | ------ | ---- | ---- | --- |
|                                | PRIMARY_BATTERY(PB)  |     | 9      | R/W  | 总是0  |     |
|                                | Reserved             |     | 10-12  | -    | 总是0  |     |
41

方案用户指南
Preliminary SH366006 SBS
ALARM_MODE(AM) 13 R/W 保留
CHARGE_MODE(ChgM) 14 R/W 保留
0:单位为 mAh/mA
CAPACITY_MODE(CapM) 15 R/W
1:单位为cWh/cW
表10 电池工作模式表
INTERNAL_CHARGE_CONTROLLER —是否具有内部充电控制器。SH366006内部没有充电控制器。
PRIMARY_BATTERY_SUPPORT —是否可作为系统主电池应用。SH366006不支持作为主电池应用。
CONDITION_FLAG —容量误差修正标志。当MaxError大于CFMaxError Limit时，此位置1；当容量误差完成修正后，此位清零。
CHARGE_CONTROLLER_ENABLED —内部充电器控制。SH366006不支持此功能。
PRIMARY_BATTERY —系统主电池控制。SH366006不支持此功能。
CAPACITY_MODE —控制 SH366006 采用何种模式采集容量信息。置 1 时，采用 10mW/10mWh 为单位通讯；清零时，采用
mA/mAh 为单位进行通讯。该位的设置会影响到如下变量：RemainingCapacity Alarm() 、AtRate()、RemainingCapacity()、
FullChargeCapactiy()。
CAPACITY_MODE 的设置会影响到下列变量的计算：AtRateOK()、AtRateTimeToEmpty()、AtRate TimeToFull()、
RunTimeToEmpty()、AverageTimeToEmpty()、AverageTimeToFull()、Remaining Time Alarm()、BatteryStatus。
5.11.5 AtRate (0x04)
电流(mA)或功率参数值，用于以下三个参数计算：AtRateTimeToFull、AtRateTimeToEmpty、AtRateOK。
AtRateTimeToFull：返回充电电流/功率为AtRate时的预测充满所需时间
AtRateTimeToEmpty：返回放电电流/功率为AtRate时的预测可继续操作时间
AtRateOK：返回一个布尔值，预测是否具有连续10秒提供大小为AtRate能量的额外放电能力。
5.11.6 AtRateTimeToFull (0x05)
返回以AtRate电流值(mA) /功率值(10mW)进行充电至电池满充的剩余时间(分钟)。若AtRate为0，则返回65535。
5.11.7 AtRateTimeToEmpty (0x06)
返回以AtRate电流值(mA)/功率值(10mW)进行放电直到放空的剩余时间(分钟)。若AtRate为0，则返回65535。
5.11.8 AtRateOK (0x07)
返回布尔变量。显示电池是否有连续10秒提供电流/功率为AtRate的放电能力。若AtRate为0或正值，则返回总为真。
5.11.9. Temperature (0x08)
返回以0.1°K为单位的电池组温度值。
5.11.10 Voltage (0x09)
返回电池组的电压值(mV)。
5.11.11 Current (0x0A)
返回电池组的电流值(mA)。
42

方案用户指南
Preliminary SH366006 SBS
5.11.12 AverageCurrent (0x0B)
返回大约一分钟内电流的平均值(mA)。通过14.5秒周期IIR滤波计算电流的平均值。
5.11.13 MaxError (0x0C)
返回剩余电量的预期误差范围(%)。范围从1%到100%。
条件 动作
首次使用FG Status = 0x00 MaxError() = 100%
只更新Fusion Model MaxError() = 5%
只更新Qmax MaxError() = 3%
Fusion Model和Qmax更新 MaxError() = 1%
每次Qmax有效更新后，CycleCount()增加 MaxError() 增加 0.05%
5.11.14 RelativeStateOfCharge (0x0D)
返回电池的相对剩余容量百分比。表示为RemainingCapacity()/FullChargeCapacity()的百分比形式.
5.11.15 AbsoluteStateOfCharge (0x0E)
返回电池的绝对剩余容量百分比。[CAPACITY_MODE]为0表示为RemainingCapacity()/DesignCapacity()的百分比形式；
[CAPACITY_MODE]为1表示为RemainingCapacity()/DesignEnergy()的百分比形式。
5.11.16 RemainingCapacity (0x0F)
返回预测电池当前的剩余电量。单位为mAh或者10mWh，具体取决于[CAPACITY_MODE]的设置。
5.11.17 FullChargeCapacity (0x10)
返回电池的最大可用电量根据Equivalent FCC Function来计算。单位为mAh或者10mWh，具体取决于[CAPACITY_MODE]的设置。
5.11.18 RunTimeToEmpty (0x11)
返回以当前电流放电至电池放空的可继续运行时间(分钟)。当电流为0或正值时，返回65535。
5.11.19 AverageTimeToEmpty (0x12)
返回以当前平均电流放电的可继续运行时间(分钟)。当平均电流为0或正值时，返回65535。
5.11.20 AverageTimeToFull (0x13)
Thi返回以当前平均电流充电至满充所需要的时间(分钟)。当电流为0或负值时，返回65535。
5.11.21 ChargingCurrent (0x14)
返回允许充电器提供的最大充电电流(mA)。
5.11.22 ChargingVoltage (0x15)
返回允许充电器提供的最大充电电压(mV)。
5.11.23 BatteryStatus (0x16)
返回SH366006的状态字。电源管理系统Host可通过BatteryStatus来获取电池的预警信息、状态标志位及错误代码。
43

方案用户指南
Preliminary                                       SH366006 SBS
|       |         |     |     |
| ----- | ------- | --- | --- |
| 名称    | 位       | 描述  |     |
| RSVD  | 15  保留  |     |     |
充电截止警告
| TCA  | 14  0 = 没侦测到  |     |     |
| ---- | ------------- | --- | --- |
1 = 已侦测到
保留
| RSVD  | 13  |     |     |
| ----- | --- | --- | --- |
过温警告
| OTA  | 12  0 = 没侦测到  |     |     |
| ---- | ------------- | --- | --- |
1 = 已侦测到
放电截止警告
0 = 没侦测到
| TDA  | 11  |     |     |
| ---- | --- | --- | --- |
1 = 已侦测到
保留
| RSVD  | 10  |     |     |
| ----- | --- | --- | --- |
剩余容量警告
| RCA  | 9  0 = RemainingCapacity()>RemainingCapacityAlarm()  |     |     |
| ---- | ---------------------------------------------------- | --- | --- |
1 = RemainingCapacity()<RemainingCapacityAlarm()
在放电或静置时剩余时间警告
| RTA  | 8  0 = AverageTimeToEmpty ()>RemainingTimeAlarm()  |     |     |
| ---- | -------------------------------------------------- | --- | --- |
1 = AverageTimeToEmpty ()<RemainingTimeAlarm()
初始化
| INIT  | 7  0 = 初始化进行中  |     |     |
| ----- | -------------- | --- | --- |
1 = 初始化已完成
放电
| DSG  | 6  0 = 充电中  |     |     |
| ---- | ----------- | --- | --- |
1 = 放电或静置中
满充
0 = 电池没充满
| FC  | 5   |     |     |
| --- | --- | --- | --- |
1 = 电池已充满当GaugingStatus()的[FC] = 1
放空
| FD  | 4  0 = 电池没放空  |     |     |
| --- | ------------- | --- | --- |
1 = 电池完全放空
错误代码
EC3, EC2,
3-0
| EC1, EC0  | 0x0 = 良好  |     |     |
| --------- | --------- | --- | --- |
44

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |     |
| ----------- | -------------------------------------------------- | --- | --- | --- |
|             |                                                    |     |     |     |
0x1 = 占线
0x2 = 保留
0x3 = 不支持的命令
0x4 = 访问拒绝
0x5 = 溢出/下溢
0x6 = 语句错误
0x7 = 未知
表11 电池状态表
5.11.24 CycleCount (0x17)
返回电池组的放电循环次数。单次循环的阈值由CC Percentage * DesignCapacity()确定。
5.11.25 DesignCapacity (0x18)
返回电池组的理论容量。单位为mAh或者10mWh，具体取决于[CAPACITY_MODE]的设置。
5.11.26 DesignVoltage (0x19)
返回电池组的理论电压(mV)。
5.11.27 SpecificationInfo (0x1A)
返回电池组所支持的SMBus版本编号。SH366006支持版本为spec1.1，含PEC校验，无电流/电压放大。
| 字段名  | 位   |     | 允许值  |     |
| ---- | --- | --- | ---- | --- |
Spec1.0 = 0x0
| SpecID_L  | 0-3  |     |     |     |
| --------- | ---- | --- | --- | --- |
Spec1.1 = 0x1
Spec1.0 = 0x1
| SpecID_H  | 4-7  |     | Spec1.1 without PEC = 0x2  |     |
| --------- | ---- | --- | -------------------------- | --- |
Spec1.1 with PEC =0x3
0-3(真实电压值为返回值×10^ Vscale)
| Vscale   | 8-11   |                               |     |     |
| -------- | ------ | ----------------------------- | --- | --- |
| IPScale  | 12-15  | 0-3(真实电流或容量值为返回值×10^ Vscale)  |     |     |
表12 规格信息表
5.11.28 ManufactureDate (0x1B)
返回电池组的制作日期。格式定义为(年-1980)*512 + 月*32 + 日。
| 字段名  | 位    |     | 允许值         |     |
| ---- | ---- | --- | ----------- | --- |
| Day  | 0-4  |     | 1-31(具体日期)  |     |
1-12(具体月份)
| Month  | 5-8   |                     |     |     |
| ------ | ----- | ------------------- | --- | --- |
| Year   | 9-15  | 0-127(相对于1980年的差值)  |     |     |
45

方案用户指南
Preliminary SH366006 SBS
表13 制造日期表
5.11.29 SerialNumber (0x1C)
返回电池组的序列号。
5.11.30 RealRemainingCapacity (0x1D)
这个读字函数返回预测的电量或电池中剩余的能量。 这个值用电荷(mAh)或能量(cWh)表示，取决于[CAPACITY_MODE]标志的设
置。
5.11.31 RealFullChargeCapacity (0x1E)
当电池充满电时，这个读字函数返回预测的电池容量。 这个值由电荷(mAh)或功率(cWh)表示，取决于[CAPACITY_MODE]标志的
设置。
5.11.32 ManufacturerName (0x20)
返回生产厂家的名称。
5.11.33 DeviceName (0x21)
返回电池的名称。
5.11.34 DeviceChemistry (0x22)
返回电芯的材料。SH366006中固定为LION。
化学材料 缩写
铅酸 PbAc
锂离子 LION
镍铬 NiCd
镍氢 NiMH
镍锌 NiZn
可重复充电碱性锰电池 RAM
锌空气 ZnAr
表14 电池化学成分表
5.11.35 ManufacturerData (0x23)
返回芯片内部数据。
5.11.36 Authenticate (0x2F)
该读写命令允许主机进行SHA-1校验，数据格式为1+20字节。
5.11.37 CellVoltage4..1 (0x3C..0x3F)
返回自四串电池自高到低的电压值(mV)。VCell1(0x3F)为最低串电芯，VCell4(0x3C)为最高串电芯。
46

方案用户指南
|     | Preliminary |                                       SH366006 SBS |     |     |     |     |     |
| --- | ----------- | -------------------------------------------------- | --- | --- | --- | --- | --- |
|     |             |                                                    |     |     |     |     |     |
5.12 扩展 SBS 命令
 SH366006兼容SBData v1.1命令。主机通过向SH366006发送相应的命令以获得电池信息。下表为SBData命令汇总。
读写模式
| SBS  |     |     |     |     | 字节   |           |     |
| ---- | --- | --- | --- | --- | ---- | --------- | --- |
|      |     |     | 名称  | 格式  | 最小值  | 最大值  默认值  | 单位  |
长度
| 命令  | 加密  解密  | 全解  |     |     |     |     |     |
| --- | ------- | --- | --- | --- | --- | --- | --- |
0x44  R/W  R/W  R/W  ManufacturerBlockAccess  -  -  -  -  -  -
0x47~0x48  R/W  R/W  R/W  FirmwareUpdateFunction  -  -  -  -  -  -
| 0x49  | R  R  | R   | FUVersion            | Hex           | 2  0   | 0xffff  0x0003  | -   |
| ----- | ----- | --- | -------------------- | ------------- | ------ | --------------- | --- |
| 0x4F  | R  R  | R   | StateOfHealth        | Unsigned int  | 1  0   | 100  -          | %   |
| 0x51  | R  R  | R   | SafetyStatus         | Block         | 4  -   | -  -            | -   |
| 0x53  | R  R  | R   | PFStatus             | Block         | 4  -   | -  -            | -   |
| 0x54  | R  R  | R   | OperationStatus      | Block         | 2  -   | -  -            | -   |
| 0x55  | R  R  | R   | ChargingStatus       | Block         | 3  -   | -  -            | -   |
| 0x57  | R  R  | R   | ManufacturingStatus  | Block         | 2  -   | -  -            | -   |
| 0x58  | R  R  | R   | AFEData              | Block         | 11  -  | -  -            | -   |
0x59  R  R  R  MaxPeakPower  Signed int  2  -32767  0  -  cW
0x5A  R  R  R  SusPeakPower  Signed int  2  -32767  0  -  cW
0x5B  R/W  R/W  R/W  PackResistance  Unsigned int  2  0  65535  -  mΩ
0x5C  R/W  R/W  R/W  SysResistance  Unsigned int  2  0  65535  -  mΩ
0x5D  R/W  R/W  R/W  MinSysVoltage  Unsigned int  2  0  65535  -  mV
| 0x5E  | R  R  | R   | MPPCurrent         | Signed int  | 2  -32767  | 0  -  | mA  |
| ----- | ----- | --- | ------------------ | ----------- | ---------- | ----- | --- |
| 0x5F  | R  R  | R   | SPPCurrent         | Signed int  | 2  -32767  | 0  -  | mA  |
| 0x60  | R  R  | R   | LiftimeDataBlock1  | Block       | 30  -      | -  -  | -   |
| 0x61  | R  R  | R   | LiftimeDataBlock2  | Block       | 32  -      | -  -  | -   |
| 0x62  | R  R  | R   | LiftimeDataBlock3  | Block       | 12  -      | -  -  | -   |
0x70  R  R/W  R/W  ManufacturerInfo  String  32+1  -  -  -
| 0x71  | R  R  | R   | DAStatus1     | Block  | 14  -  | -  -  | -   |
| ----- | ----- | --- | ------------- | ------ | ------ | ----- | --- |
| 0x72  | R  R  | R   | DAStatus2     | Block  | 12  -  | -  -  | -   |
| 0x73  | R  R  | R   | GaugeStatus1  | Block  | 32  -  | -  -  | -   |
| 0x74  | R  R  | R   | GaugeStatus2  | Block  | 32  -  | -  -  | -   |
| 0x75  | R  R  | R   | GaugeStatus3  | Block  | 32  -  | -  -  | -   |
0x77  -  R/W  R/W  DataFlashSubClassID  Hex  2  0x0000  0xffff  -
0x78  -  R/W  R/W  DataFlashSubClassPage1  Hex  32  -  -  -
0x79  -  R/W  R/W  DataFlashSubClassPage2  Hex  32  -  -  -
0x7A  -  R/W  R/W  DataFlashSubClassPage3  Hex  32  -  -  -
0x7B  -  R/W  R/W  DataFlashSubClassPage4  Hex  32  -  -  -
47

方案用户指南
| Preliminary |                                       SH366006 SBS |     |
| ----------- | -------------------------------------------------- | --- |
|             |                                                    |     |
0x7C  -  R/W  R/W  DataFlashSubClassPage5  Hex  32  -  -  -
0x7D  -  R/W  R/W  DataFlashSubClassPage6  Hex  32  -  -  -
0x7E  -  R/W  R/W  DataFlashSubClassPage7  Hex  32  -  -  -
0x7F  -  R/W  R/W  DataFlashSubClassPage8  Hex  32  -  -  -
表15 扩展SBS 命令
5.12.1 FirmwareUpdateFunction (0x47~0x48)
指令0x47 和 0x48被用作固件升级功能去更新SH366006的固件。每个定义在“SH366006 Communication Specification V3.06”有介绍。
5.12.2 FUVersion (0x49)
该读取命令返回十六进制的FU烧录版本，默认值是0x0003。
5.12.3 StateOfHealth(SOH) (0x4F)
该读取命令返回电池的健康状态。SOH = State-of-Health FCC / DesignCapacity()。State-of-Health FCC 需要用25℃和0.2C放电的标准
条件来计算。
5.12.4 SafetyStatus (0x51)
该块读取命令返回1级保护的状态。
名称  Bit位  说明
| RSVD  15-14  | 保留  |     |
| ------------ | --- | --- |
放电过温保护标志
| OTD  13  | 0 = 正常  |     |
| -------- | ------- | --- |
1 = SH366006放电时处于过温保护状态
充电过温保护标志
| OTC  12  | 0 = 正常  |     |
| -------- | ------- | --- |
1 = SH366006 处于充电过温保护状态
| RSVD  11  | 保留  |     |
| --------- | --- | --- |
AFE 放电短路保护
| SCD  10  | 0 = 正常  |     |
| -------- | ------- | --- |
1 = SH366006 处于放电短路保护状态
| RSVD  9  | 保留  |     |
| -------- | --- | --- |
AFE充电短路保护标志
 0 = 正常
SCC  8
 1 =处于充电短路保护状态
| RSVD  7  | 保留         |     |
| -------- | ---------- | --- |
| AOCD  6  | AFE过载保护标志  |     |
48

方案用户指南
Preliminary SH366006 SBS
0 = 正常
1 = SH366006处于放电过载保护状态
放电过流2保护标志
OCD2 5 0 = 正常
1 = SH366006处于放电过流2保护状态
放电过流1保护标志
OCD1 4 0 = 正常
1 = SH366006处于放电过流1保护状态
充电过流2保护标志
OCC2 3 0 = 正常
1 = SH366006处于充电过流2保护状态
充电过流1保护标志
OCC1 2 0 = 正常
1 = SH366006处于充电过流1保护状态
电芯过压保护标志
COV 1 0 = 正常
1 = SH366006 处于电芯过压保护状态
电芯过压保护标志
CUV 0 0 = 正常
1 = SH366006 处于电芯欠压保护状态
表16 安全状态表
49

方案用户指南
| Preliminary |                                       SH366006 SBS |     |
| ----------- | -------------------------------------------------- | --- |
|             |                                                    |     |
名称  Bit位  说明
| RSVD  31-28  | 保留  |     |
| ------------ | --- | --- |
放电低温保护标志
| UTD  27  | 0 = 正常  |     |
| -------- | ------- | --- |
1 = SH366006 处于放电低温保护状态
充电低温保护标志
| UTC  26  | 0 = 正常  |     |
| -------- | ------- | --- |
1 = SH366006 处于充电低温保护状态
预充过电流保护标志
| OCPC  25  | 0 = 正常  |     |
| --------- | ------- | --- |
1 = SH366006处于预充过电流保护状态
| RSVD  24-18  | 保留  |     |
| ------------ | --- | --- |
AFE监视器标志
| WDF  17  | 0 = 正常  |     |
| -------- | ------- | --- |
1 = SH366006处于AFE监视状态
FET过温标志
| OTF  16  | 0 = 正常  |     |
| -------- | ------- | --- |
1 = SH366006处于FET 过温状态
表16 安全状态表（接上）
50

方案用户指南
Preliminary                                       SH366006 SBS
|     |     |     |     |
| --- | --- | --- | --- |
5.12.5 PFStatus (0x53)
永久性失效状态寄存器说明SH366006的PF来源。
| 名称  | Bit位  | 说明  |     |
| --- | ----- | --- | --- |
保留
| RSVD  | 15~12  |     |     |
| ----- | ------ | --- | --- |
电芯失衡永久失效
| CIM  | 11  0 = 正常  |     |     |
| ---- | ----------- | --- | --- |
1 = SH366006侦测到电芯不平衡永久失效
老弱电池永久性失效
| OWB  | 10  0 = 正常  |     |     |
| ---- | ----------- | --- | --- |
1 = SH366006 侦测到老弱电池永久性失效
保留
| RSVD  | 9-7  |     |     |
| ----- | ---- | --- | --- |
FET安全过温永久性失效
| SOTF  | 6  0 = 正常  |     |     |
| ----- | ---------- | --- | --- |
1 = SH366006 侦测到FET安全过温永久性失效
| RSVD  | 5  保留  |     |     |
| ----- | ------ | --- | --- |
电芯安全过温永久性失效
0 = 正常
| SOTC  | 4   |     |     |
| ----- | --- | --- | --- |
1 = SH366006 侦测到电芯安全过温永久性失效
安全放电过流永久性失效
| SOCD  | 3  0 = 正常  |     |     |
| ----- | ---------- | --- | --- |
1 = SH366006 侦测到安全放电过流永久性失效
安全充电过流永久性失效
| SOCC  | 2  0 = 正常  |     |     |
| ----- | ---------- | --- | --- |
1 = SH366006 侦测到安全充电过流永久性失效
安全过压永久性失效
0 = 正常
| SOV  | 1   |     |     |
| ---- | --- | --- | --- |
1 = SH366006 侦测到安全过压永久性失效
安全低压永久性失效
| SUV  | 0  0 = 正常  |     |     |
| ---- | ---------- | --- | --- |
1 = SH366006 侦测到安全低压永久性失效
表17 永久性失效状态表

51

方案用户指南
| Preliminary |                                       SH366006 SBS |     |
| ----------- | -------------------------------------------------- | --- |
|             |                                                    |     |
| 名称  Bit位    | 说明                                                 |     |
TS4 热敏电阻永久性失效
0 = 正常
| TS4  31  |     |     |
| -------- | --- | --- |
1 = SH366006侦测到TS4 热敏电阻永久性失效
TS3热敏电阻永久性失效
| TS3  30  | 0 = 正常  |     |
| -------- | ------- | --- |
1 = SH366006侦测到 TS3热敏电阻永久性失效
TS2热敏电阻永久性失效
| TS2  29  | 0 = 正常  |     |
| -------- | ------- | --- |
1 = SH366006侦测到 TS2热敏电阻永久性失效
TS1热敏电阻永久性失效
| TS1  28  | 0 = 正常  |     |
| -------- | ------- | --- |
1 = SH366006侦测到 TS1热敏电阻永久性失效
| RSVD  27  | 保留  |     |
| --------- | --- | --- |
Dataflash故障永久性失效
| DFF  26  | 0 = 正常  |     |
| -------- | ------- | --- |
1 = SH366006 侦测到Dataflash故障永久性失效
| RSVD  25  | 保留  |     |
| --------- | --- | --- |
指令Flash校验和失效
| IFC  24  | 0 = 正常  |     |
| -------- | ------- | --- |
1 = SH366006 侦测到指令Flash校验和失效
保留
| RSVD  23  |     |     |
| --------- | --- | --- |
外部输入永久性失效
| PFIN  22  | 0 = 正常  |     |
| --------- | ------- | --- |
1 = SH366006 侦测到外部输入永久性失效
AFE通讯永久性失效
0 = 正常
| AFEC  21  |     |     |
| --------- | --- | --- |
1 = SH366006 侦测到AFE通讯永久性失效
AFE寄存器失效
| AFER  20  | 0 = 正常  |     |
| --------- | ------- | --- |
1 = SH366006 侦测到AFE寄存器失效
化学Fuse失效
| FUSE  19  |     |     |
| --------- | --- | --- |
0 = 正常
52

方案用户指南
| Preliminary |                                       SH366006 SBS |     |
| ----------- | -------------------------------------------------- | --- |
|             |                                                    |     |
1 = SH366006 侦测到化学Fuse失效
保留
| RSVD  18  |     |     |
| --------- | --- | --- |
放电FET失效永久性失效
| DFETF  17  | 0 = 正常  |     |
| ---------- | ------- | --- |
1 = SH366006 侦测到放电FET失效永久性失效
充电FET失效永久性失效
0 = 正常
| CFETF  16  |     |     |
| ---------- | --- | --- |
1 = SH366006 侦测到充电FET失效永久性失效
表17 永久性失效状态表（接上）
53

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |
| ----------- | -------------------------------------------------- | --- | --- |
|             |                                                    |     |     |
5.12.6 OperationStatus (0x54)
返回当前的SH366006运行状态。
| Name  | Bits   | Description  |     |
| ----- | ------ | ------------ | --- |
全访问模式
0 =全访问模式
| FAS  | 15  |     |     |
| ---- | --- | --- | --- |
1 = 非全访问模式
加密模式
| SS  | 14  0 = 非加密模式  |     |     |
| --- | -------------- | --- | --- |
1 = 加密模式
永久性失效
| PF  | 13  0 = 正常  |     |     |
| --- | ----------- | --- | --- |
1 = SH366006处于永久性失效状态
指令关闭进行中
0 = 无效
| SDM  | 12  |     |     |
| ---- | --- | --- | --- |
1 = 有效
| RSVD  | 11-9  保留  |     |     |
| ----- | --------- | --- | --- |
过程中电芯低压关闭
| SDV  | 8  0 = 无效  |     |     |
| ---- | ---------- | --- | --- |
1 = 有效
唤醒模式
| WAKE  | 7  0 = 不在唤醒模式  |     |     |
| ----- | -------------- | --- | --- |
1= 在唤醒模式
Fuse状态
| FUSE  | 6  0 = 不处于熔断进程  |     |     |
| ----- | --------------- | --- | --- |
1= 处于熔断进程中
放电故障
| XDSG  | 5  0 = 正常  |     |     |
| ----- | ---------- | --- | --- |
1 = 放电故障
充电故障
| XCHG  | 4  0 = 正常  |     |     |
| ----- | ---------- | --- | --- |
1 = 充电故障
预充FET 控制
| PCHG  | 3   |     |     |
| ----- | --- | --- | --- |
0 = 关闭预充FET
54

方案用户指南
| Preliminary |                                       SH366006 SBS |     |
| ----------- | -------------------------------------------------- | --- |
|             |                                                    |     |
1 =打开预充FET
充电FET控制
0 = 关闭充电FET
| CHG  | 2   |     |
| ---- | --- | --- |
1 = 打开充电FET
放电FET控制
| DSG  | 1  0 = 关闭放电FET   |     |
| ---- | ---------------- | --- |
1 = 打开放电FET
接入系统
| PRES  | 0  0 =电池没接入系统  |     |
| ----- | -------------- | --- |
1 =电池接入系统
表18运行状态表
55

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |
| ----------- | -------------------------------------------------- | --- | --- |
|             |                                                    |     |     |
5.12.7 ChargingStatus (0x55)
返回ChargingStatus()和温度范围的标志。
| 名称    | Bit位   | 说明  |     |
| ----- | ------ | --- | --- |
| RSVD  | 23-20  | 保留  |     |
电芯平衡
| CB  | 19  | 0 = 正常  |     |
| --- | --- | ------- | --- |
1 = 电芯正在平衡
充电损耗补偿
| CCC  | 18  | 0 = 正常  |     |
| ---- | --- | ------- | --- |
1 = 进入充电损耗补偿功能
| RSVD  | 17-15  | 保留  |     |
| ----- | ------ | --- | --- |
涓流充电
0 = 退出涓流充电
| MCHG  | 14  |     |     |
| ----- | --- | --- | --- |
1 =涓流充电
充电暂缓
| CHGSU  | 13  | 0 = 正常  |     |
| ------ | --- | ------- | --- |
1 =充电暂缓
充电抑制
| CHGIN  | 12  | 0 = 正常  |     |
| ------ | --- | ------- | --- |
1 =充电抑制
高电压区间
0 = 无效
| HV  | 11  |     |     |
| --- | --- | --- | --- |
1 = 有效
中电压区间
| MV  | 10  | 0 = 无效  |     |
| --- | --- | ------- | --- |
1 = 有效
低电压区间
| LV  | 9   | 0 = 无效  |     |
| --- | --- | ------- | --- |
1 = 有效
预充电压区间
| PV  | 8   | 0 = 无效  |     |
| --- | --- | ------- | --- |
1 = 有效
| RSVD  | 7   | 保留  |     |
| ----- | --- | --- | --- |
56

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |
| ----------- | -------------------------------------------------- | --- | --- |
|             |                                                    |     |     |
过温区间
| OT  | 6   | 0 = 无效  |     |
| --- | --- | ------- | --- |
1= 有效
高温区间
0 = 无效
| HT  | 5   |     |     |
| --- | --- | --- | --- |
1 = 有效
标准温度区间（高）
| STH  | 4   | 0 = 无效  |     |
| ---- | --- | ------- | --- |
1 = 有效
推荐温度区间
| RT  | 3   | 0 = 无效  |     |
| --- | --- | ------- | --- |
1 = 有效
标准温度区间（低）
| STL  | 2   | 0 = 无效  |     |
| ---- | --- | ------- | --- |
1 = 有效
低温区间
0 = 无效
| LT  | 1   |     |     |
| --- | --- | --- | --- |
1 = 有效
欠温区间
| UT  | 0   | 0 = 无效  |     |
| --- | --- | ------- | --- |
1 = 有效
表19充电状态和温度范围表
5.12.8 ManufacturingStatus (0x57)
返回SH366006的ManufacturingStatus()标志位
| 名称    | Bit位  | 说明  |     |
| ----- | ----- | --- | --- |
| RSVD  | 15-9  | 保留  |     |
熔断Fuse 功能
0 = 禁用
| FUSE_EN  | 8   |     |     |
| -------- | --- | --- | --- |
1 = 使能
保留
| RSVD  | 7   |     |     |
| ----- | --- | --- | --- |
永久性失效
| PF_EN  | 6   |     |     |
| ------ | --- | --- | --- |
0 = 禁用
57

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |
| ----------- | -------------------------------------------------- | --- | --- |
|             |                                                    |     |     |
1 = 使能
Lifetime数据收集功能
0 = 禁用
| LF_EN  | 5   |     |     |
| ------ | --- | --- | --- |
1 = 使能
MOS FET控制功能
| FET_EN  | 4  0 = 禁用  |     |     |
| ------- | ---------- | --- | --- |
1 = 使能
保留
| RSVD  | 3   |     |     |
| ----- | --- | --- | --- |
放电MOSFET测试标志位
0 = 无效
| DSG_T  | 2   |     |     |
| ------ | --- | --- | --- |
1 = 有效
充电MOSFET测试标志位
| CHG_T  | 1  0 = 无效  |     |     |
| ------ | ---------- | --- | --- |
1 = 有效
预充电MOSFET测试标志位
| PCHG_T  | 0  0 = 无效  |     |     |
| ------- | ---------- | --- | --- |
1 = 有效
表20生产状态表
5.12.9 AFEData (0x58)
返回SH366006模拟前端的状态。
| 名称    | Bit位       | 说明  |     |
| ----- | ---------- | --- | --- |
| RSVD  | 11  字符串长度  |     |     |
10  模拟前端失效次数低字节
SH366006
模拟前端失效计数高字节
9
8  0
模拟前端 放电短路阈值
7
6  模拟前端充电短路阈值
5  模拟前端放电过载时间阈值
AFE Data
4  模拟前端 放电过载保护阈值
3  0
2  模拟前端 功能寄存器值
1  模拟前端 输出控制寄存器值
58

方案用户指南
Preliminary SH366006 SBS
0 模拟前端 状态寄存器值
表21 模拟前端数据表
5.12.10 MaxPeakPower (0x59)
该命令将计算并返回电池组的最大瞬时峰值输出功率，以 cW 为单位，在给定负载所需的最小电压和外部电阻的情况下，峰值可
持续10ms。MaxPeakPower值预期为负，并且必须至少每秒更新一次。
5.12.11 SusPeakPower (0x5a)
该命令将计算并返回电池组的可持续峰值输出功率，以 cW 为单位，在给定负载所需的最小电压和外部电阻的情况下，峰值可持
续10s。MaxPeakPower值预期为负，并且必须至少每秒更新一次。
5.12.12 PackResistance (0x5b)
这个参数报告除了电芯的总电阻值单位是 mOhm，以考虑该阻抗是由电芯互连、测电流电阻、FET、保险丝、连接器和其他内阻
组成了电芯与电池组输出之间的内阻。电芯内阻不包含在内。正常运转期间写入此值PackResistance不会发生改变，此值通常由电池组
制造商决定，并在电池组制造时就已设定。
5.12.13 SysResistance (0x5c)
这个参数写入总阻抗到 SH36006,单位是 mOhm，以考虑该阻抗是由端口阻抗、线阻、电流检测电阻、FET、和其他主板的寄生电
阻。SysResistance在移除或插入电池组时初始化为默认值。写入参数将覆盖默认值。
5.12.14 MinSysVoltage (0x5d)
此功能是将所需的最小系统输入电压的值写入SH366006,单位是mV。如果输入电压在这个水平，系统正常工作。MinSysVoltage初
始化为默认值。写入参数将覆盖默认值。
5.12.15 MPPCurrent (0x5e)
这个读取字的功能将计算并返回电池组的最大瞬时峰值电流，以 mA 为单位，在负载所需的最小电压和外部电阻的情况下，峰值
可持续10ms。MPPCurrent值预期为负，并且必须至少每秒更新一次。
5.12.16 SPPCurrent (0x5f)
这个读取字的功能将计算并返回电池组的持续电流，以 mA 为单位，在给定外部电阻和负载所需的最小电压的情况下，最大瞬时
峰值电流可达10ms。SPPCurrent值应该是负数，并且必须至少每秒钟更新一次。
59

方案用户指南
|     | Preliminary |                                       SH366006 SBS |     |     |
| --- | ----------- | -------------------------------------------------- | --- | --- |
|     |             |                                                    |     |     |
5.12.17 LifetimeDataBlock1 (0x60)
该命令返回第一个Lifetime数据块的值，格式如下:
aaAAbbBBccCCddDDeeEEffFFggGGhhHHiiIIjjJJkkKKllLLmmMMNNOOPPQQ.
| 值   |     |     | 说明  | 单位  |
| --- | --- | --- | --- | --- |
Cell1 最高电压
| AAaa  |            |     |     | mV  |
| ----- | ---------- | --- | --- | --- |
| BBbb  | Cell2最高电压  |     |     | mV  |
| CCcc  | Cell3最高电压  |     |     | mV  |
Cell4最高电压e
| DDdd  |             |     |     | mV  |
| ----- | ----------- | --- | --- | --- |
| EEee  | Cell1 最低电压  |     |     | mV  |
| FFff  | Cell2最低电压   |     |     | mV  |
| GGgg  | Cell3最低电压   |     |     | mV  |
| HHhh  | Cell4最低电压   |     |     | mV  |
| IIii  | 最大电芯压差      |     |     | mV  |
| JJjj  | 最大充电电流      |     |     | mA  |
| KKkk  | 最大放电电流      |     |     | mA  |
最大平均放电电流
| LLll  |           |     |     | mA  |
| ----- | --------- | --- | --- | --- |
| MMmm  | 最大平均放电功率  |     |     | cW  |
| NN    | 最高电芯温度    |     |     | ℃   |
最低电芯温度
| OO  |          |     |     | ℃   |
| --- | -------- | --- | --- | --- |
| PP  | 最大电芯温差   |     |     | ℃   |
| QQ  | 最高FET温度  |     |     | ℃   |
表22 Lifetime数据块1

60

方案用户指南
|     | Preliminary |                                       SH366006 SBS |     |     |
| --- | ----------- | -------------------------------------------------- | --- | --- |
|     |             |                                                    |     |     |
5.12.18 LifetimeDataBlock2 (0x61)
该命令返回第二个Lifetime数据块的值，格式如下:
aaAAbbBBccCCddDDeeEEffFFggGGhhHHiiIIjjJJkkKKllLLmmMMnnNNooOOppPP.
| 值     |           |     | 说明  | 单位  |
| ----- | --------- | --- | --- | --- |
| AAaa  | COV 发生次数  |     |     | -   |
最后一次发生的COV
| BBbb  |              |     |     | -   |
| ----- | ------------ | --- | --- | --- |
| CCcc  | CUV 发生次数     |     |     | -   |
| DDdd  | 最后一次发生的CUV   |     |     | -   |
| EEee  | OCD1发生次数     |     |     | -   |
| FFff  | 最后一次发生的OCD1  |     |     | -   |
| GGgg  | OCD2发生次数     |     |     | -   |
| HHhh  | 最后一次发生的OCD2  |     |     | -   |
| IIii  | OCC1发生次数     |     |     | -   |
| JJjj  | 最后一次发生的OCC1  |     |     | -   |
| KKkk  | OCC2发生次数     |     |     | -   |
| LLll  | 最后一次发生的OCC2  |     |     | -   |
AOCD发生次数
| MMmm  |              |     |     | -   |
| ----- | ------------ | --- | --- | --- |
| NNnn  | 最后一次发生的AOCD  |     |     | -   |
| OOoo  | SCD发生次数      |     |     | -   |
最后一次发生的SCD
| PPpp  |     |     |     | -   |
| ----- | --- | --- | --- | --- |
表23 Lifetime数据块2
61

方案用户指南
|     | Preliminary |                                       SH366006 SBS |     |     |
| --- | ----------- | -------------------------------------------------- | --- | --- |
|     |             |                                                    |     |     |
5.12.19 LifetimeDataBlock3 (0x62)
该命令返回第三个Lifetime数据块的值，格式如下:
AaAAbbBBccCCddDDeeEEffFFggGGhhHHIIJJkkKK.
| 值   |     |     | 说明  | 单位  |
| --- | --- | --- | --- | --- |
SCC发生次数
| AAaa  |             |     |     | -   |
| ----- | ----------- | --- | --- | --- |
| BBbb  | 最后一次发生的SCC  |     |     | -   |
| CCcc  | OTC发生次数     |     |     | -   |
| DDdd  | 最后一次发生的OTC  |     |     | -   |
| EEee  | OTD发生次数     |     |     | -   |
| FFff  | 最后一次发生的OTD  |     |     | -   |
| GGgg  | OTF发生次数     |     |     | -   |
| HHhh  | 最后一次发生的OTF  |     |     | -   |
| II    | 局部重置次数      |     |     | -   |
| JJ    | 完全重置次数      |     |     | -   |
| KKkk  | WDT重置次数     |     |     | -   |
表24 Lifetime数据块3
5.12.20 ManufacturerInfo (0x70)
该数据块命令返回制造商信息。
5.12.21 DAStatus1 (0x71)
| 该命令返回 | 16 字节的数据， | 包含电芯电压，电池包 | 电压，平均电压，电流，平均电流。格式如下:  |     |
| ----- | --------- | ---------- | ---------------------- | --- |
aaAAbbBBccCCddDDeeEEffFFggGG
| 值     |         |     | 说明  | 单位  |
| ----- | ------- | --- | --- | --- |
| AAaa  | 电芯1 电压  |     |     | mV  |
| BBbb  | 电芯2 电压  |     |     | mV  |
| CCcc  | 电芯3 电压  |     |     | mV  |
| DDdd  | 电芯4 电压  |     |     | mV  |
| EEee  | 电池包电压   |     |     | mV  |
| FFff  | 功率      |     |     | cW  |
| GGgg  | 平均功率    |     |     | cW  |
表25 DA 状态表1

62

方案用户指南
|     | Preliminary |                                       SH366006 SBS |     |     |
| --- | ----------- | -------------------------------------------------- | --- | --- |
|     |             |                                                    |     |     |
5.12.22 DAStatus2 (0x72)
该命令返回12字节的数据包含TS1, TS2, TS3, TS4, 电芯温度，MOS温度。格式如下:
 aaAAbbBBccCCddDDeeEEffFF
| 值     |         |     | 说明  | 单位     |
| ----- | ------- | --- | --- | ------ |
| AAaa  | TS1 温度  |     |     | 0.1°K  |
TS2 温度
| BBbb  |         |     |     | 0.1°K  |
| ----- | ------- | --- | --- | ------ |
| CCcc  | TS3 温度  |     |     | 0.1°K  |
| DDdd  | TS4 温度  |     |     | 0.1°K  |
| EEee  | 电芯温度    |     |     | 0.1°K  |
| FFff  | FET 温度  |     |     | 0.1°K  |
表26 DA 状态表2
5.12.23 GaugeStatus1 (0x73)
该指令在ManufacturerBlockAccess()或ManufacturerData()返回32个字节Fusion Gauge算法Rootfinding相关信息，用于算法分析。
格式为: aaAAbbBBccCCddDDeeEEffFFggGGhhHHiiIIjjJJkkKKllLLmmMMnnNNooOOppPP。
| 值     |                                                     |     | 说明  | 单位  |
| ----- | --------------------------------------------------- | --- | --- | --- |
| AAaa  | GaugeUpdatelndex. Fusion Gauge算法Rootfinding仿真计算点    |     |     | -   |
| BBbb  | GaugeUpdateStatus. Fusion Gauge算法Rootfinding仿真计算状态  |     |     | -   |
| CCcc  | ThermalT. Fusion Gauge算法Rootfinding仿真计算所用的温度值       |     |     | ℃   |
DDdd  RootfindingLoad. Fusion Gauge算法Rootfinding仿真计算所用的负载  mA
EEee  CellModelRatio[0]. Fusion Gauge算法Rootfinding仿真计算所用的Cell1的模型比例因子  -
FFff  CellModelRatio[1]. Fusion Gauge算法Rootfinding仿真计算所用的Cell2的模型比例因子  -
GGgg  CellModelRatio[2]. Fusion Gauge算法Rootfinding仿真计算所用的Cell3 的模型比例因子  -
CellModelRatio[3]. Fusion Gauge算法Rootfinding仿真计算所用的Cell4的模型比例因子
| HHhh  |                                   |     |     | -   |
| ----- | --------------------------------- | --- | --- | --- |
| IIii  | CellSOCEOC[0]. Cell1充电结束时的电荷化学状态  |     |     | -   |
| JJjj  | CellSOCEOC[1]. Cell2充电结束时的电荷化学状态  |     |     | -   |
| KKkk  | CellSOCEOC[2]. Cell3充电结束时的电荷化学状态  |     |     | -   |
| LLll  | CellSOCEOC[3]. Cell4充电结束时的电荷化学状态  |     |     | -   |
| MMmm  | CellSOCEOD[0]. Cell1放电结束时的电荷化学状态  |     |     | -   |
| NNnn  | CellSOCEOD[1]. Cell2放电结束时的电荷化学状态  |     |     | -   |
| OOoo  | CellSOCEOD[2]. Cell3放电结束时的电荷化学状态  |     |     | -   |
| PPpp  | CellSOCEOD[3]. Cell4放电结束时的电荷化学状态  |     |     | -   |
表27 Gauge Status  表1
63

方案用户指南
|     | Preliminary |                                       SH366006 SBS |     |     |
| --- | ----------- | -------------------------------------------------- | --- | --- |
|     |             |                                                    |     |     |
5.12.24 GaugeStatus2 (0x74)
该指令在ManufacturerBlockAccess()或ManufacturerData()返回32个字节Fusion Gauge算法相关的秒处理信息，用于算法分析。
格式为: aaAAbbBBccCCddDDeeEEffFFggGGhhHHiiIIjjJJkkKKllLLmmMMnnNNooOOppPP。
| 值     |     |     | 说明  | 单位  |
| ----- | --- | --- | --- | --- |
| AAaa  | 保留  |     |     | -   |
保留
| BBbb  |                                            |     |     | -     |
| ----- | ------------------------------------------ | --- | --- | ----- |
| CCcc  | HighRunTime，Fusion Gauge运行时间，以小时为单位的高整型数据  |     |     | -     |
| DDdd  | RunTime，Fusion Gauge运行时间，以秒为单位的低整型数据       |     |     | hour  |
| EEee  | PassedCharge，统计充入或者流程电池组的电荷量               |     |     | Sec   |
| FFff  | PassedEnergy，统计充入或者流程电池组的能量                |     |     | mAh   |
| GGgg  | Qstart，开始时的电量                              |     |     | cWh   |
| HHhh  | Estart，开始时的能量                              |     |     | mAh   |
| IIii  | CellSOC0[0]，Cell 1在充分静置时的电荷化学状态            |     |     | cWh   |
| JJjj  | CellSOC0[1]，Cell 2在充分静置时的电荷化学状态            |     |     | -     |
| KKkk  | CellSOC0[2]，Cell 4在充分静置时的电荷化学状态            |     |     | -     |
| LLll  | CellSOC0[3]，Cell 4在充分静置时的电荷化学状态            |     |     | -     |
LastRC，RC硬件寄存器的上一次值
| MMmm  |                       |     |     | -   |
| ----- | --------------------- | --- | --- | --- |
| NNnn  | RCOffset，RC硬件寄存器的偏移值  |     |     | -   |
| OOoo  | 保留                    |     |     | -   |
保留
| PPpp  |     |     |     | -   |
| ----- | --- | --- | --- | --- |
表28 Gauge Status 2 表
5.12.25 GaugeStatus3 (0x75)
该指令在ManufacturerBlockAccess()或ManufacturerData()返回32个字节Fusion Gauge算法相关的模型信息，用于算法分析。
格式为: aaAAbbBBccCCddDDEEFFggGGhhHHiiIIjjJJkkKKllLLmmMMnnNNooOOPPQQRRSS.
| 值     |                             |     | 说明  | 单位   |
| ----- | --------------------------- | --- | --- | ---- |
| AAaa  | Qmax 0. Cell 1的Qmax         |     |     | mAh  |
| BBbb  | Qmax 1. Cell 2的Qmax         |     |     | mAh  |
| CCcc  | Qmax 2. Cell 3 的Qmax        |     |     | mAh  |
| DDdd  | Qmax 3. Cell 4 的Qmax        |     |     | mAh  |
| EE    | FGStatus. Fusion Gauge更新状态  |     |     | -    |
| FF    | FilterFlag. 剩余容量计算的滤波标志     |     |     | -    |
| GGgg  | FilterTime. 剩余容量计算的滤波时间     |     |     | Sec  |
64

方案用户指南
|       | Preliminary                               |                                       SH366006 SBS |     |
| ----- | ----------------------------------------- | -------------------------------------------------- | --- |
|       |                                           |                                                    |     |
| HHhh  | QmaxCycleCount. 记录Qmax更新时的对应的CycleCount值  |                                                    | -   |
| IIii  | CellVitEOC[0]. 有效充电终止时Cell 1的电压           |                                                    | mV  |
| JJjj  | CellVitEOC[1]. 有效充电终止时Cell 2的电压           |                                                    | mV  |
| KKkk  | CellVitEOC[2]. 有效充电终止时Cell 3的电压           |                                                    | mV  |
| LLll  | CellVitEOC[3]. 有效充电终止时Cell 4的电压           |                                                    | mV  |
| MMmm  | CURatEOC. 有效充电终止时电流                       |                                                    | mA  |
| NNnn  | AVILR. 上次运行的平均电流                          |                                                    | mA  |
AVPLR. 上次运行的平均功率
| OOoo  |                                 |     | cW  |
| ----- | ------------------------------- | --- | --- |
| PP    | CellModelFlag[0]. Cell 1算法模型标志  |     | -   |
| QQ    | CellModelFlag[1]. Cell 2算法模型标志  |     | -   |
| RR    | CellModelFlag[2]. Cell 3算法模型标志  |     | -   |
| SS    | CellModelFlag[3]. Cell 4算法模型标志  |     | -   |
表29 Gauge Status 3 表
5.12.26 DataFlashSubClassID (0x77)
该指令写入DataFlash的子类号，配合后续指令(0x78..0x7F)读取DataFlash。
5.12.27 DataFlashSubClassPage1..8(0x78..0x7F)
该指令读/写DataFlash子类的连续32字节的数据，配合DataFlashSubClassID完成读/写DataFlash的操作。DataFlashSubClassPage1表示
子类的0-31字节，DataFlashSubClassPage2表示子类的32-63字节，以此类推。
65

方案用户指南
|     | Preliminary |     |                                       SH366006 SBS |     |     |     |     |     |
| --- | ----------- | --- | -------------------------------------------------- | --- | --- | --- | --- | --- |
|     |             |     |                                                    |     |     |     |     |     |
5.13 SMBus时序
SBData v1.1支持如下四种通讯格式：双字节数据写操作，双字节数据读操作，块数据写操作，块数据读操作。
Write Word
S Batt e r y  A d d ress 0 A Command Code A Data Byte Low A Data Byte High A PEC A P
| 0 0 0 1 0 1 1 |     |     |     |     |     |     |     |     |
| ------------- | --- | --- | --- | --- | --- | --- | --- | --- |
Read Word
| S Battery Address | 0 A | Command Code   | A S   | Battery Address | 1 A |     |     |     |
| ----------------- | --- | -------------- | ----- | --------------- | --- | --- | --- | --- |
| 0001011           |     |                |       | 0001011         |     |     |     |     |
| Data Byte Low     | A   | Data Byte High | A PEC |                 | P   |     |     |     |
A
Block Write
Battery Address
| S   | 0 A | Command Code | A   |     |     |     |     |     |
| --- | --- | ------------ | --- | --- | --- | --- | --- | --- |
0001011
Byte Count=N A Data Byte 1 A Data Byte 2 A ............ Data Byte N A PEC A P
Block Read
| S Battery Address | 0 A |              | A S | Battery Address | 1 A |     |     |     |
| ----------------- | --- | ------------ | --- | --------------- | --- | --- | --- | --- |
| 0001011           |     | Command Code |     | 0001011         |     |     |     |     |
|                   | A   |              | A   | A               |     | A   | P   |     |
Byte Count=N Data Byte 1 Data Byte 2 ............ Data Byte N PEC A

图10 SMBus 通讯示意图
66

方案用户指南
Preliminary SH366006 SBS
6. Data Flash
该部分为DataFlash操作说明，包括DataFlash写、读操作，各个参数具体定义等。
6.1 访问 Data Flash
SH366006 在电池包电压高于Flash Update OK Voltage或充电器电压大于Charger Present时，允许进行DataFlash更新。在发生二级
保护即PFStatus置位的情况下，禁止修改DataFlash参数。
SH366006处于不同的加密模式时，DataFlash访问权限不同：
加密模式 DataFlash权限
全访问(Full Access) 读/写
解密(Unsealed) 读/写
加密(Sealed) 禁止操作
表30 DataFlash 访问权限
SH366006通过子类号访问 DataFlash，所有参数具有唯一的子类编号和偏移量。通过 DataFlashSubClassID确定子类序号，再通过
DataFlashSubClassPage1-8对具体的参数进行操作。每个子类不超过256个数据，读写操作的长度不超过32字节。
读取DataFlash
在进行SH366006参数读操作时，上位机需要提供子类序号、子类长度、变量偏移量。以读取FC Clear%为例，该参数对应子类为
充电管理(十进制数36)，偏移量为5，字长为1，子类长度为6字节。
Step1: 写子类序号给SH366006
– SMB Slave Address (0x16)
– SMB CMD 0x77 with 0x0024 (Decimal 36) as data
Step2: 读子类内容
– SMB Slave Address (0x16)
– SMB CMD 0x78 Receive 1(子类长度为6) + 6 Bytes Data from SH366006
Step3: 在读取的数据中，其中第一数据是子类长度6，读取偏移量为5+1(子类长度)的一个字节，即为FC Clear%。
DataFlash写操作
在进行SH366006参数写操作时，上位机需要提供子类序号、子类长度、变量偏移量。
以修改Device Name为例，该参数对应子类为SBS配置(十进制数48)，偏移量为52，字长为20，子类长度为73字节。
Step1: 写子类序号给SH366006
– SMB Slave Address (0x16)
– SMB CMD 0x77 with 0x0030 (Decimal 48) as data
Step2: 读子类内容
– SMB Slave Address (0x16)
– SMB CMD 0x79 Receive 1(string length=31) + 31 Bytes Data from SH366006
Step3: 在读取的数据中，修改偏移量52 - 72(注意偏移量中包含字符串长度)的内容，即为Device Name。
Step4: 写子类序号给SH366006
67

方案用户指南
Preliminary SH366006 SBS
– SMB Slave Address (0x16)
– SMB CMD 0x77 with 0x0030 (Decimal 48) as data
Step5: 写子类内容到SH366006
– SMB Slave Address (0x16)
– SMB CMD 0x78 Write the original data.
– SMB CMD 0x79 Write 1(string length=31) + 31 Bytes Data (including the offset 52 -72 data) to SH366006.
于是Device Name修改成功
68

方案用户指南
Preliminary SH366006 SBS
6.2 一级保护参数
SH366006 提供电压、电流、温度等一级保护功能。
6.2.1 电压保护(Subclass 0)
LT COV Threshold (Offset 0): 低温过压保护阈值
LT COV Recovery (Offset 2): 低温过压恢复阈值
STL COV Threshold (Offset 4): 标准温度（低）过压保护阈值
STL COV Recovery (Offset 6): 标准温度（低）过压恢复阈值
RT COV Threshold (Offset 8): 推荐温度过压保护阈值
RT COV Recovery (Offset 10): 推荐温度过压恢复阈值
STH COV Threshold (Offset 12): 标准温度（高）过压保护阈值
STH COV Recovery (Offset 14): 标准温度（高）过压恢复阈值
HT COV Threshold (Offset 16): 高温过压保护阈值
HT COV Recovery (Offset 18): 高温过压恢复阈值
COV Time (Offset 20): 过压保护时间阈值
CUV Threshold (Offset 21): 欠压保护阈值
CUV Time (Offset 23): 欠压保护时间阈值
CUV Recovery (Offset 24): 欠压恢复阈值
6.2.2 电流保护(Subclass 1)
OCC1 Threshold (Offset 0): 充电过流1保护阈值
OCC1 Time (Offset 2): 充电过流1保护时间阈值
OCC2 Thresholde (Offset 3): 充电过流2保护阈值
OCC2 Time (Offset 5): 充电过流2保护时间阈值
OCC Recovery (Offset 6): 充电过流保护恢复阈值
OCC Recovery Time (Offset 8): 充电过流保护恢复时间阈值
OCD1 Threshold (Offset 9): 放电过流1保护阈值
OCD1 Time (Offset 11): 放电过流1保护时间阈值
OCD2 Threshold (Offset 12): 放电过流2保护阈值
OCD2 Time (Offset 14): 放电过流2保护阈值
OCD Recovery (Offset 15): 放电过流保护恢复阈值
OCD Recovery Time (Offset 17): 放电过流保护恢复时间阈值
69

方案用户指南
Preliminary SH366006 SBS
AFE OC Dsg (Offset 18): AFE 放电过载阈值
AFE Overcurrent Dsg 设置AFE放电过载阈值
名称 Bit位 说明(OperationCfgC[RSNS] = 0)
放电过载阈值
00000: 0.050V 00001: 0.055V 00010: 0.060V 00011: 0.065V
00100: 0.070V 00101: 0.075V 00110: 0.080V 00111: 0.085V
01000: 0.090V 01001: 0.095V 01010: 0.100V 01011: 0.105V
AFE OLV 4-0 01100: 0.110V 01101: 0.115V 01110: 0.120V 01111: 0.125V
10000: 0.130V 10001: 0.135V 10010: 0.140V 10011: 0.145V
10100: 0.150V 10101: 0.155V 10110: 0.160V 10111: 0.165V
11000: 0.170V 11001: 0.175V 11010: 0.180V 11011: 0.185V
11100: 0.190V 11101: 0.195V 11110: 0.200V 11111: 0.205V
表31 AFE OLV 寄存器
名称 Bit位 说明(OperationCfgC[RSNS] = 1)
放电过载阈值
00000: 0.025V 00001: 0.0275V 00010: 0.030V 00011: 0.0325V
00100: 0.035V 00101: 0.0375V 00110: 0.040V 00111: 0.0425V
01000: 0.045V 01001: 0.0475V 01010: 0.050V 01011: 0.0525V
AFE OLV 4-0 01100: 0.055V 01101: 0.0575V 01110: 0.060V 01111: 0.0625V
10000: 0.065V 10001: 0.0675V 10010: 0.070V 10011: 0.0725V
10100: 0.075V 10101: 0.0775V 10110: 0.080V 10111: 0.0825V
11000: 0.085V 11001: 0.0875V 11010: 0.090V 11011: 0.0925V
11100: 0.095V 11101: 0.0975V 11110: 0.100V 11111: 0.1025V
表31 AFE OLV 寄存器(接上)
AFE OC Dsg Time (Offset 19): AFE放电过载延时阈值
AFE Overcurrent Dsg设置AFE放电过载延时阈值
名称 Bit位 说明
放电过载延时
0000: 1ms 0001: 3ms 0010: 5ms 0011: 7ms
AFE OLT 3-0 0100: 9ms 0101: 11ms 0110: 13ms 0111: 15ms
1000: 17ms 1001: 19ms 1010: 21ms 1011: 23ms
1100: 25ms 1101: 27ms 1110: 29ms 1111: 31ms
表32 AFE OLT 寄存器
70

方案用户指南
Preliminary SH366006 SBS
AFE SC Chg Cfg (Offset 20): AFE 充电短路配置
AFE Short-Circuit Chg设置AFE充电短路阈值和延时
名称 Bit位 说明(OperationCfgC[RSNS] = 0)
充电短路延时
0000: 0μs 0001: 61μs 0010: 122μs 0011: 183μs
7-4 0100: 244μs 0101305μs 0110: 366μs 0111: 427μs
1000: 488μs 1001: 549μs 1010: 610μs 1011: 671μs
1100: 732μs 1101: 791μs 1110: 854μs 1111: 915μs
AFE SCC
充电短路阈值
0000: 0.100V 0001: 0.125V 0010: 0.150V 0011: 0.175V
3-0 0100: 0.200V 0101: 0.225V 0110: 0.250V 0111: 0.275V
1000: 0.300V 1001: 0.325V 1010: 0.350V 1011: 0.375V
1100: 0.400V 1101: 0.425V 1110: 0.450V 1111: 0.475V
表33 AFE SCC 寄存器
名称 Bit位 说明(OperationCfgC[RSNS] = 1)
充电短路延时
0000: 0μs 0001: 61μs 0010: 122μs 0011: 183μs
7-4 0100: 244μs 0101305μs 0110: 366μs 0111: 427μs
1000: 488μs 1001: 549μs 1010: 610μs 1011: 671μs
1100: 732μs 1101: 791μs 1110: 854μs 1111: 915μs
AFE SCC
充电短路阈值
0000: 0.050V 0001: 0.0625V 0010: 0.075V 0011: 0.0875V
3-0 0100: 0.100V 0101: 0.1125V 0110: 0.125V 0111: 0.1375V
1000: 0.150V 1001: 0.1625V 1010: 0.175V 1011: 0.1875V
1100: 0.200V 1101: 0.2125V 1110: 0.225V 1111: 0.2375V
表33 AFE SCC 寄存器(接上)
71

方案用户指南
Preliminary SH366006 SBS
FE SC Dsg Cfg (Offset 21): AFE 放电短路配置
AFE Short-Circuit Discharge Cfg设置AFE 放电短路阈值和延时。
名称 Bit位 说明(OperationCfgC[RSNS] = 0)
放电短路延时
0000: 0μs 0001: 61μs 0010: 122μs 0011: 183μs
7-4 0100: 244μs 0101305μs 0110: 366μs 0111: 427μs
1000: 488μs 1001: 549μs 1010: 610μs 1011: 671μs
1100: 732μs 1101: 791μs 1110: 854μs 1111: 915μs
AFE SCD
放电短路阈值
0000: 0.100V 0001: 0.125V 0010: 0.150V 0011: 0.175V
3-0 0100: 0.200V 0101: 0.225V 0110: 0.250V 0111: 0.275V
1000: 0.300V 1001: 0.325V 1010: 0.350V 1011: 0.375V
1100: 0.400V 1101: 0.425V 1110: 0.450V 1111: 0.475V
表34 AFE SCD 寄存器
名称 Bit位 说明(OperationCfgC[RSNS] = 1)
放电短路延时
0000: 0μs 0001: 61μs 0010: 122μs 0011: 183μs
7-4 0100: 244μs 0101305μs 0110: 366μs 0111: 427μs
1000: 488μs 1001: 549μs 1010: 610μs 1011: 671μs
1100: 732μs 1101: 791μs 1110: 854μs 1111: 915μs
AFE SCD
放电短路阈值
0000: 0.050V 0001: 0.0625V 0010: 0.075V 0011: 0.0875V
3-0 0100: 0.100V 0101: 0.1125V 0110: 0.125V 0111: 0.1375V
1000: 0.150V 1001: 0.1625V 1010: 0.175V 1011: 0.1875V
1100: 0.200V 1101: 0.2125V 1110: 0.225V 1111: 0.2375V
表34 AFE SCD 寄存器 (接上)
AOCD RecoveryTime(Offset 22):AFE 放电过载保护恢复时间阈值
SCC RecoveryTime(Offset 23): AFE 充电短路保护恢复时间阈值
SCD RecoveryTime(Offset 24): AFE 放电短路保护恢复时间阈值
6.2.3 温度 (Subclass 2)
Over Temp Chg (Offset 0):充电过温保护阈值
OTC Time (Offset 2):充电过温保护时间阈值
OT Chg Recovery (Offset 3):充电过温保护恢复阈值
Over Temp Dsg (Offset 5):放电过温保护阈值
72

方案用户指南
Preliminary SH366006 SBS
OTD Time (Offset 7):放电过温保护时间阈值
OTD Recovery (Offset 8):放电过温保护恢复阈值
OTF Temp Threshold (Offset 10): FET过温保护阈值
OTF Time (Offset 12): FET过温保护时间阈值
OTF Recovery Temp (Offset 13): FET过温保护恢复阈值
Under Temp Chg (Offset 15):充电欠温保护阈值
UTC Time (Offset 17):充电欠温保护时间阈值
UTC Recovery (Offset 18):充电欠温保护恢复阈值
Under Temp Dsg (Offset 20):放电欠温保护时间阈值
UTD Time (Offset 22):放电欠温保护时间阈值
UTD Recovery (Offset 23):放电欠温保护恢复阈值
6.2.4 预充电 (Subclass 3)
OCPC Threshold (offset 0): 预充过流保护阈值
OCPC Time (offset 2): 预充过流保护时间阈值
OCPC Recovery(offset 3): 预充过流恢复阈值
OCPC Recovery Time (offset 5): 预充过流保护恢复时间
6.3 二级保护
SH366006支持电压，电流，温度，FET失效等一系列二级保护功能。
6.3.1 电压(Subclass 16)
SOV Threshold (Offset 0): 安全过压保护阈值
SOV Time (Offset 2): 安全过压保护时间
SUV Threshold (Offset 3): 安全欠压保护阈值
SUV Time (Offset 5): 安全欠压保护时间阈值
Cell Imbalace Check Voltage (Offset 6): 电芯失衡检查电压阈值
Cell Imbalance Current (Offset 8): 电芯失衡最小电流
Cell Imbalance Fail Voltage (Offset 9): 电芯失衡时间阈值
Battery Rest Time (Offset 12): 电芯失衡电流检测时间
PFIN Detect Time (Offset 14): PFIN检测时间
6.3.2 电流(Subclass 17)
SOC Chg (Offset 0): 安全充电过流保护阈值
SOC Chg Time (Offset 2): 安全充电过流保护时间阈值
SOC Dsg (Offset 3): 安全放电过流阈值
SOC Dsg Time (Offset 5): 安全放电过流时间阈值
6.3.3 温度(Subclass 18)
73

方案用户指南
Preliminary SH366006 SBS
SOT Cell (Offset 0): 安全电芯过温保护阈值
SOT Cell Time (Offset 2): 安全电芯过温保护时间阈值
SOT FET (Offset 3): 安全FET过温阈值
SOT FET Time (Offset 5): 安全FET过温时间阈值
Thermistor Error Time (Offset 6): 热敏电阻失效检测时间
6.3.4 FET 检验 (Subclass 19)
CFET Fail Current (Offset 0): 充电FET失效电流阈值
CFET Fail Time (Offset 2):充电FET失效时间阈值
DFET Fail Current (Offset 3): 放电FET失效电流阈值
DFET Fail Time (Offset 5):放电FET失效时间阈值
6.3.5 AFE 检验 (Subclass 20)
AFE Fail Limit (Offset 0): AFE失效次数阈值
6.3.6 老弱电池 (Subclass 23)
OWB SOH Threshold (offset 0): 老弱电池的 SOH 阈值
OWB Time (offset 1): 老弱电池保护时间阈值
6.3.7化学保险丝(Subclass 24)
FUSE Fail Current (offset 0): 化学保险丝永久失效电流阈值
FUSE Fail Time (offset 2): 化学保险丝保护时间阈值
6.4 充电控制
SH366006的充电控制包含充电抑制，充电暂缓，预充，低温充电，标准温度充电，推荐温度充电，标准温度(低)充电和标准温度（高）
充电，高温充电，充电终止和充电平衡等。
6.4.1充电温度配置(Subclass 34)
注意: DF参数更新这个子类必须以计算机写入全部DataFlash参数的方式。
JT1 (Offset 0): 低温充电的下限
JT2 (Offset 2): 低温充电的上限和标准温度（低）充电的下限
JT5 (Offset 4): 标准温度（低）充电的上限和推荐温度充电的下限
JT6 (Offset 6): 推荐温度充电的上限和标准温度（高）充电的下限
JT3 (Offset 8): 标准温度（高）充电的上限和高温充电的下限
JT4 (Offset 10): 高温充电的上限
Temp Hys (Offset 12): 温度迟滞
LT Chg Voltage (Offset 14): 低温充电电压值
LT Chg Current1 (Offset 16): 低温充电电流1
LT Chg Current2 (Offset 18): 低温充电电流2
74

方案用户指南
Preliminary SH366006 SBS
LT Chg Current3 (Offset 20): 低温充电电流3
STL Chg Voltage (Offset 22): 标准温度（低）充电电压值
STL Chg Current1 (Offset 24): 标准温度（低）充电电流1
STL Chg Current2 (Offset 26): 标准温度（低）充电电流2
STL Chg Current3 (Offset 28): 标准温度（低）充电电流3
RT Chg Voltage (Offset 30): 推荐温度充电电压值
RT Chg Current1 (Offset 32): 推荐温度充电电流1
RT Chg Current2 (Offset 34): 推荐温度充电电流2
RT Chg Current3 (Offset 36): 推荐温度充电电流3
STH Chg Voltage (Offset 38): 标准温度（高）充电电压值
STH Chg Current1 (Offset 40): 标准温度（高）充电电流1
STH Chg Current2 (Offset 42): 标准温度（高）充电电流2
STH Chg Current3 (Offset 44): 标准温度（高）充电电流3
HT Chg Voltage (Offset 46): 高温充电电压值
HT Chg Current1 (Offset 48): 高温充电电流1
HT Chg Current2 (Offset 50): 高温充电电流2
HT Chg Current3 (Offset 52): 高温充电电流3
Pre Chg Current (Offset 54): 预充电流值
M Chg Current (Offset 56): 涓流充电电流值
Pre Chg Start Voltage (Offset 58): 预充开始电压阈值
Cell Voltage Threshold1 (Offset 60): 电芯电压范围阈值1
Cell Voltage Threshold2 (Offset 62): 电芯电压范围阈值2
Cell Voltage Threshold3 (Offset 64): 电芯电压范围阈值3
Cell Voltage Thresh Hys (Offset 66): 电芯电压范围迟滞阈值
LS1 Set Usage Time(offset 68): LS1循环次数阈值
LS2 Set Usage Time(offset 70): LS2循环次数阈值
LS3 Set Usage Time(offset 72): LS3循环次数阈值
LS4 Set Usage Time(offset 74): LS4循环次数阈值
LS1 Set CycleCount(offset 76): LS1循环次数阈值
LS2 Set CycleCount(offset 78): LS2循环次数阈值
LS3 Set CycleCount(offset 80): LS3循环次数阈值
LS4 Set CycleCount(offset 82): LS4循环次数阈值
LS1 Set SOH(offset 84): LS1 SOH阈值
LS2 Set SOH(offset 85): LS2 SOH阈值
LS3 Set SOH(offset 86): LS3 SOH阈值
75

方案用户指南
Preliminary SH366006 SBS
LS4 Set SOH(offset 87): LS4 SOH阈值
CC Degrade Threshold1(offset 88): 在老化模式1 ChargingCurrent()衰减阈值
CC Degrade Threshold2(offset 89): 在老化模式2 ChargingCurrent()衰减阈值
CC Degrade Threshold3(offset 90): 在老化模式3 ChargingCurrent()衰减阈值
CC Degrade Threshold4(offset 91): 在老化模式4 ChargingCurrent()衰减阈值
CV Degrade Threshold1(offset 92): 在老化模式1 ChargingVoltage()衰减阈值
CV Degrade Threshold2(offset 94): 在老化模式2 ChargingVoltage()衰减阈值
CV Degrade Threshold3(offset 96): 在老化模式3 ChargingVoltage()衰减阈值
CV Degrade Threshold4(offset 98): 在老化模式4 ChargingVoltage()衰减阈值
CCC Current Threshold(offset 100): 充电损耗补偿电流阈值
CCC Voltage Threshold(offset 102): 充电损耗补偿电压极限
RSOC Keeping Exit Current (offset 104): 保持RSOC为100%的退出电流
RSOC Keeping Exit Current 2(offset 106): 保持RSOC为100%的退出电流2
RSOC Keeping Exit Time (offset 108):保持RSOC为100%的退出时间
RSOC Keeping Time(offset 109): 保持RSOC等于100%的时间
SM Temperature1(offset 110): 情景模式温度1阈值
SM Temperature2(offset 112): 情景模式温度2阈值
SM1 Time Threshold(offset 114): 情景模式1时间阈值
SM2 Time Threshold(offset 116): 情景模式2时间阈值
SM3 Time Threshold(offset 118): 情景模式3时间阈值
SM1 Voltage Threshold(offset 120): 情景模式1电压阈值
SM2 Voltage Threshold(offset 122): 情景模式2电压阈值
SM3 Voltage Threshold(offset 124): 情景模式3电压阈值
SM1 CV Degrade Threshold(offset 126): 情景模式1中ChargingVoltage()的衰减阈值
SM2 CV Degrade Threshold(offset 127): 情景模式2中ChargingVoltage()的衰减阈值
SM3 CV Degrade Threshold(offset 128): 情景模式3中ChargingVoltage()的衰减阈值
6.4.2 终止状态 (Subclass 36)
Taper Current (Offset 0): 充电终止电流阈值
Taper Voltage (Offset 2): 充电终止电压阈值
TCA Clear % (Offset 4): 清除TCA标志RSOC的阈值
如果RelativeStateOfCharge()低于TCA Clear %，则BatteryStatus()中的[TCA]标志被清除。
FC Clear % (Offset 5): 清除FC标志RSOC的阈值
如果RelativeStateOfCharge()低于FC Clear %，则BatteryStatus()中的[FC]标志被清除。
6.4.3 电芯平衡配置 (Subclass 37)
MinCellDeviation (Offset 0): 最低电芯偏差阈值
76

方案用户指南
Preliminary SH366006 SBS
SH366006支持电芯的充电平衡功能。充电时电芯容量有偏差时，平衡过程开始。电芯平衡的算法如下：
 找到容量最低的电芯，计算它与其他电芯之间的容量差，dQ
 利用▲dQ计算均衡时间，打开均衡电路，均衡掉容量差
 旁路时间基于MinCellDeviation计算得到, 即 time=dQ x MinCellDeviation.
MinCellDeviation定义为计算每节电芯平衡时间的转换因数，单位为mAh。当MinCellDeviation=0时，则禁用平衡功能并且所有的
旁路FETs保持关闭。
6.5 SBS 参数
SBS 参数包含SBData v1.1 ，标准数据和SBS次级配置。
6.5.1 SBS数据 (Subclass 48)
Rem Cap Alarm (Offset 0): 剩余容量报警阈值
RemainingCapacityAlarm()的默认值存储在此变量中，并在SH366006初始化时复制到SBS中。
Rem Energy Alarm (Offset 2): 剩余能量报警阈值
RemainingEnergyAlarm()的默认值，存在该变量中。
Rem Time Alarm (Offset 4): 剩余时间报警阈值
RemainingTimeAlarm()的默认值存储在此变量中，并在SH366006初始化时复制到SBS中。
Init Battery Mode (Offset 6): 初始化BatteryMode参数
RemainingTimeAlarm()的默认值存储在此变量中，并在SH366006初始化时复制到SBS中。
Init Mfg Status (Offset 8): 制造状态的初始值
ManufacturingStatus()的默认值存储在此变量中，并在SH366006初始化时复制到SBS中。
Design Voltage (Offset 10): 设计电压
DesignVoltage()的默认值存储在此变量中，并在SH366006初始化时复制到SBS中。
Spec Info (Offset 12): SMBus协议版本号
SpecificationInfo()的默认值存储在此变量中，并在SH366006初始化时复制到SBS中。
Manuf Date (Offset 14): 制造日期
ManufacturerDate()的默认值存储在此变量中，并在SH366006初始化时复制到SBS中。
Serial Number (Offset 16): 序列号
SerialNumber()的默认值存储在此变量中，并在SH366006初始化时复制到SBS中。
Cycle Count (Offset 18): 循环次数
CycleCount()的默认值存储在此变量中，并在SH366006初始化时复制到SBS中。SBS值发生变化时也会更新CycleCount。
CC Percentage (Offset 20): 单循环容量的百分比
Cycle count()计算单个周期内CCPercentage* DesginCapacity()值的累计放电量。
CF Max Error Limit (Offset 21): relearning阈值
如果MaxError值大于这个限制，CONDITION_FLAG置位。
Design Capacity (Offset 22): 设计容量
77

方案用户指南
Preliminary SH366006 SBS
如果CAPACITY_MODE设置为0，DesignCapacity命令返回此值。
Design Energy (Offset 24): 设计能量
如果CAPACITY_MODE设置为1，DesignCapacity命令返回此值。
Device Chemistry (Offset 26): 设备化学成分
DeviceChemistry命令返回此字符串，最大4个字符。
Manuf Name (Offset 31): 制造商名称
ManufacturerName命令返回此字符串，最大20字节。
Device Name (Offset 48): 设备名称
DeviceName命令返回此字符串，最大20字节。
6.5.2 子类配置 (Subclass 49)
TDA Set % (Offset 0): [TDA]置位RSOC阈值
SH366006检测到RelativeStateOfCharge达到或低于TDA Set %，则在BatteryStatus()中置位[TDA]。
TDA Clear % (Offset 1): [TDA]清零RSOC阈值
SH366006检测到RelativeStateOfCharge达到或高于TDA Clear %，则清零[TDA]。
FD Set % (Offset 2): FD置位RSOC阈值
SH366006检测到RelativeStateOfCharge达到或低于FD Set %，则置位[FD]。
FD Clear % (Offset 3): FD清零RSOC阈值
SH366006检测到RelativeStateOfCharge达到或高于FD Clear %，清零[FD]。
TDA Set Volt (Offset 4): TDA置位电压阈值
SH366006检测到电压达到或低于TDA Set Volt Threshold，则置位[TDA]。
TDA Clear Volt (Offset 6): TDA清零电压阈值
SH366006检测到电压等于或高于此值，则清零[TDA]。
6.5.3 DBPT 配置 (Subclass 51)
SPP Max C Rate(offset 0):
指定最大的放电电流维持10秒 (Turbo Mode)。
MPP Max C Rate(offset 1):
指定最大的放电电流维持10毫秒(Turbo Mode)。
Pack Resistance(offset 2):
使用PackResistance读写Pack端的阻值(Turbo Mode)。
System Resistance(offset 4):
使用SystemResistance读写系统端的阻值(Turbo Mode)。
6.6 Lifetimes
6.6.1 Lifetime Data (Subclass 52)
Total Usage Time (Offset 0): 固件总的运行时间
78

方案用户指南
Preliminary SH366006 SBS
SM1 Continuous Time (Offset 2): 情景模式1中的连续时间，它是SM1时间阈值的整数倍
SM2 Continuous Time (Offset 4): 情景模式2中的连续时间，它是SM2时间阈值的整数倍
SM3 Continuous Time (Offset 6): 情景模式3中的连续时间，它是SM3时间阈值的整数倍
Cell1 Max Voltage (Offset 8): Cell 1最高电压
Cell2 Max Voltage (Offset 10): Cell 2最高电压
Cell3 Max Voltage (Offset 12): Cell 3最高电压
Cell4 Max Voltage (Offset 14): Cell 4最高电压
Cell1 Min Voltage (Offset 16): Cell1最低电压
Cell2 Min Voltage (Offset 18): Cell2最低电压
Cell3 Min Voltage (Offset 20): Cell3最低电压
Cell4 Min Voltage (Offset 22): Cell4最低电压
Max Delta Cell Voltage (Offset 24):电芯最大压差
Max Charge Current (Offset 26):最大充电电流值
Max Discharge Current (Offset 28):最大放电电流值
Max Avg Dsg Current (Offset 30):放电最大平均电流值
Max Avg Dsg Power (Offset 32):充电最大平均功率
Max Cell Temperature (Offset 34):电芯最高温度
Min Cell Temperature (Offset 35):电芯最低温度
Max Delta Cell Temp (Offset 36):电芯最大温差
Max FET Temperature (Offset 37):FET最高温度
No Of COV Events (Offset 38): SafetyStatus()[COV]总共发生的次数
Last COV Event (Offset 40): 最后一次SafetyStatus()[COV] 事件时CycleCount数
No Of CUV Events (Offset 42): SafetyStatus()[CUV]总共发生的次数
Last CUV Event (Offset 44): 最后一次SafetyStatus()[CUV] 事件时CycleCount数
No Of OCD1 Events (Offset 46): SafetyStatus()[OCD1]总共发生的次数
Last OCD1 Event (Offset 48): 最后一次SafetyStatus()[OCD1] 事件时CycleCount数
No Of OCD2 Events (Offset 50): SafetyStatus()[OCD2]总共发生的次数
Last OCD2 Event (Offset 52): 最后一次SafetyStatus()[OCD2] 事件时CycleCount数
No Of OCC1 Events (Offset 54): SafetyStatus()[OCC1]总共发生的次数
Last OCC1 Event (Offset 56): 最后一次SafetyStatus()[OCC1] 事件时CycleCount数
No Of OCC2 Events (Offset 58): SafetyStatus()[OCC2]总共发生的次数
Last OCC2 Event (Offset 60): 最后一次SafetyStatus()[OCC2] 事件时CycleCount数
No Of AOLD Events (Offset 62): SafetyStatus()[AOLD]总共发生的次数
Last AOLD Event (Offset 64): 最后一次SafetyStatus()[AOLD] 事件时CycleCount数
No Of SCD Events (Offset 66): SafetyStatus()[SCD]总共发生的次数
79

方案用户指南
Preliminary SH366006 SBS
Last SCD Event (Offset 68): 最后一次SafetyStatus()[SCD] 事件时CycleCount数
No Of SCC Events (Offset 70): SafetyStatus()[SCC]总共发生的次数
Last SCC Event (Offset 72): 最后一次SafetyStatus()[SCC] 事件时CycleCount数
No Of OTC Events (Offset 74): SafetyStatus()[OTC]总共发生的次数
Last OTC Event (Offset 76): 最后一次SafetyStatus()[OTC] 事件时CycleCount数
No Of OTD Events (Offset 78): SafetyStatus()[OTD]总共发生的次数
Last OTD Event (Offset 80): 最后一次SafetyStatus()[OTD] 事件时CycleCount数
No Of OTF Events (Offset 82): SafetyStatus()的[OTF]总共发生的次数
Last OTF Event (Offset 84): 最后一次SafetyStatus()[OTF] 事件时CycleCount数
6.7系统数据
6.7.1 Manufacturer Info (Subclass 58)
Manuf. Info (Offset 0): 制造商信息
The ManufacturerInfo()返回该字符串，最大长度32字节
6.8 配置
SH366006 依据不同的应用需求，需要配置的参数如下:
6.8.1 寄存器(Subclass 64)
Operation Cfg A (Offset 0): 功能寄存器A
Operation Cfg B (Offset 2): 功能寄存器B
Operation Cfg C (Offset 4): 功能寄存器C
SH366006通过配置寄存器A、配置寄存器B、配置寄存器C使能或禁用某些功能。
80

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |
| ----------- | -------------------------------------------------- | --- | --- |
|             |                                                    |     |     |
| 名称          | Bit位                                               | 说明  |     |
IATA 功能
| IATAEN  | 15  0 – 禁用  |     |     |
| ------- | ----------- | --- | --- |
1 – 使能
FET 测温通道配置
0 – 最大值(默认)
| FTEMP  | 14  |     |     |
| ------ | --- | --- | --- |
1 – 平均值
ChargingCurrent()衰减功能
| DCC  | 13  0 – 禁用  |     |     |
| ---- | ----------- | --- | --- |
1 – 使能
依据SOH切换五阶段模式
| FSMSOH  | 12  0 – 禁用  |     |     |
| ------- | ----------- | --- | --- |
1 – 使能
依据CycleCount切换五阶段模式
0 – 禁用
| FSMCC  | 11  |     |     |
| ------ | --- | --- | --- |
1 – 使能
在系统休眠模式
| ISS  | 10  0 – 禁用  |     |     |
| ---- | ----------- | --- | --- |
1 – 使能
配置电池包电芯串数
0,0- 2串电芯
0,1- 2串电芯
| CC1:CC0  | 9-8  |     |     |
| -------- | ---- | --- | --- |
1,0- 3串电芯
1,1- 4串电芯（默认值）
定义SBS的Temperature()显示哪个通道的测量温度
0, 0 – 最高温度
| CTEMP1: CTEMP0  | 7-6  0, 1 – 平均温度  |     |     |
| --------------- | ----------------- | --- | --- |
1, 0 – 最低温度
1, 1 – 不使用
使能休眠模式
| SLEEP  | 5  0-禁用  |     |     |
| ------ | -------- | --- | --- |
1-使能(默认)
| FSMUT  | 4  基于总使用时间的五阶段模式切换  |     |     |
| ------ | ------------------- | --- | --- |
81

方案用户指南
Preliminary SH366006 SBS
0 – 禁用
1 – 使能
当使能时，满足总使用时间或者循环次数中任意一个条件，则执行衰减
TORC 3 0 – 禁用
1 – 使能
充电恢复CUV保护
CUVRC 2 0 – 禁用
1 – 使能
充电损耗补偿
CCC 1 0 – 禁用
1 – 使能
在预充电模式下，是否使用预充电 FET。
PRECHG 0 0- 使用预充电MOSFET(OD控制)
1- 使用充电MOSFET(CHG控制)，预充电MOSFET关闭
表35 Operation Cfg A 寄存器
82

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |
| ----------- | -------------------------------------------------- | --- | --- |
|             |                                                    |     |     |
| 名称          | Bit位                                               | 说明  |     |
| RSVD        | 15-13  保留                                          |     |     |
快速SMBUS 通讯
| NCSMB  | 12  0 – 正常(默认)  |     |     |
| ------ | --------------- | --- | --- |
1 – 快速SMBUS
休眠模式下充电MOS状态
| SLEEPCHG  | 11  0 - 休眠模式下充电MOS关闭(默认)  |     |     |
| --------- | ------------------------- | --- | --- |
1 –休眠模式下充电MOS保持打开
有效的充电结束后
| CSYNC  | 10  0 – RemainingCapacity≠FCC   |     |     |
| ------ | ------------------------------- | --- | --- |
1 – RemainingCapacity=FCC（默认）
| RSVD  | 9-8  保留  |     |     |
| ----- | -------- | --- | --- |
充电暂缓时
| CHGSU  | 7  0 – 不关闭任何MOS (默认)  |     |     |
| ------ | --------------------- | --- | --- |
1 – 充电和预充MOS关闭
过温时
0 – FET不受过温控制
| OTFET  | 6   |     |     |
| ------ | --- | --- | --- |
1 - [OTC]置位时充电MOS关闭.[OTD]置位时放电MOS关闭，[OTF] 置位时充放电
MOS都关闭。
有效的充电截止发生
| CHGFET  | 5  0 -充电MOS保持打开。  |     |     |
| ------- | ----------------- | --- | --- |
1 -关闭充电MOS。
充电抑制时
| CHGIN  | 4  0 –不关闭任何MOS (默认)  |     |     |
| ------ | -------------------- | --- | --- |
1 –充电和预充MOS关闭
SH366006配置为可移除模式或不可移除模式
| NR  | 3  0- 可移除电池模式  |     |     |
| --- | -------------- | --- | --- |
1- 不可移除电池模式
在高温范围禁用充电抑制模式
| HT_CHGIN_DIS  | 2  0 – 高温抑制功能使能  |     |     |
| ------------- | ---------------- | --- | --- |
1 – 高温抑制功能禁用
| RSVD  | 1  保留  |     |     |
| ----- | ------ | --- | --- |
RSOC平滑上升至100%
| CS100  |     |     |     |
| ------ | --- | --- | --- |
0 – 关闭RSOC平滑上升至100%的功能
83

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |
| ----------- | -------------------------------------------------- | --- | --- |
|             |                                                    |     |     |
1 – 打开RSOC平滑上升至100%的功能
表36 Operation Cfg B 寄存器

| 名称  | Bit位  | 说明  |     |
| --- | ----- | --- | --- |
TS4选择位
| TS4M  | 15  0 – 电芯温度(默认)  |     |     |
| ----- | ----------------- | --- | --- |
1 – MOS温度
TS3选择位
| TS3M  | 14  0 – 电芯温度(默认)  |     |     |
| ----- | ----------------- | --- | --- |
1 – MOS温度
TS2选择位
0 – 电芯温度(默认)
| TS2M  | 13  |     |     |
| ----- | --- | --- | --- |
1 – MOS温度
TS1选择位
| TS1M  | 12  0 – 电芯温度(默认)  |     |     |
| ----- | ----------------- | --- | --- |
1 – MOS温度
TS4温度检测通道
| TS4  | 11  0 – 禁用   |     |     |
| ---- | ------------ | --- | --- |
1 – 使能 (默认)
TS3温度检测通道
| TS3  | 10  0 – 禁用   |     |     |
| ---- | ------------ | --- | --- |
1 – 使能 (默认)
TS2温度检测通道
| TS2  | 9  0 – 禁用   |     |     |
| ---- | ----------- | --- | --- |
1 – 使能 (默认)
TS1温度检测通道
| TS1  | 8  0 – 禁用   |     |     |
| ---- | ----------- | --- | --- |
1 – 使能(默认)
| RSVD  | 7-4  保留  |     |     |
| ----- | -------- | --- | --- |
RSOC取值
0 –四舍五入
| RNDUP  | 3   |     |     |
| ------ | --- | --- | --- |
1 –向上取整
84

方案用户指南
| Preliminary |                                       SH366006 SBS |     |
| ----------- | -------------------------------------------------- | --- |
|             |                                                    |     |
情景模式功能
| SM  | 2  0 – 禁用   |     |
| --- | ----------- | --- |
1 – 使能 (默认)
AOLD, SCC, SCD 阈值
0 - 正常AFE保护阈值（默认）
| RSNS  | 1   |     |
| ----- | --- | --- |
1 -正常AFE保护阈值/2
充电终止前，RelativeStateOfCharge是否锁在99%
| RSOCL  | 0  0- RSOC不锁99%  |     |
| ------ | ---------------- | --- |
1- RSOC锁99%，充电终止时，跳变为100%
表37 Operation Cfg C 寄存器
85

方案用户指南
Preliminary                                       SH366006 SBS
|     |     |     |     |
| --- | --- | --- | --- |
Protection Cfg A (Offset 6): 保护配置寄存器A
SH366006通过保护配置寄存器配置是否允许保护启用。
| 名称    | Bit位       | 说明  |     |
| ----- | ---------- | --- | --- |
| RSVD  | 15-14  保留  |     |     |
放电过温保护
| OTD  | 13  0 – 禁用  |     |     |
| ---- | ----------- | --- | --- |
1 – 使能
充电过温保护
| OTC  | 12  0 – 禁用  |     |     |
| ---- | ----------- | --- | --- |
1 – 使能
| RSVD  | 11-6  保留  |     |     |
| ----- | --------- | --- | --- |
放电过流2保护
| OCD2  | 5  0 – 禁用  |     |     |
| ----- | ---------- | --- | --- |
1 – 使能
放电过流1保护
| OCD1  | 4  0 – 禁用  |     |     |
| ----- | ---------- | --- | --- |
1 – 使能
充电过流2保护
| OCC2  | 3  0 – 禁用  |     |     |
| ----- | ---------- | --- | --- |
1 – 使能
充电过流1保护
| OCC1  | 2  0 – 禁用  |     |     |
| ----- | ---------- | --- | --- |
1 – 使能
电池过压保护
| COV  | 1  0 – 禁用  |     |     |
| ---- | ---------- | --- | --- |
1 – 使能
电池欠压保护
| CUV  | 0  0 – 禁用  |     |     |
| ---- | ---------- | --- | --- |
1 – 使能
表38 Protection Cfg A 寄存器

86

方案用户指南
Preliminary                                       SH366006 SBS
|     |     |     |     |
| --- | --- | --- | --- |
Protection Cfg B (Offset 8): 保护配置寄存器B
SH366006通过保护配置寄存器配置是否允许保护启用。
| 名称    | Bit位       | 说明  |     |
| ----- | ---------- | --- | --- |
| RSVD  | 15~12  保留  |     |     |
放电欠温保护
| UTD  | 11  0 – 禁用  |     |     |
| ---- | ----------- | --- | --- |
1 – 使能
充电欠温保护
| UTC  | 10  0 – 禁用  |     |     |
| ---- | ----------- | --- | --- |
1 – 使能
预充过流保护
0 – 禁用
| OCPC  | 9   |     |     |
| ----- | --- | --- | --- |
1 – 使能
| RSVD  | 8~1  保留  |     |     |
| ----- | -------- | --- | --- |
FET过温保护
| OTF  | 0  0 – 禁用  |     |     |
| ---- | ---------- | --- | --- |
1 – 使能
表39 Protection Cfg B 寄存器
87

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |
| ----------- | -------------------------------------------------- | --- | --- |
|             |                                                    |     |     |
PF Enable Cfg A (Offset 10): 永久失效启用配置寄存器A
所有永久失效故障都可以在PF Enable Configuration寄存器下启用或禁用。
| 名称  | Bit位  | 说明  |     |
| --- | ----- | --- | --- |
保留
| RSVD  | 15~12  |     |     |
| ----- | ------ | --- | --- |
电芯失衡永久失效
| CIM  | 11  0 - 禁用(默认)  |     |     |
| ---- | --------------- | --- | --- |
1 - 使能
老弱电池永久失效
| OWB  | 10  0 -禁用  |     |     |
| ---- | ---------- | --- | --- |
1 -使能
| RSVD  | 9-7  保留  |     |     |
| ----- | -------- | --- | --- |
FET安全过温永久失效
0 - 禁用(默认)
| SOTF  | 6   |     |     |
| ----- | --- | --- | --- |
1 - 使能
| RSVD  | 5  保留  |     |     |
| ----- | ------ | --- | --- |
安全电芯过温永久失效
0 - 禁用(默认)
| SOTC  | 4   |     |     |
| ----- | --- | --- | --- |
1 - 使能
放电安全过流永久失效
0 - 禁用(默认)
| SOCD  | 3   |     |     |
| ----- | --- | --- | --- |
1 - 使能
充电安全过流永久失效
| SOCC  | 2  0 - 禁用(默认)  |     |     |
| ----- | -------------- | --- | --- |
1 - 使能
安全过压永久失效
| SOV  | 1  0 - 禁用(默认)  |     |     |
| ---- | -------------- | --- | --- |
1 - 使能
安全欠压永久失效
| SUV  | 0  0 - 禁用(默认)  |     |     |
| ---- | -------------- | --- | --- |
1 - 使能
表40 Fuse Blow Cfg A 寄存器

88

方案用户指南
Preliminary                                       SH366006 SBS
|     |     |     |     |
| --- | --- | --- | --- |
PF Enable Cfg B (Offset 12): 永久失效启用配置寄存器B
所有永久失效故障都可以在PF Enable Configuration寄存器下启用或禁用。
| 名称  | Bit位  | 说明  |     |
| --- | ----- | --- | --- |
TS4热敏电阻永久失效
| TS4  | 15  0 - 禁用(默认)  |     |     |
| ---- | --------------- | --- | --- |
1 - 使能
TS3热敏电阻永久失效
| TS3  | 14  0 - 禁用(默认)  |     |     |
| ---- | --------------- | --- | --- |
1 - 使能
TS2热敏电阻永久失效
| TS2  | 13  0 - 禁用(默认)  |     |     |
| ---- | --------------- | --- | --- |
1 - 使能
TS1 热敏电阻永久失效
| TS1  | 12  0 - 禁用(默认)  |     |     |
| ---- | --------------- | --- | --- |
1 - 使能
| RSVD  | 11~7  保留  |     |     |
| ----- | --------- | --- | --- |
二级保护IC输入失效
| PFIN  | 6  0 - 禁用(默认)  |     |     |
| ----- | -------------- | --- | --- |
1 - 使能
AFE通信永久失效
| AFEC  | 5  0 - 禁用(默认)  |     |     |
| ----- | -------------- | --- | --- |
1 - 使能
AFE寄存器永久失效
| AFER  | 4  0 - 禁用(默认)  |     |     |
| ----- | -------------- | --- | --- |
1 - 使能
保险丝失效
| FUSE  | 3  0 - 禁用(默认)  |     |     |
| ----- | -------------- | --- | --- |
1 - 使能
| RSVD  | 2  保留  |     |     |
| ----- | ------ | --- | --- |
放电FET永久失效
0 - 禁用(默认)
| DFETF  | 1   |     |     |
| ------ | --- | --- | --- |
1 - 使能
充电FET永久失效
| CFETF  | 0  0 - 禁用(默认)  |     |     |
| ------ | -------------- | --- | --- |
1 - 使能
表41 Fuse Blow Cfg B 寄存器

89

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |
| ----------- | -------------------------------------------------- | --- | --- |
|             |                                                    |     |     |
FuseBlow Cfg A (Offset 14): 保险丝熔断配置寄存器A
SH366006通过配置保险丝熔断配置寄存器是否允许熔断保险丝。
| 名称    | Bit位       | 说明  |     |
| ----- | ---------- | --- | --- |
| RSVD  | 15~12  保留  |     |     |
电芯失衡永久失效
| CIM  | 11  0 - 禁用(默认)  |     |     |
| ---- | --------------- | --- | --- |
1 - 使能
老弱电池永久失效
0 - 禁用(默认)
| OWB  | 10  |     |     |
| ---- | --- | --- | --- |
1 - 使能
| RSVD  | 9-7  保留  |     |     |
| ----- | -------- | --- | --- |
FET安全过温永久失效
0 - 禁用(默认)
| SOTF  | 6   |     |     |
| ----- | --- | --- | --- |
1 - 使能
| RSVD  | 5  保留  |     |     |
| ----- | ------ | --- | --- |
安全充电过温永久失效
| SOTC  | 4  0 - 禁用(默认)  |     |     |
| ----- | -------------- | --- | --- |
1 - 使能
安全放电过流永久失效
| SOCD  | 3  0 - 禁用(默认)  |     |     |
| ----- | -------------- | --- | --- |
1 - 使能
安全充电过流永久失效
0 - 禁用(默认)
| SOCC  | 2   |     |     |
| ----- | --- | --- | --- |
1 - 使能
安全过压永久失效
| SOV  | 1  0 - 禁用(默认)  |     |     |
| ---- | -------------- | --- | --- |
1 - 使能
安全欠压永久失效
| SUV  | 0  0 - 禁用(默认)  |     |     |
| ---- | -------------- | --- | --- |
1 - 使能
表42 Fuse Blow Cfg A 寄存器

90

方案用户指南
Preliminary                                       SH366006 SBS
|     |     |     |     |
| --- | --- | --- | --- |
    FuseBlow Cfg B (Offset 16): 保险丝熔断配置寄存器B
在SH366006永久失效状态中，Fuse熔断的PFStatus()标志位。
| 名称  | Bit位  | 说明  |     |
| --- | ----- | --- | --- |
TS4热敏电阻永久失效
| TS4  | 15  0 =禁用(默认)  |     |     |
| ---- | -------------- | --- | --- |
1 =使能
TS3热敏电阻永久失效
| TS3  | 14  0 =禁用(默认)  |     |     |
| ---- | -------------- | --- | --- |
1 =使能
TS2热敏电阻永久失效
| TS2  | 13  0 =禁用(默认)  |     |     |
| ---- | -------------- | --- | --- |
1 =使能
TS1热敏电阻永久失效
0 =禁用(默认)
| TS1  | 12  |     |     |
| ---- | --- | --- | --- |
1 =使能
保留
| RSVD  | 11  |     |     |
| ----- | --- | --- | --- |
Dataflash参数失效
| DFF  | 10  0 =禁用(默认)  |     |     |
| ---- | -------------- | --- | --- |
1 =使能
| RSVD  | 9  保留  |     |     |
| ----- | ------ | --- | --- |
程序代码校验和验证失效
| IFC  | 8  0 - 禁用(默认)  |     |     |
| ---- | -------------- | --- | --- |
1 - 使能
| RSVD  | 7  保留  |     |     |
| ----- | ------ | --- | --- |
二级保护IC输入失效
0 - 禁用(默认)
| PFIN  | 6   |     |     |
| ----- | --- | --- | --- |
1 - 使能
AFE通信永久失效
| AFEC  | 5  0 - 禁用(默认)  |     |     |
| ----- | -------------- | --- | --- |
1 - 使能
AFE寄存器永久失效
| AFER  | 4  0 - 禁用(默认)  |     |     |
| ----- | -------------- | --- | --- |
1 - 使能
91

方案用户指南
| Preliminary |                                       SH366006 SBS |     |
| ----------- | -------------------------------------------------- | --- |
|             |                                                    |     |
保险丝失效
| FUSE  3  | 0 - 禁用(默认)  |     |
| -------- | ----------- | --- |
1 - 使能
| RSVD  2  | 保留  |     |
| -------- | --- | --- |
放电FET永久失效
| DFETF  1  | 0 - 禁用(默认)  |     |
| --------- | ----------- | --- |
1 - 使能
充电FET永久失效
| CFETF  0  | 0 - 禁用(默认)  |     |
| --------- | ----------- | --- |
1 - 使能
表43 Fuse Blow Cfg B 寄存器
Min Blow Fuse Voltage (Offset 18): 保险丝熔断最低电压限制
熔断保险丝所需的最低电压。
Fuse Blow Time (Offset 20): 保险丝熔断时间限制
当 SH366006试着熔断保险丝时，由于某种原因保险丝并不总是熔断，可能因保险丝发热而导致外壳熔化。SH366006需要有定时
功能来停止保险熔断，以避免过热和外壳熔化。供应商需要确定合适的定时器设置。

92

方案用户指南
Preliminary SH366006 SBS
6.9 电源
6.9.1电源参数 (Subclass 68)
Flash Update OK Voltage (Offset 0): Flash更新最低电压
如果电池组电压低于Flash Update OK Voltage的阈值，则不会启用Flash更新。但如果检测到有充电器接入，Flash更新允许。
Shutdown Voltage (Offset 2): 进入掉电模式的电压阈值
Shutdown Time (Offset 4): 进入掉电模式的延时阈值
Charger Present (Offset 5): 判断充电器接入的最低电压
SH366006在电池包电压高于Flash Update OK Voltage或PACK管脚电压高于Charger Present时允许进行Flash更新。
Sleep Current (Offset 7): 进入休眠模式的电流阈值。
Sleep Wait Time (Offset 9): 以SMBus低电位和无通信进入休眠模式的时间阈值
Wake Current Reg (Offset 10): 唤醒电流寄存器
Wake Current Reg 根据下面列出的电阻检测电压，设置唤醒SH366006所需的电流阈值。
名称 Bit位 说明
RSVD 7-3 保留
使能或禁用电流唤醒
IWAKE 2 0 – 禁用
1 – 使能
电流唤醒阈值
0, 0 – 1.4mV
RSNS1：RSNS0 1-0 0, 1 – 3mV
1, 0 – 6mV
1, 1 – 12mV
表44 唤醒电流寄存器
Term Voltage (Offset 11): 电池放电截止电压
该电压值是单个电芯放电截止电压乘电芯的数量，当电池的电压低于这个值时，RemainingCapacity设为0。
6.10 Fusion Gauging
SH366006 依据不同的应用需求，需配置不同的Fusion Gauging参数。
6.10.1 算法配置(Subclass 79)
Load Select (Offset 0): Gas Gauging有2种负载模式(Load Mode=0,恒流模式)或(Load Mode=1, 恒功率模式) 。选择Load Select=3 和
Load Mode=1, AverageCurrent对Gas Gauging有效。Load Select对Gas Gauging的计算方式配置如下：
93

方案用户指南
Preliminary SH366006 SBS
设置 恒流模式 恒功率模式
0 上次的平均电流 上次的平均功率
1 当前平均放电电流 当前平均放电功率
2 电流 电流×电压
3 平均电流 平均电流×平均电压
表45算法配置表
Load Mode (Offset 1): Load Mode=0 ，SH366006 进入恒流模式, Load Mode=1 ，SH366006 进入恒功率模式。
User Rate-mA (Offset 2): 恒流模式下Load Select的一个值，以mA为单位。Default = 0.5C。
User Rate-mW (Offset 4): 恒功率模式下Load Select的一个值，单位是cW。也可用于充电开始时Gas Gauging的计算。 Default =
0.5CW。
Reserve Cap-mAh (Offset 6): 恒流模式下预留容量的配置寄存器。
在达到指定RC后，终止电压之前的实际剩余容量。该参数只有在Load Mode 设为 0时有效。
常规设定: 默认值是0，表示禁用该功能。它的设置不会影响其他参数，当RC达到剩余容量后，有时间关机。
Reserve Cap-mWh (Offset 8): 恒流模式下预留能量的配置寄存器
在达到RC指定值之后，终止电压之前的实际剩余能量。该参数只有在Load Mode 设为 1时有效。
常规设定: 默认值是0，表示禁用该功能。它的设置不会影响其他参数，当RC达到剩余能量后，有时间关机。
6.10.2 电流阈值(Subclass 81)
Dsg Current Threshold (Offset 0): 有效放电电流阈值
当电流小于等于（-）放电电流阈值时，SH366006从静置模式或充电模式进入放电模式。
Chg Current Threshold (Offset 2): 有效充电电流阈值
当电流大于等于Chg Current Threshold时，SH366006进入有效充电状态。
Quit Current (Offset 4): 退出电流阈值
Dsg Relax Time (Offset 6): 放电状态退出延时
Chg Relax Time (Offset 7): 充电状态退出延时
如果电流掉至Quit Current之下并维持Chg Relax Time时间，SH366006从充电状态进入静置状态；
如果电流升至（-）Quit Current并维持Dsg Relax Time时间，SH366006从放电状态进入静置状态。
94

方案用户指南
Preliminary SH366006 SBS
6.10.3 电芯容量状态(Subclass 82)
Qcell0 (Offset 0): 电池组最高节电芯的最大化学容量
Qcell1 (Offset 2): 电池组次高节电芯的最大化学容量
Qcell2 (Offset 4): 电池组次低节电芯的最大化学容量
Qcell3 (Offset 6): 电池组最低节电芯的最大化学容量
SH366006在复位后用Qcell 0…3估算初始电池组的容量。
FG Status (Offset 8): 单字节的数据显示Fusion Gauge算法在每个运行周期中的状态。
Bit 0=1: 算法模型更新完成。
Bit 1=1: Qmax的首次更新完成。
Bit 2-3: 保留。
Bit 4-7: Cell 1-4对应算法模型参数更新完成，需要设置电芯对应的标志位。
更多详细信息请参考“Max Error”部分(5.11.13).
6.11 PF Status
SH366006 记录发生过的所有永久失效状态.
6.11.1 PF Data(Subclass 96)
PF Status 1 High (Offset 0): 永久失效保护保存寄存器1高字节
PF Status 1 Low (Offset 2): 永久失效保护保存寄存器1低字节
故障序列中的所有永久失效标志都存储在PF Flags 1中。
PF Status 2 High (Offset 4): 永久失效保护保存寄存器2高字节
PF Status 2 Low (Offset 6): 永久失效保护保存寄存器2低字节
故障序列中只有第一个永久失效标志存储在PF Flags 2中，用来表示永久失效的原因。
PF Cell1 Voltage(Offset 8): PF发生时Cell 1 的电压
PF Cell2 Voltage(Offset 10): PF发生时Cell 2 的电压
PF Cell3 Voltage(Offset 12): PF发生时Cell 3 的电压
PF Cell4 Voltage(Offset 14): PF发生时Cell 4 的电压
PF Pack Voltage(Offset 16): PF发生时Pack 的电压
PF Current(Offset 18): PF发生时的电流
PF TS1 Temperature(Offset 20): PF发生时TS1 通道的温度
PF TS2 Temperature(Offset 22): PF发生时TS2 通道的温度
PF TS3 Temperature(Offset 24): PF发生时TS3 通道的温度
PF TS4 Temperature(Offset 26): PF发生时TS4 通道的温度
6.12 校准
SH366006依据不同的应用需求，如下参数需要配置。
95

方案用户指南
Preliminary SH366006 SBS
6.12.1 数据 (Subclass 104)
CC Gain (Offset 0): 库伦计数器的电流比例因子
这种寄存器用于电流计数器和库仑计数器估算，不建议手动改值。
Cell1 Voltage Gain (Offset 4): Cell 1 电压增益
用于Cell1 电压估算，不建议手动改值。
Cell2 Voltage Gain (Offset 6): Cell 2电压增益
用于Cell2 电压估算，不建议手动改值。
Cell3 Voltage Gain (Offset 8): Cell 3电压增益
用于Cell3 电压估算，不建议手动改值。
Cell4 Voltage Gain (Offset 10): Cell 4电压增益
用于Cell4 电压估算，不建议手动改值。
AFE Pack Gain (Offset 12): AFE Pack 电压增益
用于Pack电压估算，不建议手动改值。
Board Offset (Offset 14): PCB 相关的库仑计数器偏移量
这种寄存器用于电池包电流和库伦计数器的计算。不建议手动改值。
Ext1 Temp Offset (Offset 16): 温度1补偿因子
该寄存器是外部温度传感器1的温度传感器补偿因子。不建议手动改值。
Ext2 Temp Offset (Offset 17): 温度2补偿因子
该寄存器是外部温度传感器2的温度传感器补偿因子。不建议手动改值。
Ext3 Temp Offset (Offset 18): 温度3补偿因子
该寄存器是外部温度传感器3的温度传感器补偿因子。不建议手动改值。
Ext4 Temp Offset (Offset 19): 温度4补偿因子
该寄存器是外部温度传感器4的温度传感器补偿因子。不建议手动改值。
6.12.2 电流(Subclass 107)
Deadband (Offset 0)：电流检测阈值
当电流不超过此阈值时，SBS Current命令返回0mA。
CC Deadband Reg (Offset 1)：库伦计数器阈值
SH366006在检测到电流小于该值时，不进行容量统计。这些值只能设置3，5，7，9。
名称 Bit位 说明
RSVD 7-2 保留
库仑计数器阈值
0, 0 – 3mA
CTS1:CTS0 1-0 0, 1 – 5mA
1, 0 – 7mA
1, 1 – 9mA
96

方案用户指南
Preliminary SH366006 SBS
6.13 国际空运(IATA)
6.13.1 IATA 存储 (Subclass 108)
IATA Flag (Offset 0): IATA关闭的使能标志位
IATA RC (Offset 1): IATA关闭时存储的剩余容量
IATA FCC(Offset 3): IATA 关闭时存储的满充容量
IATA RE (Offset 5): IATA 关闭时存储的剩余能量
IATA FCE(Offset 7): IATA 关闭时存储的满充能量
当Operation CfgA的[IATAEN]置位, SH366006接收到MAC Shutdown的指令 (0x0010)或IATA_Shutdown(0x00f0), SH366006进入
IATA Shutdown程序。同时, IATA 标志设为0xFF, 储存实际剩余容量和满充容量到IATA RC和IATA FCC, 储存实际剩余能量和满充能量
到IATA RE和IATA FCE。
97

方案用户指南
|     | Preliminary |                                       SH366006 SBS |      |     |      |      |     |
| --- | ----------- | -------------------------------------------------- | ---- | --- | ---- | ---- | --- |
|     |             |                                                    |      |     |      |      |     |
|     |             |                                                    |      |     | 数据类  | 最大   |     |
| 类型  | 子类号         | 子类                                                 | 偏移量  | 名称  | 最小值  | 默认值  | 单位  |
|     |             |                                                    |      |     | 型    | 值    |     |
1st Protect  0  Voltage  0  LT COV Threshold  U2  0  32767  4400  mV
1st Protect  0  Voltage  2  LT COV Recovery  U2  0  32767  4200  mV
1st Protect  0  Voltage  4  STL COV Threshold  U2  0  32767  4400  mV
1st Protect  0  Voltage  6  STL COV Recovery  U2  0  32767  4200  mV
1st Protect  0  Voltage  8  RT COV Threshold  U2  0  32767  4400  mV
1st Protect  0  Voltage  10  RT COV Recovery  U2  0  32767  4200  mV
1st Protect  0  Voltage  12  STH COV Threshold  U2  0  32767  4400  mV
1st Protect  0  Voltage  14  STH COV Recovery  U2  0  32767  4200  mV
1st Protect  0  Voltage  16  HT COV Threshold  U2  0  32767  4400  mV
1st Protect  0  Voltage  18  HT COV Recovery  U2  0  32767  4200  mV
| 1st Protect  | 0   | Voltage  | 20  | COV Time  | U1  0  | 255  2  | Sec  |
| ------------ | --- | -------- | --- | --------- | ------ | ------- | ---- |
1st Protect  0  Voltage  21  CUV Threshold  U2  0  32767  2800  mV
| 1st Protect  | 0   | Voltage  | 23  | CUV Time  | U1  0  | 255  2  | Sec  |
| ------------ | --- | -------- | --- | --------- | ------ | ------- | ---- |
1st Protect  0  Voltage  24  CUV Recovery  U2  0  32767  3100  mV
1st Protect  1  Current  0  OCC1 Threshold  I2  -32768  32767  5000  mA
| 1st Protect  | 1   | Current  | 2   | OCC1 Time  | U1  0  | 255  5  | Sec  |
| ------------ | --- | -------- | --- | ---------- | ------ | ------- | ---- |
1st Protect  1  Current  3  OCC2 Threshold  I2  -32768  32767  6000  mA
| 1st Protect  | 1   | Current  | 5   | OCC2 Time  | U1  0  | 255  2  | Sec  |
| ------------ | --- | -------- | --- | ---------- | ------ | ------- | ---- |
1st Protect  1  Current  6  OCC Recovery  U2  -32768  32767  50  mA
1st Protect  1  Current  8  OCC Recovery Time  U1  0  255  5  Sec
1st Protect  1  Current  9  OCD1 Threshold  I2  -32768  32767  -6000  mA
| 1st Protect  | 1   | Current  | 11  | OCD1 Time  | U1  0  | 255  5  | Sec  |
| ------------ | --- | -------- | --- | ---------- | ------ | ------- | ---- |
1st Protect  1  Current  12  OCD2 Threshold  I2  -32768  32767  -7500  mA
| 1st Protect  | 1   | Current  | 14  | OCD2 Time  | U1  0  | 255  2  | Sec  |
| ------------ | --- | -------- | --- | ---------- | ------ | ------- | ---- |
1st Protect  1  Current  15  OCD Recovery  I2  -32768  32767  -50  mA
1st Protect  1  Current  17  OCD Recovery Time  U1  0  255  5  Sec
1st Protect  1  Current  18  AFE OC Dsg  H1  0x00  0x1f  0x08  hex
1st Protect  1  Current  19  AFE OC Dsg Time  H1  0x00  0xff  0x0f  hex
1st Protect  1  Current  20  AFE SC Chg Cfg  H1  0x00  0xff  0xf2  hex
1st Protect  1  Current  21  AFE SC Dsg Cfg  H1  0x00  0xff  0xf2  hex
1st Protect  1  Current  22  AOCD Recovery Time  U1  0  255  5  Sec
1st Protect  1  Current  23  SCC Recovery Time  U1  0  255  5  Sec
1st Protect  1  Current  24  SDC Recovery Time  U1  0  255  5  Sec
98

方案用户指南
Preliminary SH366006 SBS
1st Protect 2 Temperature 0 Over Temp Chg U2 2331 4031 3381 0.1°K
1st Protect 2 Temperature 2 OTC Time U1 0 255 3 Sec
1st Protect 2 Temperature 3 OTC Recovery U2 2331 4031 3181 0.1°K
1st Protect 2 Temperature 5 Over Temp Dsg U2 2331 4031 3461 0.1°K
1st Protect 2 Temperature 7 OTD Time U1 0 255 3 Sec
1st Protect 2 Temperature 8 OTD Recovery U2 2331 4031 3281 0.1°K
1st Protect 2 Temperature 10 OTF Temp Threshold U2 2331 4031 3711 0.1°K
1st Protect 2 Temperature 12 OTF Time U1 0 255 3 Sec
1st Protect 2 Temperature 13 OTF Recovery Temp U2 2331 4031 3431 0.1°K
1st Protect 2 Temperature 15 Under Temp Chg U2 2331 4031 2681 0.1°K
1st Protect 2 Temperature 17 Under Time U1 0 255 3 Sec
1st Protect 2 Temperature 18 UTC Recovery U2 2331 4031 2781 0.1°K
1st Protect 2 Temperature 20 Under Temp Dsg U2 2331 4031 2521 0.1°K
1st Protect 2 Temperature 22 Under Time U1 0 255 3 Sec
1st Protect 2 Temperature 23 UTC Recovery U2 2331 4031 2581 0.1°K
1st Protect 3 Pre-CHG Current 0 OCPC Threshold I2 -32768 32767 200 mA
表46 DataFlash 配置
99

方案用户指南
Preliminary SH366006 SBS
偏移 数据 最小
类型 子类号 子类 名称 最大值 默认值 单位
量 类型 值
1st Protect 3 Pre-CHG Current 2 OCPC Time U1 0 255 2 Sec
1st Protect 3 Pre-CHG Current 3 OCPC Recovery I2 -32768 32767 50 mA
1st Protect 3 Pre-CHG Current 5 OCPC Recovery Time U1 0 255 8 Sec
2nd Protect 16 Voltage 0 SOV Threshold U2 0 32767 4500 mV
2nd Protect 16 Voltage 2 SOV Time U1 0 255 5 Sec
2nd Protect 16 Voltage 3 SUV Threshold U2 0 32767 1500 mV
2nd Protect 16 Voltage 5 SUV Time U1 0 255 5 Sec
2nd Protect 16 Voltage 6 Cell Imbalance Check Voltage U2 0 5000 3700 mV
2nd Protect 16 Voltage 8 Cell Imbalance Current U1 0 255 10 mA
2nd Protect 16 Voltage 9 Cell Imbalance Fail Voltage U2 0 5000 500 mV
2nd Protect 16 Voltage 11 Cell Imbalance Time U1 0 255 5 Sec
2nd Protect 16 Voltage 12 Battery Rest Time U2 0 65535 1800 Sec
2nd Protect 16 Voltage 14 PFIN Detect Time U1 0 255 5 Sec
2nd Protect 17 Current 0 SOC Chg I2 -32768 32767 9000 mA
2nd Protect 17 Current 2 SOC Chg Time U1 0 255 5 Sec
2nd Protect 17 Current 3 SOC Dsg I2 -32768 32767 -10000 mA
2nd Protect 17 Current 5 SOC Dsg Time U1 0 255 5 Sece
2nd Protect 18 Temperature 0 SOT Cell U2 2331 4031 3661 0.1°K
2nd Protect 18 Temperature 2 SOT Cell Time U1 0 255 5 Sec
2nd Protect 18 Temperature 3 SOT FET U2 2331 4031 3931 0.1°K
2nd Protect 18 Temperature 5 SOT FET Time U1 0 255 5 Sec
2nd Protect 18 Temperature 6 Thermistor Error Time U1 0 255 5 Sec
2nd Protect 19 FET Verification 0 CFET Fail Current I2 -32768 32767 500 mA
2nd Protect 19 FET Verification 2 CFET Fail Time U1 0 255 5 Sec
2nd Protect 19 FET Verification 3 DFET Fail Current I2 -32768 32767 -500 mA
2nd Protect 19 FET Verification 5 DFET Fail Time U1 0 255 5 Sec
2nd Protect 20 AFE Verification 0 AFE Fail Limit U1 0 255 10 -
2nd Protect 23 OldWeakBattery 0 OWB SOH Threshold U1 0 100 20 %
2nd Protect 23 OldWeakBattery 1 OWB Time U2 0 65535 52600 hour
2nd Protect 24 Fuse Permanent Fail 0 FUSE Fail Current I2 -32768 32767 5 mA
2nd Protect 24 Fuse Permanent Fail 2 FUSE Fail Time U1 0 255 5 Sec
Charge Control 34 Charge Cfg 0 JT1 U2 2331 4031 2731 0.1°K
100

方案用户指南
Preliminary SH366006 SBS
Charge Control 34 Charge Cfg 2 JT2 U2 2331 4031 2781 0.1°K
Charge Control 34 Charge Cfg 4 JT5 U2 2331 4031 2881 0.1°K
Charge Control 34 Charge Cfg 6 JT6 U2 2331 4031 3181 0.1°K
Charge Control 34 Charge Cfg 8 JT3 U2 2331 4031 3231 0.1°K
Charge Control 34 Charge Cfg 10 JT4 U2 2331 4031 3331 0.1°K
Charge Control 34 Charge Cfg 12 Temp Hys U2 0 100 10 0.1℃
Charge Control 34 Charge Cfg 14 LT Chg Voltage U2 0 32767 4350 mV
Charge Control 34 Charge Cfg 16 LT Chg Current1 U2 0 32767 727 mA
Charge Control 34 Charge Cfg 18 LT Chg Current2 U2 0 32767 727 mA
Charge Control 34 Charge Cfg 20 LT Chg Current3 U2 0 32767 727 mA
Charge Control 34 Charge Cfg 22 STL Chg Voltage U2 0 32767 4350 mV
Charge Control 34 Charge Cfg 24 STL Chg Current1 U2 0 32767 727 mA
Charge Control 34 Charge Cfg 26 STL Chg Current2 U2 0 32767 727 mA
Charge Control 34 Charge Cfg 28 STL Chg Current3 U2 0 32767 727 mA
Charge Control 34 Charge Cfg 30 RT Chg Voltage U2 0 32767 4350 mV
Charge Control 34 Charge Cfg 32 RT Chg Current1 U2 0 32767 3635 mA
Charge Control 34 Charge Cfg 34 RT Chg Current2 U2 0 32767 3635 mA
表46 DataFlash 配置(接上)
101

方案用户指南
Preliminary SH366006 SBS
数据
类型 子类号 子类 偏移量 名称 最小值 最大值 默认值 单位
类型
Charge Control 34 Charge Cfg 36 RT Chg Current3 U2 0 32767 3635 mA
Charge Control 34 Charge Cfg 38 STH Chg Voltage U2 0 32767 4350 mV
Charge Control 34 Charge Cfg 40 STH Chg Current1 U2 0 32767 1817 mA
Charge Control 34 Charge Cfg 42 STH Chg Current2 U2 0 32767 1817 mA
Charge Control 34 Charge Cfg 44 STH Chg Current3 U2 0 32767 1817 mA
Charge Control 34 Charge Cfg 46 HT Chg Voltage U2 0 32767 4100 mV
Charge Control 34 Charge Cfg 48 HT Chg Current1 U2 0 32767 1817 mA
Charge Control 34 Charge Cfg 50 HT Chg Current2 U2 0 32767 1817 mA
Charge Control 34 Charge Cfg 52 HT Chg Current3 U2 0 32767 1817 mA
Charge Control 34 Charge Cfg 54 Pre Chg Current U2 0 32767 90 mA
Charge Control 34 Charge Cfg 56 M Chg Current U2 0 32767 90 mV
Charge Control 34 Charge Cfg 58 Pre Chg Start Voltage U2 0 32767 2800 mV
Charge Control 34 Charge Cfg 60 Cell Voltage Threshold1 U2 0 32767 3000 mV
Charge Control 34 Charge Cfg 62 Cell Voltage Threshold2 U2 0 32767 3900 mV
Charge Control 34 Charge Cfg 64 Cell Voltage Threshold3 U2 0 32767 4150 mV
Charge Control 34 Charge Cfg 66 Cell Voltage Thresh Hys U2 0 32767 10 mV
Charge Control 34 Charge Cfg 68 LS1 Set Usage Time U2 0 65535 4380 hour
Charge Control 34 Charge Cfg 70 LS2 Set Usage Time U2 0 65535 8760 hour
Charge Control 34 Charge Cfg 72 LS3 Set Usage Time U2 0 65535 17520 hour
Charge Control 34 Charge Cfg 74 LS4 Set Usage Time U2 0 65535 21900 hour
Charge Control 34 Charge Cfg 76 LS1 Set CycleCount U2 0 65535 50 -
Charge Control 34 Charge Cfg 78 LS2 Set CycleCount U2 0 65535 100 -
Charge Control 34 Charge Cfg 80 LS3 Set CycleCount U2 0 65535 200 -
Charge Control 34 Charge Cfg 82 LS4 Set CycleCount U2 0 65535 300 -
Charge Control 34 Charge Cfg 84 LS1 Set SOH U1 0 100 95 %
Charge Control 34 Charge Cfg 85 LS2 Set SOH U1 0 100 80 %
Charge Control 34 Charge Cfg 86 LS3 Set SOH U1 0 100 60 %
Charge Control 34 Charge Cfg 87 LS4 Set SOH U1 0 100 40 %
Charge Control 34 Charge Cfg 88 CC Degrade Threshold1 U1 0 100 5 %
Charge Control 34 Charge Cfg 89 CC Degrade Threshold2 U1 0 100 10 %
Charge Control 34 Charge Cfg 90 CC Degrade Threshold3 U1 0 100 20 %
Charge Control 34 Charge Cfg 91 CC Degrade Threshold4 U1 0 100 40 %
Charge Control 34 Charge Cfg 92 CV Degrade Threshold1 U2 0 32767 50 mV
102

方案用户指南
Preliminary SH366006 SBS
Charge Control 34 Charge Cfg 94 CV Degrade Threshold2 U2 0 32767 100 mV
Charge Control 34 Charge Cfg 96 CV Degrade Threshold3 U2 0 32767 250 mV
Charge Control 34 Charge Cfg 98 CV Degrade Threshold4 U2 0 32767 400 mV
Charge Control 34 Charge Cfg 100 CCC Current Threshold U2 0 32767 1817 mA
Charge Control 34 Charge Cfg 102 CCC Voltage Threshold U2 0 32767 4350 mV
RSOC Keeping Exit
Charge Control 34 Charge Cfg 104 U2 0 32767 100 mA
Current
RSOC Keeping Exit
Charge Control 34 Charge Cfg 106 U2 0 32767 20 mA
Current2
Charge Control 34 Charge Cfg 108 RSOC Keeping Exit Time U1 0 255 30 Sec
Charge Control 34 Charge Cfg 109 RSOC Keeping Time U1 0 255 96 hour
Charge Control 34 Charge Cfg 110 SM Temperature1 U2 2331 4031 3021 0.1°K
Charge Control 34 Charge Cfg 112 SM Temperature2 U2 2331 4031 3131 0.1°K
Charge Control 34 Charge Cfg 114 SM1 Time Threshold U2 0 65535 720 hour
Charge Control 34 Charge Cfg 116 SM2 Time Threshold U2 0 65535 480 hour
Charge Control 34 Charge Cfg 118 SM3 Time Threshold U2 0 65535 240 hour
Charge Control 34 Charge Cfg 120 SM1 Voltage Threshold U2 0 32767 4250 mV
Charge Control 34 Charge Cfg 122 SM2 Voltage Threshold U2 0 32767 4100 mV
Charge Control 34 Charge Cfg 124 SM3 Voltage Threshold U2 0 32767 3950 mV
表46 DataFlash 配置(接上)
103

方案用户指南
Preliminary SH366006 SBS
数据
类型 子类号 子类 偏移量 名称 最小值 最大值. 默认值 单位
类型
Charge Control 34 Charge Cfg 126 SM1 CV Degrade Threshold U1 0 255 20 mV
Charge Control 34 Charge Cfg 127 SM2 CV Degrade Threshold U1 0 255 50 mV
Charge Control 34 Charge Cfg 128 SM3 CV Degrade Threshold U1 0 255 80 mV
Block
Charge Control 34 Charge Cfg 129 Reserved - - - -
23
Charge Control 36 Termination Cfg 0 Taper Current I2 0 32767 182 mA
Charge Control 36 Termination Cfg 2 Taper Voltage U2 0 32767 50 mV
Charge Control 36 Termination Cfg 4 TCA Clear % U1 0 100 95 %
Charge Control 36 Termination Cfg 5 FC Clear % U1 0 100 98 %
Charge Control 37 Cell Balancing Cfg 0 Min Cell Deviation U2 0 65535 700 s/mAh
SBS Configuration 48 Data 0 Rem Cap Alarm U2 0 32767 363 mAh
SBS Configuration 48 Data 2 Rem Energy Alarm U2 0 32767 409 cWh
SBS Configuration 48 Data 4 Rem Time Alarm U2 0 65535 10 min
SBS Configuration 48 Data 6 Init Battery Mode H2 0x0000 0xffff 0x6020 hex
SBS Configuration 48 Data 8 Init Mfg Status H2 0x0000 0xffff 0x0010 hex
SBS Configuration 48 Data 10 Design Voltage U2 0 32767 11250 mV
SBS Configuration 48 Data 12 Spec Info H2 0x0000 0xffff 0x0031 hex
Day+
Mo*32+
SBS Configuration 48 Data 14 Manuf Date H2 0 0xffff 4EC6 (Yr-
1980)*
256
SBS Configuration 48 Data 16 Serial Number H2 0x0000 0xffff 0x0001 hex
SBS Configuration 48 Data 18 Cycle Count U2 0 65535 0 num
SBS Configuration 48 Data 20 CC Precentage U1 0 100 90 %
SBS Configuration 48 Data 21 CF MaxError Limit U1 0 100 100 %
SBS Configuration 48 Data 22 Design Capacity U2 0 65535 3635 mAh
SBS Configuration 48 Data 24 Design Energy U2 0 65535 4090 cWh
SBS Configuration 48 Data 26 Device Chemistry S5 - - LION -
SBS Configuration 48 Data 31 Manuf Name S21 - - Sinowealth -
SBS Configuration 48 Data 52 Device Name S21 - - SH366006 -
SBS Configuration 49 Configuration 0 TDA Set % U1 -1 100 0 %
SBS Configuration 49 Configuration 1 TDA Clear % U1 -1 100 1 %
SBS Configuration 49 Configuration 2 FD Set % U1 -1 100 0 %
104

方案用户指南
Preliminary SH366006 SBS
SBS Configuration 49 Configuration 3 FD Clear % U1 -1 100 1 %
SBS Configuration 49 Configuration 4 TDA Set Volt U2 0 32767 3300 mV
SBS Configuration 49 Configuration 6 TDA Clear Volt U2 0 32767 3350 mV
SBS Configuration 51 DBPT Cfg 0 SPP Max C Rate U1 0 255 14 0.1C
SBS Configuration 51 DBPT Cfg 1 MPP Max C Rate U1 0 255 27 0.1C
SBS Configuration 51 DBPT Cfg 2 Pack Resistance U2 0 32767 0 mOhm
SBS Configuration 51 DBPT Cfg 4 System Resistance U2 0 32767 0 mOhm
Lifetimes 52 Lifetime Data 0 Total Usage Time U2 0 65535 0 hour
Lifetimes 52 Lifetime Data 2 SM1 Continuous Time U2 0 65535 0 hour
Lifetimes 52 Lifetime Data 4 SM2 Continuous Time U2 0 65535 0 hour
Lifetimes 52 Lifetime Data 6 SM3 Continuous Time U2 0 65535 0 hour
Lifetimes 52 Lifetime Data 8 Cell1 Max Voltage U2 0 32767 0 mV
Lifetimes 52 Lifetime Data 10 Cell2 Max Voltage U2 0 32767 0 mV
Lifetimes 52 Lifetime Data 12 Cell3 Max Voltage U2 0 32767 0 mV
Lifetimes 52 Lifetime Data 14 Cell4 Max Voltage U2 0 32767 0 mV
Lifetimes 52 Lifetime Data 16 Cell1 Min Voltage U2 0 32767 32767 mV
Lifetimes 52 Lifetime Data 18 Cell2 Min Voltage U2 0 32767 32767 mV
Lifetimes 52 Lifetime Data 20 Cell3 Min Voltage U2 0 32767 32767 mV
Lifetimes 52 Lifetime Data 22 Cell4 Min Voltage U2 0 32767 32767 mV
表46 DataFlash 配置(接上)
105

方案用户指南
Preliminary SH366006 SBS
偏移 数据
类型 子类号 子类 名称 最小值. 最大值. 默认值 单位
量 类型
Lifetimes 52 Lifetime Data 24 Max Delta Cell Voltage U2 0 32767 0 mV
Lifetimes 52 Lifetime Data 26 Max Charge Current U2 0 32767 0 mA
Lifetimes 52 Lifetime Data 28 Max Discharge Current U2 -32768 0 0 mA
Lifetimes 52 Lifetime Data 30 Max Avg Dsg Current U2 -32768 0 0 mA
Lifetimes 52 Lifetime Data 32 Max Avg Dsg Power U2 -32768 0 0 mA
Lifetimes 52 Lifetime Data 34 Max Cell Temperature I1 -128 127 -128 ℃
Lifetimes 52 Lifetime Data 35 Min Cell Temperature I1 -128 127 127 ℃
Lifetimes 52 Lifetime Data 36 Max Delta Cell Temp I1 -128 127 0 ℃
Lifetimes 52 Lifetime Data 37 Max FET Temperature I1 -128 127 0 ℃
Lifetimes 52 Lifetime Data 38 No Of COV Events U2 0 32767 0 -
Lifetimes 52 Lifetime Data 40 Last COV Event U2 0 32767 0 -
Lifetimes 52 Lifetime Data 42 No Of CUV Events U2 0 32767 0 -
Lifetimes 52 Lifetime Data 44 Last CUV Event U2 0 32767 0 -
Lifetimes 52 Lifetime Data 46 No Of OCD1 Events U2 0 32767 0 -
Lifetimes 52 Lifetime Data 48 Last OCD1 Event U2 0 32767 0 -
Lifetimes 52 Lifetime Data 50 No Of OCD2 Events U2 0 32767 0 -
Lifetimes 52 Lifetime Data 52 Last OCD2 Event U2 0 32767 0 -
Lifetimes 52 Lifetime Data 54 No Of OCC1 Events U2 0 32767 0 -
Lifetimes 52 Lifetime Data 56 Last OCC1 Event U2 0 32767 0 -
Lifetimes 52 Lifetime Data 58 No Of OCC2 Events U2 0 32767 0 -
Lifetimes 52 Lifetime Data 60 Last OCC2 Event U2 0 32767 0 -
Lifetimes 52 Lifetime Data 62 No Of AOLD Events U2 0 32767 0 -
Lifetimes 52 Lifetime Data 64 Last AOLD Event U2 0 32767 0 -
Lifetimes 52 Lifetime Data 66 No Of SCD Events U2 0 32767 0 -
Lifetimes 52 Lifetime Data 68 Last SCD Event U2 0 32767 0 -
Lifetimes 52 Lifetime Data 70 No Of SCC Events U2 0 32767 0 -
Lifetimes 52 Lifetime Data 72 Last SCC Event U2 0 32767 0 -
Lifetimes 52 Lifetime Data 74 No Of OTC Events U2 0 32767 0 -
Lifetimes 52 Lifetime Data 76 Last OTC Event U2 0 32767 0 -
Lifetimes 52 Lifetime Data 78 No Of OTD Events U2 0 32767 0 -
Lifetimes 52 Lifetime Data 80 Last OTD Event U2 0 32767 0 -
Lifetimes 52 Lifetime Data 82 No Of OTF Events U2 0 32767 0 -
106

方案用户指南
Preliminary SH366006 SBS
Lifetimes 52 Lifetime Data 84 Last OTF Event U2 0 32767 0 -
System Data 58 Manufacturer Info 0 Manufacturer Info A Length U1 0 32 32 -
System Data 58 Manufacturer Info 1 Manufacturer Info Block A01 H1 0 0xff 30 hex
System Data 58 Manufacturer Info 2 Manufacturer Info Block A02 H1 0 0xff 31 hex
System Data 58 Manufacturer Info 3 Manufacturer Info Block A03 H1 0 0xff 32 hex
System Data 58 Manufacturer Info 4 Manufacturer Info Block A04 H1 0 0xff 33 hex
System Data 58 Manufacturer Info 5 Manufacturer Info Block A05 H1 0 0xff 34 hex
System Data 58 Manufacturer Info 6 Manufacturer Info Block A06 H1 0 0xff 35 hex
System Data 58 Manufacturer Info 7 Manufacturer Info Block A07 H1 0 0xff 36 hex
System Data 58 Manufacturer Info 8 Manufacturer Info Block A08 H1 0 0xff 37 hex
System Data 58 Manufacturer Info 9 Manufacturer Info Block A09 H1 0 0xff 38 hex
System Data 58 Manufacturer Info 10 Manufacturer Info Block A10 H1 0 0xff 39 hex
System Data 58 Manufacturer Info 11 Manufacturer Info Block A11 H1 0 0xff 41 hex
System Data 58 Manufacturer Info 12 Manufacturer Info Block A12 H1 0 0xff 42 hex
System Data 58 Manufacturer Info 13 Manufacturer Info Block A13 H1 0 0xff 43 hex
System Data 58 Manufacturer Info 14 Manufacturer Info Block A14 H1 0 0xff 44 hex
System Data 58 Manufacturer Info 15 Manufacturer Info Block A15 H1 0 0xff 45 hex
System Data 58 Manufacturer Info 16 Manufacturer Info Block A16 H1 0 0xff 46 hex
System Data 58 Manufacturer Info 17 Manufacturer Info Block A17 H1 0 0xff 46 hex
System Data 58 Manufacturer Info 18 Manufacturer Info Block A18 H1 0 0xff 45 hex
表46 DataFlash 配置(接上)
107

方案用户指南
|     | Preliminary |                                       SH366006 SBS |     |     |       |       |      |     |
| --- | ----------- | -------------------------------------------------- | --- | --- | ----- | ----- | ---- | --- |
|     |             |                                                    |     |     |       |       |      |     |
|     |             |                                                    | 偏移  |     | 数据    |       |      |     |
| 类型  | 子类号         | 子类                                                 |     | 名称  | 最小值.  | 最大值.  | 默认值  | 单位  |
|     |             |                                                    | 量   |     | 类型    |       |      |     |
System Data  58  Manufacturer Info  19  Manufacturer Info Block A19  H1  0  0xff  44  hex
System Data  58  Manufacturer Info  20  Manufacturer Info Block A20  H1  0  0xff  43  hex
System Data  58  Manufacturer Info  21  Manufacturer Info Block A21  H1  0  0xff  42  hex
System Data  58  Manufacturer Info  22  Manufacturer Info Block A22  H1  0  0xff  41  hex
System Data  58  Manufacturer Info  23  Manufacturer Info Block A23  H1  0  0xff  39  hex
System Data  58  Manufacturer Info  24  Manufacturer Info Block A24  H1  0  0xff  38  hex
System Data  58  Manufacturer Info  25  Manufacturer Info Block A25  H1  0  0xff  37  hex
System Data  58  Manufacturer Info  26  Manufacturer Info Block A26  H1  0  0xff  36  hex
System Data  58  Manufacturer Info  27  Manufacturer Info Block A27  H1  0  0xff  35  hex
System Data  58  Manufacturer Info  28  Manufacturer Info Block A28  H1  0  0xff  34  hex
System Data  58  Manufacturer Info  29  Manufacturer Info Block A29  H1  0  0xff  33  hex
System Data  58  Manufacturer Info  30  Manufacturer Info Block A30  H1  0  0xff  32  hex
System Data  58  Manufacturer Info  31  Manufacturer Info Block A31  H1  0  0xff  31  hex
System Data  58  Manufacturer Info  32  Manufacturer Info Block A32  H1  0  0xff  30  hex
Configuration  64  Registers  0  Operation Cfg A  H2  0x0000  0xffff  0x0220  hex
Configuration  64  Registers  2  Operation Cfg B  H2  0x0000  0xffff  0x0C60  hex
Configuration  64  Registers  4  Operation Cfg C  H2  0x0000  0xffff  0x2301  hex
Configuration  64  Registers  6  Protection Cfg A  H2  0x0000  0xffff  0x303F  hex
Configuration  64  Registers  8  Protection Cfg B  H2  0x0000  0xffff  0x0C01  hex
Configuration  64  Registers  10  PF Enable Cfg A  H2  0x0000  0xffff  0x0000  hex
Configuration  64  Registers  12  PF Enable Cfg B  H2  0x0000  0xffff  0x0000  hex
Configuration  64  Registers  14  FuseBlow Cfg A  H2  0x0000  0xffff  0x0000  hex
Configuration  64  Registers  16  FuseBlow Cfg B  H2  0x0000  0xffff  0x0000  hex
Configuration  64  Registers  18  Min Blow Fuse Voltage  U2  0  32767  3500  mV
Configuration  64  Registers  20  Fuse Blow Time  U1  0  255  40  Sec
Power  68  Power  0   Flash Update OK Voltage  U2  5500  32767  5500  mV
Power  68  Power  2  Shutdown Voltage  U2  0  32767  2600  mV
| Power  | 68  | Power  | 4   | Shutdown Time  | U1  0  | 255  | 5   | s   |
| ------ | --- | ------ | --- | -------------- | ------ | ---- | --- | --- |
Power  68  Power  5  Charger Present  U2  0  32767  5000  mV
| Power  | 68  | Power  | 7   | Sleep Current    | I2  0  | 32767  | 10  | mA   |
| ------ | --- | ------ | --- | ---------------- | ------ | ------ | --- | ---- |
| Power  | 68  | Power  | 9   | Sleep Wait Time  | U1  0  | 255    | 5   | Sec  |
Power  68  Power  10  Wake Current Reg  H1  0x00  0xff  0x00  hex
| Power  | 68  | Power  | 11  | Term Voltage  | U2  0  | 32767  | 9000  | mV  |
| ------ | --- | ------ | --- | ------------- | ------ | ------ | ----- | --- |
108

方案用户指南
Preliminary SH366006 SBS
Fusion Gauging 79 Configuration 0 Load Select U1 0 255 3 -
Fusion Gauging 79 Configuration 1 Load Mode U1 0 255 1 -
Fusion Gauging 79 Configuration 2 User-Rate-mA U2 0 9000 2040 mA
Fusion Gauging 79 Configuration 4 User-Rate-mW U2 0 32767 2250 cW
Fusion Gauging 79 Configuration 6 Reserve Cap-mAh U2 0 9000 50 mAh
Fusion Gauging 79 Configuration 8 Reserve Cap-mWh U2 0 32000 15 cWh
Block
Fusion Gauging 80 Algorithm Class A 0 Algorithm Data - - - -
250
Fusion Gauging 81 Current Thresholds 0 Dsg Current Threshold I2 -32768 32767 50 mA
Fusion Gauging 81 Current Thresholds 2 Chg Current Threshold I2 -32768 32767 50 mA
Fusion Gauging 81 Current Thresholds 4 Quit Current I2 -32768 32767 20 mA
Fusion Gauging 81 Current Thresholds 6 Dsg Relax Time U1 0 255 5 Sec
Fusion Gauging 81 Current Thresholds 7 Chg Relax Time U1 0 255 2 Sec
Fusion Gauging 82 State 0 QCell0 U2 0 32767 2950 mAh
Fusion Gauging 82 State 2 QCell1 U2 0 32767 2950 mAh
Fusion Gauging 82 State 4 QCell2 U2 0 32767 2950 mAh
Fusion Gauging 82 State 6 QCell3 U2 0 32767 2950 mAh
Fusion Gauging 82 State 8 FG status H1 0 0xff 0x00 hex
Block
Fusion Gauging 83 Algorithm Class B 0 Algorithm Data - - - -
222
表46 DataFlash 配置(接上)
109

方案用户指南
Preliminary SH366006 SBS
数据
类型 子类号 子类 偏移 名称 最小值. 最大值. 默认值 单位
类型
Block
Fusion Gauging 84 Algorithm Class C 0 Algorithm Data - - - -
24
Block
Fusion Gauging 87 Algorithm Class D 0 Algorithm Data - - - -
14
Block
Fusion Gauging 88 Algorithm Class E 0 Algorithm Data - - - -
31
Block
Fusion Gauging 89 Algorithm Class F 0 Algorithm Data - - - -
31
Block
Fusion Gauging 90 Algorithm Class G 0 Algorithm Data - - - -
31
Block
Fusion Gauging 91 Algorithm Class H 0 Algorithm Data - - - -
31
Block
Fusion Gauging 92 Algorithm Class I 0 Algorithm Data - - - -
1
Block
Fusion Gauging 93 Algorithm Class J 0 Algorithm Data - - - -
1
Block
Fusion Gauging 94 Algorithm Class K 0 Algorithm Data - - - -
1
Block
Fusion Gauging 95 Algorithm Class L 0 Algorithm Data - - - -
1
PF Status 96 PF Event Data 0 PF Status 1 High H2 0 0xffff 0 hex
PF Status 96 PF Event Data 2 PF Status 1 Low H2 0 0xffff 0 hex
PF Status 96 PF Event Data 4 PF Status 2 High H2 0 0xffff 0 hex
PF Status 96 PF Event Data 6 PF Status 2 Low H2 0 0xffff 0 hex
PF Status 96 PF Event Data 8 PF Cell1 Voltage U2 0 32767 0 mV
PF Status 96 PF Event Data 10 PF Cell2 Voltage U2 0 32767 0 mV
PF Status 96 PF Event Data 12 PF Cell3 Voltage U2 0 32767 0 mV
PF Status 96 PF Event Data 14 PF Cell4 Voltage U2 0 32767 0 mV
PF Status 96 PF Event Data 16 PF Pack Voltage U2 0 32767 0 mV
PF Status 96 PF Event Data 18 PF Current I2 -32768 32767 0 mA
PF Status 96 PF Event Data 20 PF TS1 Temperature U2 0 4031 0 0.1°K
PF Status 96 PF Event Data 22 PF TS2Temperature U2 0 4031 0 0.1°K
PF Status 96 PF Event Data 24 PF TS3 Temperature U2 0 4031 0 0.1°K
PF Status 96 PF Event Data 26 PF TS4Temperature U2 0 4031 0 0.1°K
Calibrate 104 Data 0 CC Gain F4 0.1 4 0.959106 -
Calibrate 104 Data 4 Cell1 Voltage Gain U2 0 65535 16574 -
Calibrate 104 Data 6 Cell2 Voltage Gain U2 0 65535 16558 -
110

方案用户指南
|     | Preliminary |                                       SH366006 SBS |     |     |     |     |     |
| --- | ----------- | -------------------------------------------------- | --- | --- | --- | --- | --- |
|     |             |                                                    |     |     |     |     |     |
Calibrate  104  Data  8  Cell3 Voltage Gain  U2  0  65535  16552  -
Calibrate  104  Data  10  Cell4 Voltage Gain  U2  0  65535  16543  -
Calibrate  104  Data  12  AFE Pack Gain  U2  0  65535  1.030029  uv/cnt
Calibrate  104  Data  14  Board Offset  I2  -32768  32767  -2  -
Calibrate  104  Data  16  Ext1 Temp Offset  I1  -128  127  0  -
Calibrate  104  Data  17  Ext2 Temp Offset  I1  -128  127  0  -
Calibrate  104  Data  18  Ext3 Temp Offset  I1  -128  127  0  -
Calibrate  104  Data  19  Ext4 Temp Offset  I1  -128  127  0  -
| Calibrate  | 107  | Current  | 0   | Deadb和  | U1  0  | 255  | 5  mA  |
| ---------- | ---- | -------- | --- | ------- | ------ | ---- | ------ |
Calibrate  107  Current  1  CC Deadb和 Reg  H1  0  0x03  0x02  hex
| IATA  | 108  | IATA Store  | 0   | IATA Flag  | H1  0  | 0xff   | 0  hex  |
| ----- | ---- | ----------- | --- | ---------- | ------ | ------ | ------- |
| IATA  | 108  | IATA Store  | 1   | IATA RC    | U2  0  | 32767  | 0  mAh  |
| IATA  | 108  | IATA Store  | 3   | IATA FCC   | U2  0  | 32767  | 0  mAh  |
| IATA  | 108  | IATA Store  | 5   | IATA RE    | U2  0  | 32767  | 0  cWh  |
108
| IATA  |     | IATA Store  | 7   | IATA FCE  | U2  0  | 32767  | 0  cWh  |
| ----- | --- | ----------- | --- | --------- | ------ | ------ | ------- |
表46 DataFlash 配置(接上)
Note: U1 – unsigned char; U2 – unsigned int; U4 – unsigned double word; I1 – signed char; I2 – signed int; H1 – hexadecimal unsigned char; H2 –
hexadecimal unsigned int; H4 – hexadecimal unsigned double word; F4 – float double word; Blockn – bolck algorithm sealed data, n bytes; Sn –
string, n bytes.
111

方案用户指南
Preliminary SH366006 SBS
7. 低功耗模式
根据SH366006工作状态的不同，可分为休眠模式和掉电模式两种低功耗模式。
7.1 休眠模式
7.1.1 设备休眠模式
系统端的电池可移除和不可移除决定了 SH366006 进入休眠模式有两种方式。只有不可移除电池进入休眠模式下才能选择放电
MOS打开或充放电MOS都打开。
在电池可移除的系统里([NR]=0)，若以下的条件都能满足 SH366006在充放电 MOS关闭的情况下也能进入休眠模式，任一条件不
满足时就退出休眠模式。条件如下:
1) PRES 输入为高([PRES] = 0), 2) Operation Cfg A[SLEEP] 置位, 3) |Current()| ≤ Sleep Current, 4) 无 [AOCD], [SCC], [SCD]发生在
SafetyStatus()中, 5) 无 PFStatus() 置位, 6) OperationStatus[SDM] = 0, 7) SMBus 低电平或无通信持续Sleep Wait Time。
在电池不可移除系统里([NR] = 1), 若以下条件都能满足SH366006进入休眠模式，任一条件不满足时就退出休眠模式。条件如下：
1)Operation Cfg A[SLEEP] 置位, 2) |Current()| ≤ Sleep Current, 3) 无 [AOCD], [SCC], [SCD]在SafetyStatus()中置位, 4) 无PFStatus()置
位, 5) OperationStatus[SDM] = 0, 和 6) SMBus低电平或无通信持续Sleep Wait Time.。
当进入休眠模式时, SH366006能选择只打开放电MOS (SLEEPCHG =0)或同时打开充放电/预充MOS(SLEEPCHG =1)。
在休眠模式下， SH366006周期性地测量电压，温度，电流和更新剩余容量(RemCap)。
NR SLEEPCHG 低功耗状态 进入休眠模式的条件 退出条件
1. PRES输入为高
2. Operation Cfg A[SLEEP] 置位
3. (|Current()| ≤ Sleep Current)
4. 在 SafetyStatus()中没有 [AOCD], [SCC], [SCD]置位
0 X CHG 和DSG MOS都关闭 5. PFStatus()中没有旗标 置位 任一条件不满足
6. OperationStatus[SDM] = 0
7. 如果Operation Cfg A[ISS] = 0，SMBus保持低电平持续
Sleep Wait Time 时间或当Operation Cfg A[ISS] = 1时，在
Sleep Wait Time时间内无通信或收到ManufacturerAccess
Sleep命令。
1. Operation Cfg A[SLEEP]置位
充电 MOS 和 预充MOS关闭
1 0
2. (|Current()| ≤ Sleep Current)
放电MOS打开
3. 在SafetyStatus() 中没有[AOCD], [SCC], [SCD] 置位
4. PFStatus() 没有旗标置位
任一条件不满足
5. OperationStatus[SDM] = 0
1 1 所有MOS都打开 6. 如果Operation Cfg A[ISS] = 0，SMBus保持低电平持续
Sleep Wait Time 时间或当Operation Cfg A[ISS] = 1时，在
Sleep Wait Time时间内无通信或收到ManufacturerAccess
Sleep命令。
表47 休眠模式表
112

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |     |     |
| ----------- | -------------------------------------------------- | --- | --- | --- | --- |
|             |                                                    |     |     |     |     |
7.1.2  在系统端休眠模式
SH366006 提供可移除电池(Operation Cfg B [NR] = 0)在系统里进入休眠模式的选项。当 Operation CfgA 的[ISS]等于 1，即使
OperationStatus()[PRES] 等于1，设备仍会进入休眠模式。这个选项仅仅忽视了PRES脚的状态。另外， SMBus低电平或者不通讯，且
持续Sleep Wait Time后都能进入休眠模式（所有其他的休眠条件必须满足）。
当[NR] = 0时, 若[SLEEPCHG] = 1，充电MOS和预充MOS在休眠模式下保持打开, 但如果电池包移出系统，由于系统接入的优先
级比[SLEEPCHG]高，充电MOS会关闭。
7.2  掉电模式
7.2.1 基于电压进入掉电模式
为了最小化功耗和避免耗尽电量，SH366006可以配置在可编程的电池电压阈值下掉电。
| 状态  |     | 条件  |     | 功能  |     |
| --- | --- | --- | --- | --- | --- |
使能  Min cell voltage < Shutdown Voltage   OperationStatus[SDV] = 1
Min cell voltage < Shutdown Voltage保持 Shutdown Time
| 触发  |     |     | 关闭 DSG FET  |     |     |
| --- | --- | --- | ----------- | --- | --- |
的时间
| 关闭  | Pack端引脚的电压 < Charger Present  |     | SH366006 进入掉电模式  |     |     |
| --- | ----------------------------- | --- | ---------------- | --- | --- |
OperationStatus[SDV] = 0
| 退出  | Pack端引脚的电压> 5V  |     |     |     |     |
| --- | --------------- | --- | --- | --- | --- |
SH366006 返回正常模式
7.2.2 基于命令进入掉电模式
当SH366006接受到ManufacturerAccess ()或ManufacturerBlockAccess ()的掉电命令(0x0010)时，OperationStatus() [SDM]置位并关闭
所有 FET。如果 PackVoltage < Charger Present，则 SH366006 进入掉电模式。如果 SH366006 处于加密模式，该功能要求指令
manufaceraccess()在 5秒的时间内连续发送两次。如果 SH366006在两次接受命令之间接受到其它命令或者两次接受掉电命令的总时间
超过5s，则取消掉电命令。 如果OperationStatus() [SDM]清除且Pack 端引脚的电压>5V,则SH366006返回正常模式。
当配置了Operation Cfg A中的[IATAEN]标志时，该命令对IATA_Shutdown命令也适用。SH366006可在进入掉电模式前保存当前容
量。
113

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |     |     |     |
| ----------- | -------------------------------------------------- | --- | --- | --- | --- | --- |
|             |                                                    |     |     |     |     |     |
8. 电气特性
8.1 绝对极限参数
|                     | 管脚  | 最小值   | 最大值      | 单位  | 备注  |     |
| ------------------- | --- | ----- | -------- | --- | --- | --- |
| BAT、VPACK、VC1、VCCH  |     | -0.3  | 29       | V   |     |     |
| CHG                 |     | -0.3  | 29       | V   |     |     |
| OD                  |     | -0.3  | 29       | V   |     |     |
| DSG                 |     | -0.3  | 29       | V   |     |     |
| VC2-VC4             |     | -0.3  | 29       | V   |     |     |
| VC5                 |     | -0.3  | 4        | V   |     |     |
| ARS1，ARS2，RS1，RS2   |     | -1    | 1        | V   |     |     |
| VDD，VDD2            |     |       |          |     |     |     |
|                     |     | -0.3  | 7        | V   |     |     |
| SMBC，SBMD           |     | -0.3  | 7        | V   |     |     |
| 其他 IO               |     | -0.3  | VDD+0.3  | V   |     |     |
| 工作温度                |     | -40   | 85       | C   |     |     |
114

方案用户指南
|     |     | Preliminary |                                       SH366006 SBS |     |     |     |     |     |     |
| --- | --- | ----------- | -------------------------------------------------- | --- | --- | --- | --- | --- | --- |
|     |     |             |                                                    |     |     |     |     |     |     |
8.2 DC 特征参数
|     |     |     |     | 典型   | 最大  |     |     |     |     |
| --- | --- | --- | --- | ---- | --- | --- | --- | --- | --- |
| 符号  |     |     | 特性  | 最小值  | 单位  |     |     | 备注  |     |
值  值
Main Power
V
| BAT  |     |     | 工作电压  | 6   |   25  | V   |     |     |     |
| ---- | --- | --- | ----- | --- | ----- | --- | --- | --- | --- |
V
VPACK
| I   |     |     | 工作电流  |   300  |     | uA    |     |     |     |
| --- | --- | --- | ----- | ------ | --- | ----- | --- | --- | --- |
OP
|       |     |     |        |   150  |     | uA  CHG ON，DSG ON  |     |     |     |
| ----- | --- | --- | ------ | ------ | --- | ------------------ | --- | --- | --- |
| I     |     |     | 低功耗电流  |        |     |                    |     |     |     |
| SLEEP |     |     |        |        |     | CHG OFF，DSG ON     |     |     |     |
|       |     |     |        |   120  |     | uA                 |     |     |     |
| I     |     |     | 掉电电流   |   0.1  |     | uA                 |     |     |     |
SHUTDOWN
LDO
|        |     |     | LDO输出  |         |     | 8.0V < V        | BAT |  or V VPACK  <25V,I | LOAD   |
| ------ | --- | --- | ------ | ------- | --- | --------------- | --- | ------------------- | ------ |
| V DD   |     |     |        | -4%  3  | 2%  | V               |     |                     |        |
|        |     |     |        |         |     | <25mA, TA = -40 |     | C to 85             | C      |
|        |     |     |        |         |     | 6.5V < V        |     |  or V  <8V I        |  <     |
| V      |     |     | LDO输出  | -9%  3  | 2%  | V               | BAT | VPACK               | LOAD   |
| DD     |     |     |        |         |     | 25mA, TA = -40  |     | C to 85             | C      |
|        |     |     |        |         |     | 5.4V < V        |     |  or V  <6.5V, I     |        |
|        |     |     | LDO输出  |         |     |                 | BAT | VPACK               | LOAD   |
| V DD   |     |     |        | -9%  3  | 2%  | V               |     |                     |        |
|        |     |     |        |         |     | <16mA, TA = -40 |     | C to 85             | C      |
|        |     |     |        |         |     | 4.5V < V        |     |  or V  <25V I       |  <     |
| V      |     |     | LDO输出  | -2%  3  | 2%  | V               | BAT | VPACK               | LOAD   |
| DD     |     |     |        |         |     | 2mA, TA = -40   |     | C to 85             | C      |
ΔV   LDO温度稳定性    ±0.2    %  Iout = 2mA, TA = -40  C to 85  C
TEMP
| ΔV      |     |     | LDO负载能力  |   7   | 15   | mV  0.1mA< I |       |  <2mA           |     |
| ------- | --- | --- | -------- | ----- | ---- | ------------ | ----- | --------------- | --- |
| VDDLOAD |     |     |          |       |      |              | LOAD  |                 |     |
| ΔV      |     |     | LDO负载能力  |   40  | 100  | mV  0.1mA< I |       | <25mA           |     |
| VDDLOAD |     |     |          |       |      |              | LOAD  |                 |     |
| ΔI      |     |     | LDO负载能力  |   3   | 10   | mV  5.4V<V   |       | <25V, I  = 2mA  |     |
| LINE    |     |     |          |       |      |              | BAT   | LOAD            |     |
Current Detect
| V   |     | 电流检测阈值（含正负电流）  |     | 1   | -  13.8  | mV  TA = 25℃  |     |     |     |
| --- | --- | -------------- | --- | --- | -------- | ------------- | --- | --- | --- |
CH
WAKEN=1，RSNS1:RSNS0=00B，
|     |     |     |     | 0.5  1.4  | 2.6  | mV  |     |     |     |
| --- | --- | --- | --- | --------- | ---- | --- | --- | --- | --- |
TA = 25℃
WAKEN=1，RSNS1:RSNS0=01B
|     |     |     |     | 1.8  3.0  | 4.2  | mV  |     |     |     |
| --- | --- | --- | --- | --------- | ---- | --- | --- | --- | --- |
TA = 25℃
| V   |     |     | 电流检测阈值精度  |     |     |     |     |     |     |
| --- | --- | --- | --------- | --- | --- | --- | --- | --- | --- |
CH_ACR
WAKEN=1，RSNS1:RSNS0 =10B
|     |     |     |     | 4.6  6.0  | 7.4  | mV  |     |     |     |
| --- | --- | --- | --- | --------- | ---- | --- | --- | --- | --- |
TA = 25℃
WAKEN=1，RSNS1:RSNS0=11B，
|     |     |     |     | 10.2  12.0  | 13.8  | mV  |     |     |     |
| --- | --- | --- | --- | ----------- | ----- | --- | --- | --- | --- |
TA = 25℃
| V   |     | 电流检测阈值温度漂移  |     | -  0.5  | 0.8  %/℃  |     |     |     |     |
| --- | --- | ----------- | --- | ------- | --------- | --- | --- | --- | --- |
CH_TCO
电流检测唤醒时间
| t WAKE   |     |     |     | -  0.5  | 1   | ms  |     |     |     |
| -------- | --- | --- | --- | ------- | --- | --- | --- | --- | --- |
115

方案用户指南
Preliminary                                       SH366006 SBS
|     |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | --- |
8.3 AC 特征参数
| 参数  | 特性  |     | 最小值  典型值  | 最大值  单位  |     | 备注  |     |
| --- | --- | --- | --------- | -------- | --- | --- | --- |
Main Power
ADC工作频率
| f AD   |         |     |   65.535  |   kHz      |     |     |     |
| ------ | ------- | --- | --------- | ---------- | --- | --- | --- |
| f      | RC工作频率  |     |   8.388   | ±2%  MHz   |     |     |     |
RC
SMBus
SMBus通讯频率
| f SMB   |               |     | 10     | 100  kHz  |       |     |     |
| ------- | ------------- | --- | ------ | --------- | ----- | --- | --- |
| t       | 停止和起始间总线空闲时间  |     | 4.7    |           | μs    |     |     |
BUF
| t   | 时钟低电平时间  |     | 4.7    |     | μs    |     |     |
| --- | -------- | --- | ------ | --- | ----- | --- | --- |
LOW
时钟高电平时间
| t HIGH   |         |     | 4.0    | 50  | μs    |     |     |
| -------- | ------- | --- | ------ | --- | ----- | --- | --- |
| t        | 数据保持时间  |     | 300    |     | ns    |     |     |
HD: DAT
| t   | 数据建立时间  |     | 250    |     | ns    |     |     |
| --- | ------- | --- | ------ | --- | ----- | --- | --- |
SU: DAT
起始保持时间
| t HD: STA   |         |     | 4.0    |     | μs    |     |     |
| ----------- | ------- | --- | ------ | --- | ----- | --- | --- |
| t           | 起始建立时间  |     | 4.7    |     | μs    |     |     |
SU: STA
| t   | 停止建立时间  |     | 4.0    |     | μs    |     |     |
| --- | ------- | --- | ------ | --- | ----- | --- | --- |
SU: STO
| t   | 时钟/数据上升时间  |     | -  -  | 1000  | ns  (V  – 0.15V) to (V |           | + 0.15V)  |
| --- | ---------- | --- | ----- | ----- | ---------------------- | --------- | --------- |
| R   |            |     |       |       | ILMAX                  |           | IHMIN     |
| t   | 时钟/数据下降时间  |     |       | 300   | ns  0.9V  to (V        |  – 0.15)  |           |
| F   |            |     |       |       | DD                     | ILMAX     |           |
时钟低电平超时时间
| t TIMEOUT |     |     |   25  |     | ms    |     |     |
| --------- | --- | --- | ----- | --- | ----- | --- | --- |
GPIO
| V   | SMBC,SMBD  |     | -0.3    | 0.8  | V    |     |     |
| --- | ---------- | --- | ------- | ---- | ---- | --- | --- |
IL
| V   | SMBC,SMBD  |     | 2    | 6   | V    |     |     |
| --- | ---------- | --- | ---- | --- | ---- | --- | --- |
IH
| V       | 输出高电压      |     | 3.0  -  | 6.0  | V  FUSE，CL = 1nF， V |     |  = 4.5~25V  |
| ------- | ---------- | --- | ------- | ---- | ------------------- | --- | ----------- |
| OH      |            |     |         |      |                     |     | BAT         |
| V       | SMBD,SMBC  |     | 0       | 0.4  | V  I =7mA           |     |             |
| OL1     |            |     |         |      | OL1                 |     |             |
| V OL2   | LED0-LED4  |     | 0.8     | 1.2  | V  I OL2 =4mA       |     |             |
ADC
| R   | ADC输入阻抗  |     |   2.5  |   MΩ  | ADC Input Resist  |     |     |
| --- | -------- | --- | ------ | ----- | ----------------- | --- | --- |
AIN
AN0,AN1输入电压
| V AN0 ,V AN1 |         |     | 0       | 1    | V                     |     |     |
| ------------ | ------- | --- | ------- | ---- | --------------------- | --- | --- |
| RS1-RS2      | 差分输入电压  |     | -0.2    | 0.2  | V  RS1-RS2, RS2=AGND  |     |     |
MOSFET
VCn-VCn+1内部平衡电阻
| R         |            |     |   150     | ±50%  | Ω  VC-VC | = 2 V    |     |
| --------- | ---------- | --- | --------- | ----- | -------- | -------- | --- |
| BAL       |            |     |           |       | n        | n+1      |     |
|           | 放电FET开启电压  |     |           |       | V =V     | -V       | ，   |
|           |            |     |           |       | DSGON    | DSG PACK |     |
| V DSGON   |            |     | 7.5  9.4  | 11    | V        |          |     |
V  = 14V，VGS Resist =  10M
PACK
116

方案用户指南
|            | Preliminary |                                       SH366006 SBS |           |     |       |         |     |
| ---------- | ----------- | -------------------------------------------------- | --------- | --- | ----- | ------- | --- |
|            |             |                                                    |           |     |       |         |     |
| 充电FET开启电压  |             |                                                    |           |     | V =V  | -V ，    |     |
|            |             |                                                    |           |     | CHGON | CHG BAT |     |
| V          |             |                                                    | 7.5  9.4  | 11  | V     |         |     |
CHGON
V  = 14V，VGS Resist =10M
BAT
| 放电FET关闭电压  |     |     |       |      |             | ，           |     |
| ---------- | --- | --- | ----- | ---- | ----------- | ----------- | --- |
|            |     |     |       |      | V DSGOFF =V | DSG -V PACK |     |
| V          |     |     | -  -  | 0.2  | V           |             |     |
DSGOFF
V  = 14V
PACK
| 充电FET关闭电压  |     |     |       |      |             | ，          |     |
| ---------- | --- | --- | ----- | ---- | ----------- | ---------- | --- |
|            |     |     |       |      | V CHGOFF =V | CHG -V BAT |     |
| V          |     |     | -  -  | 0.2  | V           |            |     |
CHGOFF
V = 14V
BAT
| t   CHG 上升时间   |     |     | -  700  | 1500  | μs  C  = 4700pF， V | : V               | V +4V      |
| -------------- | --- | --- | ------- | ----- | ------------------ | ----------------- | ---------- |
| R              |     |     |         |       | L                  | CHG BAT           | BAT        |
| t   DSG上升时间    |     |     | -  700  | 1500  | μs  C  = 4700pF， V | : V               | V +4V      |
| R              |     |     |         |       | L                  | DSG PACK          | PACK       |
| CHG 下降时间       |     |     |         |       |  = 4700pF，V        |                   |            |
| t F            |     |     | -  40   | 200   | μs  C L            | CHG : V CHGON     | V BAT +1V  |
| t   DSG 下降时间   |     |     | -  40   | 200   | μs  C = 4700pF，V   | : V               | V +1V      |
| F              |     |     |         |       | L                  | DSG DSGON         | PACK       |
| t   FUSE 上升时间  |     |     | -  -    | 10    | μs  C  = 1nF，V     | (Fuse) : 10%~90%  |            |
| R              |     |     |         |       | L                  | OH                |            |

图11 SMBus 通讯示意图
117

方案用户指南
|     |     |     | Preliminary |                                       SH366006 SBS |     |     |     |     |     |     |     |     |     |
| --- | --- | --- | ----------- | -------------------------------------------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|     |     |     |             |                                                    |     |     |     |     |     |     |     |     |     |
9. 参考电路
|     |     |     |     |     |     |     | C1            | C2            |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | ------------- | ------------- | --- | --- | --- | --- | --- |
|     |     |     |     |     |     |     | 0.1uF/10%/25V | 0.1uF/10%/25V |     |     |     |     |     |
QB1SS84
|     |     |     |     |     |     |     | G R1 | R2  |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | ---- | --- | --- | --- | --- | --- | --- |
5.1kO/5%/50mW
|     |     |     |     |     |     |     | R3 D S 3MO/5%/50mW |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | --- | ------------------ | --- | --- | --- | --- | --- | --- |
300O/5%/1W
|     |     |     |     |     |     | F1          | Q2          | Q3             |         |             |     |     |     |
| --- | --- | --- | --- | --- | --- | ----------- | ----------- | -------------- | ------- | ----------- | --- | --- | --- |
|     |     |     |     |     |     |             | 1 S D 8     | 5              | D G 4   |             |     |     |     |
|     |     |     |     |     |     | FUSE        | 2 3 S D 6 7 | 6 7            | D S 2 3 |             |     |     |     |
|     |     |     |     |     |     | R4          | 4 S D 5     | 8              | D S 1   | R5          |     |     |     |
|     |     |     |     |     |     |             | G D         | D1             | D S     |             | Q4  |     |     |
|     |     |     |     |     |     | 3MO/5%/50mW | TPCC8073    | BAS16 TPCC8073 |         | 3MO/5%/50mW |     |     |     |
D S
|     |     |     |     |     |     | R6  |     |     |     | R8 R7 |     |     | C4  |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ----- | --- | --- | --- |
R9100O/5%/50mW 5.1KO/5%/50mW C3 5.1KO/5%/50mW G 2N7002 0.1uF/10%/25V
|     | R20         |     |     |     |     |     | 1uF/10%/25V |     | 10KO/5%/50mW |     |     |     |     |
| --- | ----------- | --- | --- | --- | --- | --- | ----------- | --- | ------------ | --- | --- | --- | --- |
|     | 1KO/5%/50mW | U1  |     |     |     |     |             |     |              |     | R10 |     |     |
|     | C27         | 1   | 8   |     |     |     |             |     |              |     |     |     | C5  |
R11 0.1uF/10%/25V 2 VDD OU T 7 NCE3404 1MO/5%/50mW 0.1uF/10%/25V
|     | 1KO/5%/50mW       | 3 VC1         | C T L 6    |               | Q5 D          | D2    |     |     |     |     |     |     |     |
| --- | ----------------- | ------------- | ---------- | ------------- | ------------- | ----- | --- | --- | --- | --- | --- | --- | --- |
|     | C6                | VC2           | DNG VR     | R12           |               | BAS16 |     |     |     |     |     |     |     |
|     | R13 0.1uF/10%/25V | 4 VC3         | VC4 5      | 47KO/5%/50mW  | G S           |       |     |     |     |     |     |     |     |
|     | 1KO/5%/50mW C8    |               |            |               | R14 C7        |       |     |     |     |     |     |     |     |
|     |                   |               | 9 SH367203 |               | 0.1uF/10%/25V |       |     |     |     |     |     |     |     |
|     | R15 0.1uF/10%/25V |               |            | 220KO/5%/50mW |               |       |     |     |     |     |     |     |     |
|     | 1KO/5%/50mWC9     | C10           |            |               |               |       |     |     |     |     |     |     |     |
|     |                   |               |            | C11           | BAS16 D3      |       |     |     |     |     |     |     |     |
|     | 0.1uF/10%/25V     | 0.1uF/10%/25V |            | 0.1uF/10%/25V |               |       |     |     |     |     |     |     |     |
D4
BAS16
| J1  |     |     |     | R21 | 100O/5%/50mW |     |     |     |     |     |     |     | J2        |
| --- | --- | --- | --- | --- | ------------ | --- | --- | --- | --- | --- | --- | --- | --------- |
| 5   |     |     |     | R16 | 100O/5%/50mW |     |     |     |     |     |     |     |           |
| 4 3 |     |     |     | R17 | 100O/5%/50mW |     |     |     |     |     |     |     | 1 2 P+ P+ |
2 R18 R19 100O/5%/50mW 100O/5%/50mW 1 2 2 2 3 2 4 2 5 2 6 2 7 2 8 2 9 2 0 3 U SH 2 366006 SCL R24 100O/5%/50mW R25 100O/5%/50mW 3 P+
| 1   |     |     |     |     |     |     |     |     |     | SDA R26 | 100O/5%/50mW | R27 | 100O/5%/50mW 4SCL 5 S DA |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | ------- | ------------ | --- | ------------------------ |
CON5 C14 C15 C16 C17 C28 C18 20 2 C V 1 C V T A B G H G S D K C A C N H C C D O E S U 3 1 PRES R31 100O/5%/50mW R32 330O/5%/50mW 6 PR ES
|     |     |     |                      |               | V52/%01/Fu1.0 V52/%01/Fu1.0 | V52/%01/Fu1.0 V52/%01/Fu1.0 V52/%01/Fu1.0 V52/%01/Fu1 | 1 9 VC3             | C P V F V D D 3 2           |               |                     |          |          | 7 P-      |
| --- | --- | --- | -------------------- | ------------- | --------------------------- | ----------------------------------------------------- | ------------------- | --------------------------- | ------------- | ------------------- | -------- | -------- | --------- |
|     |     |     |                      |               |                             |                                                       | 1 8 V V C C 5 4     | V G D N D D 2 3 3           |               | C 1 2               |          |          | 8 9 P- P- |
|     |     |     |                      |               |                             |                                                       | 1 1 6 7 A S R 1     | RE S E T B 3 3 4 5          |               | C13 2. 2 uF/10%/10V |          |          | 1 0 ID    |
|     |     |     |                      |               |                             |                                                       | 1 5 A S R 2         | P F I N 3 6                 | C19           | 1uF/10%/10V         | D5       | D6       | CON1 0    |
|     |     |     |                      |               |                             |                                                       | 1 4 G G S S R R 1 2 | N N C C 3 7                 | 0.1uF/10%/25V |                     |          |          |           |
|     |     |     | TEMP1 RT1            |               | C20 0.1uF/10%/25V           |                                                       | 1 1 2 3 V C E LL    | N C 3 3 8 9                 |               |                     |          |          |           |
|     |     |     |                      | C21           |                             |                                                       | 1 1 T T S S 2 1     | 4 3 2 1 NC N C 40           |               |                     | AZ23C5V6 | AZ23C5V6 |           |
|     |     |     | 10KO/1%/100mW B=3435 |               |                             |                                                       | S E L A             | P M P M P M P M             |               |                     |          |          |           |
|     |     |     | TEMP2 RT2            | 0.1uF/10%/25V |                             |                                                       | R P C S D S         | E T E T E T E T C N C N C N |               |                     |          |          |           |
|     |     |     |                      |               |                             |                                                       | 01 9 8 7            | 6 5 4 3 2 1                 |               |                     |          |          |           |
10KO/1%/100mW B=3435
|     |     |     |           |     |     |     | 4                | 3 2 1       |     |     |     |     |     |
| --- | --- | --- | --------- | --- | --- | --- | ---------------- | ----------- | --- | --- | --- | --- | --- |
|     |     |     | TEMP3 RT3 |     |     |     | SERP LCS ADS P M | P M P M P M |     |     |     |     |     |
|     |     |     |           | C25 |     |     | E T              | E T E T E T |     |     |     |     |     |
10KO/1%/100mW B=3435
|     |     |     | TEMP4 RT4            | 0.1uF/10%/25V |     |     |     |     |     |     |     |     |     |
| --- | --- | --- | -------------------- | ------------- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|     |     |     | 10KO/1%/100mW B=3435 |               | C22 |     |     |     |     |     |     |     |     |
0.1uF/10%/25V
C23 C24
|     |     |     |     |     | 0.1uF/10%/25V | 0.1uF/10%/25V |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | ------------- | ------------- | --- | --- | --- | --- | --- | --- | --- |
R28
100O/5%/50mW
R33
100O/5%/50mW
R36
|     |     |     |     |     |     | 0.005O/1%/1W |     |     |     |     |     |     |     |
| --- | --- | --- | --- | --- | --- | ------------ | --- | --- | --- | --- | --- | --- | --- |
SH366006 40引脚的参考电路
118

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |     |     |
| ----------- | -------------------------------------------------- | --- | --- | --- | --- |
|             |                                                    |     |     |     |     |
10. 订货信息
|                        | 产品编号  |     | 封装                 | 库存    |     |
| ---------------------- | ----- | --- | ------------------ | ----- | --- |
| SH366006Q/040QY-00200  |       |     | QFN40，Tape & Reel  | 4000  |     |
11.产品型号
SH366006 Q /040 Q Y-00200
Code NO.
Tape&Reel
DFN(5*5)
PIN Number
DFN(5*5)
Product NO.

12.丝印信息
|     | S H 3   | 6 6 0 0 6 Q | PRODUCT NO.                |     |     |
| --- | ------- | ----------- | -------------------------- | --- | --- |
|     | Y Y M M | - Y 0 0     | 2 0 0 DATE CODE & CODE NO. |     |     |
LOT NO.
|     | X X X X | X X X X X | X X X |     |     |
| --- | ------- | --------- | ----- | --- | --- |
119

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |     |
| ----------- | -------------------------------------------------- | --- | --- | --- |
|             |                                                    |     |     |     |
13. 封装信息
QFN40L (5*5) 封装外形尺寸单位: 英寸/mm
e
D
L1
k
|     | E   |     | E1  |     |
| --- | --- | --- | --- | --- |
D1
b
| Top  View |     |     | Bottom  View |     |
| --------- | --- | --- | ------------ | --- |
1A
A
2A
Side  View

Dimensions in mm
Symbol
|     |     | MIN      | MAX   |     |
| --- | --- | -------- | ----- | --- |
|     | A   | 0.70     | 0.80  |     |
|     | A1  | 0        | 0.05  |     |
|     | A2  | 0.20REF  |       |     |
|     | D   | 5.00BSC  |       |     |
|     | E   | 5.00BSC  |       |     |
|     | D1  | 3.30     | 3.50  |     |
|     | E1  | 3.30     | 3.50  |     |
|     | k   | 0.20     | ---   |     |
|     | b   | 0.15     | 0.25  |     |
|     | e   | 0.40BSC  |       |     |
|     | L1  | 0.30     | 0.50  |     |
120

方案用户指南
| Preliminary |                                       SH366006 SBS |     |
| ----------- | -------------------------------------------------- | --- |
|             |                                                    |     |
14. 卷带信息
QFN40L（5*5）   单位：mm

*All dimensions are nominal
| A  5.3   | Dimension designed to accommodate the component width      |     |
| -------- | ---------------------------------------------------------- | --- |
| B  5.3   | Dimension designed to accommodate the component length     |     |
| K  1.1   | Dimension designed to accommodate the component thickness  |     |
| H  12    | Overall width of the carrier tape                          |     |
| P  8     | Pitch between successive cavity centers                    |     |
| W  12.4  | Reel width                                                 |     |
| D  330   | Reel diameter                                              |     |
121

方案用户指南
| Preliminary |                                       SH366006 SBS |     |     |     |
| ----------- | -------------------------------------------------- | --- | --- | --- |
|             |                                                    |     |     |     |
15. 历史记录表
SH366006 User Guide 修改
| 版本  |     | 内容  | 日期·  |     |
| --- | --- | --- | ---- | --- |
1.扩充“Manugacturer Name”和“Device Name”的存储长度
| 3.06  2. 删除OC保护  |     |     | 2022/3/15  |     |
| ---------------- | --- | --- | ---------- | --- |
3. 添加CHG SMOOTH 100 Function功能
1. 删除 PTO/CTO 功能
2. 增加新功能，在HT温度下充电抑制默认启用，但可以通过设置OperationCfgB
| 3.05  [HT_CHGIN_DIS]禁用这个功能  |     |     | 2021/5/17  |     |
| --------------------------- | --- | --- | ---------- | --- |
3. 添加新功能，增加一个RSOC的汇总选项，可以通过设置OperationCfgC[RNDUP]
来启用
1. 删除TSSOP38 封装和TSSOP38 参考电路
| 3.04  |     |     | 2021/02/23  |     |
| ----- | --- | --- | ----------- | --- |
1. 增加情景模式功能
| 3.04  2. 更新Data Flash 配置表  |     |     | 2020/03/26  |     |
| -------------------------- | --- | --- | ----------- | --- |
3. 更新参考电路
1. 增加QFN38 封装和参考信息
2. 更新QFN40 封装和 参考信息
3. 将四阶段改为五阶段模式
4. 增加情景模式功能
| 3.04  |     |     | 2019/09/29  |     |
| ----- | --- | --- | ----------- | --- |
5. 修改OCPC 功能
6. 移除ISD/TDD PF
7. 增加0x0073/0x0074/0x0075/0x0078/0x0079 等用于算法分析的命令
1. 修改版本参考固件版本
2. 修改Shutdown 功能, 增加SDP 标志
| 3.03  |     |     | 2019/06/04  |     |
| ----- | --- | --- | ----------- | --- |
3. 增加RSNS 配置
3. 修改参考电路
| 0.2  1. 增加QFN38 封装和 QFN38 参考电路  |     |     | 2019/05/23  |     |
| ------------------------------- | --- | --- | ----------- | --- |
1. 增加FET 控制功能
| 0.2  2. CIM 修改  |     |     | 2019/04/02  |     |
| --------------- | --- | --- | ----------- | --- |
3. 增加PF 使能Cfg A/B
1. 增加XCHG 标志
2. Four Stages Mode 修改
| 0.1  |     |     | 2019/01/12  |     |
| ---- | --- | --- | ----------- | --- |
3. 增加Charging Loss Compentation
4. PTO/CTO 修改
122

方案用户指南
Preliminary SH366006 SBS
5. 状态标志修改
6. 校准修改
7. SBS 命令修改
8. DF 参数修改
9. Power 模式修改
10. 参考电路修改
1. JEITA 修改
2. 增加 Four Stages Mode 功能
3. 增加Turbo Mode 2.0
4. COV 修改
5. 增加OCPC 保护
6. 增加OCC2/OCD2 保护
0.1 2018/10/12
7. 增加FUSE 永久失效
8. CFETF/DFETF 修改
9. Lifetime 数据收集的修改
10. SOH 定义修改
11. 增加温度传感器
12. 参考电路的修改
0.0 初版 2018/09/05
123

方案用户指南
Preliminary SH366006 SBS
重要声明
本手册为中颖电子股份有限公司及其关联公司(“公司”)的财产。本手册，包括本手册中描述的
本公司的任何产品(“产品”)，均为本公司根据相关可适用法律或条约所拥有。本公司保留该等法律
和条约下的所有权利，不授予其专利、版权、商标或其他知识产权下的任何许可。
本手册内的任何技术信息，包括功能介绍和原理图，不应理解为使用或执行任何知识产权的许可。
本手册若引述相关第三方的名称和品牌(如有)等为其各自所有者的财产，仅供识别用途。
本公司不对本手册或任何产品作任何明示或暗示的保证，包括但不限于对适销性和适合特定用途
的暗示保证。本公司不承担因超出规格书或我司产品标准的保证范围使用本手册所述任何产品而产生
的任何责任。除适用协议中明确规定的定制产品外，产品仅为普通商业、工业、个人和/或家庭应用
而设计、开发和制造。禁止用于军事、国防、核能、医疗以及可能导致人身伤害、死亡，或是环境破
坏等领域。用户应采取任何和所有行动，确保按照适用的法律法规使用和销售产品。
半导体产品自身存在一定的失效概率。为防止因故障或误工作而产生的人身损害、火灾事故或其
他社会性损害，请注意冗余设计、消防设计以及其他安全防护设计。特别说明：参考应用电路不保证
能够适用于特定应用的量产。
若用户违反上述声明，本公司不承担全部或部分责任，用户应在此免除本公司及其供应商和/或
分销商因产品的所有非预期用途有关的任何索赔、损害或其他责任；与此同时，用户应赔偿并确保本
公司及其供应商和/或分销商免受因产品的任何非预期用途的使用而产生的与之相关的所有索赔、成
本、损害赔偿和其他责任，包括人身伤害或死亡的索赔。
本手册中的信息仅与产品有关。本公司保留随时对本手册及所述的产品和服务进行更改、修改或
改进的权利，恕不另行通知。订购前建议用户咨询销售代表。
本公司对本手册拥有最终解释权。
124