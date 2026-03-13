EG10IMU软件⽅案设计

⾏业应⽤

 ⼯程测量⾏业应⽤ 

软件PRD

 ⼯程测量-挖机应⽤ 

调试环境

CubeIde

https://www.st.com/en/development-tools/stm32cubeide.html

loe.li@fjdynamics.comLi&Lin9(

CubeIde视频教程

https://www.st.com.cn/content/st_com/zh/stm32cubeide.html

技术⽀持

https://www.st.com/content/st_com/en/support/support-home.html

代码仓库

原型验证

ECU控制组原始代码（原始代码参考）

http://192.168.32.55/r1931/r1931_ble_imu_bsp

账号/密码：loe.li@fjdynamics.comLi&Lin0)（找吴益超申请账号权限）

Branch_master：bootloader

master：主仓代码

嵌⼊式组新增代码（demo验证）

IMU代码仓

http://git.fjdynamics.com/embedded/r1931_ble_imu_bsp

v10a代码仓

http://git.fjdynamics.com/loeLi/r2112_receiver_2.0imu_eg100分⽀

正式版本

http://git.fjdynamics.com/embedded/r2112_eg100_imu

环境搭建

KeilIDE

MDK536

RG

DFP包：https://www.keil.arm.com/subfamily/gigadevice-gd32f4xx-series-gd32f405/

STM32Cube

资料

/opt/st/stm32cubeide_1.19.0/plugins/com.st.stm32cube.ide.documentation_2.3.200.202507011

751/docs/

DM00218346.pdf

DM00598966.pdfSTM32CubeIDEquickstartquide

DM00603738.pdf

DM00603964.pdf

DM00613834.pdf

DM00613836.pdf

DM00629856.pdfSTM32CubeIDEuserguide

使⽤说明

查看⼯程路径

⽣成hex⽂件

硬件框图

原型验证

IMU设备：安信可TB02（泰凌微），ble5.0协议

mcu和TB02采⽤串⼝通讯，设备未连接的情况下，TB02处于低功耗状态,MCU处于休眠状态；蓝⽛

连接成功后，TB02将MCU唤醒，蓝⽛连接断开后，MCU30s内进⼊休眠模式；

正式版本

MCU选型

https://www.stmcu.com.cn/Product/pro_detail/cat_code/PRODUCTSTM32/family/81/layout/pro

duct

GD32F405

STM32L071

Cortex-

M0+

192KB

20KB

4

(1/2/4/5)

最⼤

4Mbit/s

⽀持DMA

2

⽀持⼀个低功耗UART

独⽴于CPU的时钟域

⽀持将系统从停⽌模式唤醒

⽀持DMA控制器

MPU

Cortex-M4

Flash

3072KB

SRAM

192KB

E2PROM

SPI

I2C

USART

3

3

4

UART

2

LPUART

CAN

SDIO

USBFS

USBHS

FPU

MPU

主频

2

1

1

1

Y

Y

168MHz

⼯作温度

-40~+85

蓝⽛选型

https://h.hlktech.com/Mobile/download/fdetail/106.html

软件⽅案

软件架构

RT-Thread

https://www.rt-thread.org/document/site/#/rt-thread-version/rt-thread-standard/tutorial/quick-

start/more

https://www.rt-thread.org/document/site/#/

https://www.rt-thread.org/download.html

https://www.rt-thread.org/download/manual/um4003-rtthread-programming-manual.pdf

CubeIDE配置移植RT-Thread,实时操作系统⼯程模板_cubeide按照rtthread-CSDN博客

STM32CubeIDE使⽤RT-ThreadNano-STM32-论坛-意法半导体STM32/STM8技术社区

内存布局

STM32L071RBTX_FLASH.ld

接⼝定义

UART

IMU1

IMU2

BT

DEBUG

PORT

USART1

USART5

LPUSART1

USART2

TX

RX

A9

A10

B3

B4

C4

C5

A2

A3

DMA

CH1

CH2

CH3

CH4

CH5

CH6

CH7

LPUSART1-TX

LPUSART1-RX



USART1-RX

IIC

IIC1

SCL

SDA

B6

B7

GPIO

PIN

PB0

PC0

PC13

PC12

PB12

PB15

PC11

PC6

PC7

PC8

I/O

功能定义

O

PWR_HOLD开机供电保持⾼电平维持供电

I

I

O

O

O

O

I

I

CHARG_OK_H充电完成状态

PWRKEY_DECT电源按键状态检测低电平有效

PWR_R

PWR_G

PWR_B

BT_PWR_EN⾼电平有效

BT_CONNECT_STUS蓝⽛连接状态输出，⾼电平：未连接，低电平：已连接

BT_MS_STUS当前⼯作模式输出，⾼电平：主机，低电平：从机

O

COM_CTR功能按键输⼊，低电平有效，悬空为⾼电平

拉低0.5〜3秒：退出透传切换到AT命令模式；

拉低8〜20秒：恢复出⼚默认设置

PB14

O

SLEEP_CTR0

BT模块休眠控制输⼊

PC9

PC10

PA8

PA15

PB1

PA4

PA1

I

O

O

O

O

O

O

⾼电平：进⼊休眠，低电平：退出休眠，悬空为⾼电平

SLEEP_STUS模块休眠状态输出，⾼电平：全速⼯作，低电平：休眠

BT_RST复位重启模块，⾼电平有效，不可悬空，需外接10K下拉电阻

SW1_BTorMCU0：LP1->BT1：IMU_2->BT

SW2_BTorMCU0：IMU_2->U51：NC

SW1_CH342orMCU0：MCU<->IMU_11：CHxxx<->IMU_1

MS_BNC

CEC_BNC

PB9

PB13

PB8

PC2

PD2

PC1

PA6

PC0

PD2

PA5

I

O

O

O

I

O

O

I

I

I

KEY2_SW低电平有效

IMU_RST⾼电平有效

IMU0_PWR_EN⾼电平有效

CH342_EN0：MCU_DFU1：CHxxx

IMU1_INTNC

CH342_PWR⾼电平有效

WDINC

ADC_IN

ACOK

USB_DECT充电检查低电平有效

交互协议

 EG100传感器通信协议 

软件框图

业务流程

功能定义

1. 开机安按键

⛱ S1休眠唤醒

S2开机

关键⽅案设计

IMU多连接

⽅案⼀（SIM卡插平板上）

⽅案⼆

⽅案三（SIM卡插接收机上）

固件升级

DFU升级

ST-LINK烧录

OTA升级

内存布局

升级流程

启动流程

低功耗流程

配置蓝⽛模块休眠->MCU休眠

连接蓝⽛->通过PA0唤醒MCU

代码编译

固件下载

GD32F405



IMU固件烧录烧录操作流程 

连接说明：

1、关闭Keil5和STM32ST-LINKUtility软件

2、连接ST-LINKV2与单板；

3、IMU裸板接⼊typeC供电，等待5S；

4、连接ST-LINKV2⼯具到电脑；

5、打开STM32ST-LINKUtility软件，点击Connecttothetarget

6、打开烧录⽂件

File->Open->选择hex⽂件

7、启动烧录

7、烧录成功

（重要！！！）IMU烧录完成后，断开IMU的所有供电：断开电池供电，断开TypeC供电，断开ST-

link连接

TB-02

Telink-download.zip

22.31MB

关键⽅案

TB-02主模式

ComboV4.18P_3.6.0.pdf
622.00KB

BluetoothLEAT⽰例—安信可科技documentation

⽀持蓝⽛主动连接的主模式固件

8258_COM_AT.bin

88.93KB

参考资料

1GD32官⽹

https://www.gd32mcu.com/

2单⽚机资料

野⽕产品资料下载中⼼—野⽕产品资料下载中⼼⽂档

3蓝⽛模组资料

蓝⽛模组专题|安信可科技

TB-02Kit开发板AT指令集_tb-02模组修改蓝⽛名称-CSDN博客

【TB-02模组专题①】BLEMESH开发环境linux版搭建蓝⽛5.0是⼀种蓝⽛技术标准，由蓝⽛技术联盟

在2016年-掘⾦

【TB-02模组专题④】如何在Android开发低功耗蓝⽛ble控制TB-02模块，代码⼯程全部开源!本<安

信可bl-掘⾦

【TB-02模组专题③】微信⼩程序蓝⽛控制BleMesh模组-TB02这⼀节的主要内容是微信⼩程序蓝⽛控

制Ble-掘⾦

4STM32Cube⼯具说明

https://blog.csdn.net/weixin_43559366/article/details/124037674

沟通地图

模块

联系⽅式

备注

TB-02

微信群：丰疆＆安信可蓝⽛TB交流群

ZXF

