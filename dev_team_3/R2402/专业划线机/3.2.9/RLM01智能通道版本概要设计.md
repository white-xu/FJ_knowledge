# RLM01智能通道版本概要设计

Source: `RLM01智能通道版本概要设计.pdf`

## Page 1

RLM01智能通道版本概要设计
1.
智能通道
1.1权限判断
手机端通过“获取参数配置”获取设备的权限，只有配置了
智能通道的用户才展示入口
1.2车机连接
手机通过sendNtripConfig 携 带参数让wen申 请账 号并下 发至车 机
车机登陆
1.3v4e连接
车 机 通 过 sendNtripRecords获取账 号密 码 ，并通 知车 机 挂起

## Page 2

2.图纸截取

## Page 3

需改动算法协议和蓝牙协议，功能参考st
artR
a
tio
原参数：
M
a
p<String,
dyn
a
mic> p
ara
ms = {
"st
artIndex": st
artPointNum,
"endIndex": endPointNum,
"st
artR
a
tio": st
artR
a
tio
};
增加：
"endR
a
tio": endR
a
tio
3.复制图纸
需改动物模型
zoneControl 新增zoneAction
4.远程编辑
4.1地块参数新增：
4.1.1.地块正方向
智能通道
接
口地址：http://torn
a
-dev.fjd
a
c.com/#/sh
are/eVzNLv8Y/VXEGBKy2
智能通道三方接
入流程和规范说明
PRD： RLM01_2.0.9.X版本PRD 网络RTK配置NTRIP无感使用需求文档
割草机|划线机接
入FJD Ntrip智能通道讨论
物模型： 物模型⸺割草机器人(FR4000+SL3000+FV2000+RM21S+RLM01)
蓝牙协议： MuseService
和App之间通信协议
算法协议： 划线机图纸名称
UI：https://www.figm
node-id=4440-115616&t=vQ6IGzmZPeQE8xi7-0
a.com/design/FowCFNXb5Hyp8RWRRyqp5O/【UI】R2402-2-便携式划线机?
