IoT三方接入流程和规范说明

工作原理

物联网平台与设备、服务端、客户端的消息通信流程如下

![](IoT三方接入流程和规范说明_images/image_10.png)

对接流程

为了更好的服务接入IoT平台的第三方项目，以及方便对接人员更快寻找合适人员咨询问题和寻求帮助，现整理出对接原则。

原则一：业务对接，相关的接入材料以及产品模型和资源申请，由产品负责并提供。

原则二：技术对接，相关的人力支持和技术支持，由研发负责并安排。

名词解释

| 名词                 | 解释                                                                                                                    |
| ------------------ | --------------------------------------------------------------------------------------------------------------------- |
| pdk（简称） productKey | 由IoT平台创建产品时生成 ，是该产品物模型的唯一标识                                                                                           |
| moduleKey          | 模块标识，现在未启用多模块，凡涉及处均使用默认模块default                                                                                      |
| deviceSn           | 设备序列号，对应丰疆产品里面的SN，终端在和平台实际对接时需要终端deviceSn在平台上已经完成登记。登记方式可以人工手动分配，可以终端自注册（自注册参见三方调用）                                   |
| appId              | 远程控制身份码，主要供丰疆内部云端系统对设备远程控制进行管控。数据流向：第三方平台调用http接口；物联网平台下发MQTT指令给终端；终端回复 （同步异步都会到kafka，同步同时给到response，异步则是固定response）； |
| mqtt               | 丰疆设备与平台约定的窄带宽通讯协议                                                                                                     |
| kafka              | 丰疆内部系统直接订阅设备实时报文的消息中间件                                                                                                |

变更记录

| 变更日期     | 版本      | 变更内容                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| -------- | ------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 20221009 | V1.3.0  | 新增EMQ接入控制，EMQ接入用户名/密码使用productKey和productSecret。【终端】 新增三方调用接口的接入控制，包含指令下发、属性设置和设备查询。【服务端】 枚举类型kafka转发或者es存储均为字符串类型。【服务端】 新增设备自注册http接口，设备SN规则：支持大小写字母、数字。【终端】 新增设备查询http接口。【服务端】 属性设置由同步下发改为异步下发,http响应结果变更。【服务端】                                                                                                                                                                                                                                                                                             |
| 20221012 | V1.3.1  | 三方调用接口ACL控制【服务端】 指令下发，参数增加控制字段：appId。 属性设置，参数增加控制字段：appId。 设备查询，参数增加控制字段：appId。                                                                                                                                                                                                                                                                                                                                                                                                                               |
| 20221019 | V1.3.2  | Kafka数据转发字段变更【服务端】 字段变更影响范围: 所有topic,列表如下: fjiot-sys-primitive-${productKey}-${moduleKey:default}-properties fjiot-sys-primitive-${productKey}-${moduleKey:default}-event fjiot-sys-primitive-${productKey}-default-online fjiot-sys-primitive-${productKey}-default-offline fjiot-sys-primitive-${productKey}-${moduleKey:default}-write-reply fjiot-sys-primitive-${productKey}-${moduleKey:default}-function-invoke 字段变更内容: 原始【iotReciveTime】字段变更,字段变更为【receiveTime】 原始【iotStoreTime】字段变更,字段变更为【storeTime】 |
| 20221029 | V1.3.3  | 下行MQTT订阅字段变更【终端】 字段变更影响范围: 属性设置订阅消息:MQTT订阅topic为【/sys/${productKey}/${moduleKey:default}/${deviceSn}/properties/write】 服务订阅消息:MQTT订阅topic为【/sys/${productKey}/${moduleKey:default}/${deviceSn}/function/invoke】 字段变更内容: 原始【deviceId】字段变更,字段变更为【deviceSn】 新增字段【deviceId】                                                                                                                                                                                                                                       |
| 20221104 | V1.4.0  | IoT消息上送时间字段timestamp字段，强要求为时间戳。【终端】                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| 20221205 | V1.5.0  | 大数据事件数据查询接口。【服务端】                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| 20221228 | V1.5.3  | 新增新产品接入IoT飞书工单流程                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| 20230106 | V1.6.0  | 新增三方调用接口-产品查询和设备状态查询【服务端】 设备禁用MQTT自动踢除设备连接和禁止设备再连接。【终端】 三方调用地址域名：pandas-aggregate-test.fjdac.cn，调整为：iot-test.fjdynamics.cn，pandas-aggregate-test.fjdac.cn后续2个版本迭代后会停止访问【服务端】【终端】                                                                                                                                                                                                                                                                                                                              |
| 20230206 | V1.6.1  | 新增三方调用接口-设备批量注册接口【服务端】                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| 20230307 | V1.7.0  | MQTT订阅通道【终端】 新增设备事件批量上报通道 新增设备事件批量上报响应通道 Kafka数据分享【服务端】 上线事件增加IP信息 离线事件增加离线原因信息 新增事件批量上报转发                                                                                                                                                                                                                                                                                                                                                                                                                    |
| 20230403 | V1.8.0  | MQTT订阅通道【终端】 新增设备固件上报回复通道 新增设备固件信息获取通道 三方调用接口【服务端】 新增三方调用接口-产品固件列表查询接口                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| 20230426 | V1.8.1  | 三方调用接口【服务端】 新增：三方调用接口-多设备详情列表查询(5.8章节) 修改:  三方调用接口-设备状态查询(5.4章节)                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| 20230529 | V1.9.0  | MQTT订阅通道【终端】 新增设备ota升级指令订阅通道 新增ota升级指令应答上报通道 新增ota升级结果上报通道 kafka数据转发通道【服务端】 新增升级结果三方转发 三方调用接口【服务端】 新增三方调用接口-产品商品列表查询接口 新增三方调用接口-商品类型列表查询接口 ota指令下行接口                                                                                                                                                                                                                                                                                                                                                          |
| 20230613 | V1.9.1  | 三方调用接口【服务端】 新增三方调用接口-产品物模型查询(章节5.11)                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| 20230710 | V1.10.0 | MQTT上报通道【终端】 新增设备透传指令上报通道(3.2.6章节) MQTT订阅通道【终端】 新增设备透传指令转发通道(4.6章节) 新增设备透传指令下行通道(4.7章节) 三方调用接口【服务端】 新增三方调用接口-透传指令下行(5.1.4章节)                                                                                                                                                                                                                                                                                                                                                                                  |
| 20230714 | V1.10.0 | kafka数据转发通道【服务端】 新增透传结果转发(6.2.1.7透传报文转发)                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| 20230830 | V1.11.0 | MQTT上报通道【终端】 设备属性、事件、批量事件、OTA和固件版本指令上报支持上报结果请求响应能力(3.2章节) [变动]原有设备事件批量上报响应通道： /sys/${productKey}/${moduleKey:default}/${deviceSn}/batch/events/post_reply调整为： /sys/${productKey}/${moduleKey:default}/${deviceSn}/batch/events/post/reply 时间同步上报通道(3.4.1章节) MQTT订阅通道【终端】 设备属性、事件、批量事件、OTA和固件版本指令上报支持上报结果请求响应能力(4.4章节) 时间同步上报响应通道(4.8章节) 三方调用接口【服务端】 新增三方调用接口-配网配置查询(5.12章节)                                                                                                                                   |
| 20230916 | V1.12.0 | MQTT上报通道【终端】 网关子设备能力上报能力和上报响应能力支持(3章节) 网关子设备订阅能力支持(4章节) 三方调用接口【服务端】 新增三方调用接口-网关注册注册、批量注册和查询(5.13、5.14、5.15章节)                                                                                                                                                                                                                                                                                                                                                                                                 |
| 20231225 | V1.12.4 | 三方调用接口【服务端】 新增三方调用接口-设备状态变更、设备转发关系绑定、解绑和查询(5.16、5.17、5.18章节) [变动]原有设备实时状态查询支持子设备查询父设备信息。（5.4章节） 响应上报结果能力仅限测试环境，生产环境提供验证能力，后续响应频率会被限制。                                                                                                                                                                                                                                                                                                                                                                         |
| 20240125 | V1.12.5 | 数据迁移【服务端】 [变动]涉及设备相关查询三方接口 MQTT上报通道【终端】 ClientID场景规则细化以及适用情况说明优化(2.4章节) [变动]透传订阅模式，架构逻辑整体调整。由服务端推送模式切换为设备端自主订阅模式。业务流由：发送设备->MQTT服务->IoT服务->MQTT服务->接收设备（订阅固定TOPIC），变更为：发送设备->MQTT服务(ACL鉴权服务)->接收设备(根据5.17章节获取可订阅设备，根据规则订阅指定TOPIC)。                                                                                                                                                                                                                                                                            |
| 20240413 | V1.12.6 | 三方调用接口【服务端】 [优化]设备注册接口 [优化]设备实时状态接口高频查询稳定性和可靠性增强 [优化]设备转发关系绑定、解绑和查询优化(5.16、5.17、5.18章节) MQTT上报通道【终端】 透传转发订阅控制，根据配置的订阅列表识别是否可订阅能力。新老透传方式隔离。 数据处理【服务端】 [优化]设备事件批量上报数据处理优化 [优化]设备离在线记录优化                                                                                                                                                                                                                                                                                                                         |
| 20240628 | V1.13.0 | 三方调用接口【服务端】 [优化]产品商品列表接口调整，支持多语言数据查询。 [优化]设备实时状态接口拆分为设备基础信息接口和设备实时属性接口(5.20、5.21章节) 数据处理【服务端】 [优化]设备离在线触发机制优化                                                                                                                                                                                                                                                                                                                                                                                                 |
| 20240912 | V1.14.1 | 三方调用接口【服务端】 [优化]指令下发接口异常优化 MQTT上报通道【终端】 [优化]大报文上报优化，通道资源配置优化                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| 20241118 | V1.14.4 | kafka数据转发通道【服务端】 [优化]kafka异常通道自保护机制优化，实现通道恢复后嗅探和自恢复能力                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| 20250424 | v2.0.0  | kafka数据转发通道【服务端】 [优化]kafka大报文增加压缩参数，提高传输效率 三方调用接口【服务端】 [优化]商品查询接口异常优化 [优化]三方接口整体应对高频重复调用增加缓存响应 MQTT上报通道【终端】 [优化]mqtt网关稳定性增强和日志增强                                                                                                                                                                                                                                                                                                                                                                              |
| 20250722 | v2.2.0  | MQTT上报通道【终端】 [优化]严格鉴权控制已部署，规则：设备只能上报IOT定义的上行主题和订阅本设备的主题。以及被授权三方通道*/thing/up_raw（#，*，$SYS会被拦截）。 8884新端口以及新证书。                                                                                                                                                                                                                                                                                                                                                                                                  |
| 20250826 | v2.3.0  | MQTT上报通道【终端】 [优化]严格鉴权控制已部署，规则：设备只能上报IOT定义的主题，不允许订阅。 设备指纹加密方式鉴权接入（2.1章节）。 三方调用接口【服务端】 [优化]设备注册接口增加指纹信息上报以及更新能力(5.2、5.22章节)。 [优化]商品接口中COS文件URL默认30分钟有效期，失效后需重新调用商品接口（5.9章节）。                                                                                                                                                                                                                                                                                                                                    |
| 20251017 | v2.4.0  | MQTT上报通道【终端】 新增设备属性压缩上报通道（3.5.1章节）。 三方调用接口【服务端】 [变动]设备加密注册接口（5.23章节）。                                                                                                                                                                                                                                                                                                                                                                                                                                         |

阅读指南

由于文档内容较多，阅读者角色不同，可根据下图所示，找对应的章节看自己关注的内容

![](IoT三方接入流程和规范说明_images/image_11.png)

☆☆特别说明☆☆

| ☆1、原则同主题上报标准频率最高支持1HZ（1s/次）。        ☆2、保证数据送，目前有两种方式：  2.1 QOS等级1和2，数据保证送达;（资源占用高），不能容忍丢失情况使用。   2.2 QOS必须等级0，平台响应response=true方式, 数据保证送到和数据校验结果。（资源占用     高），不能容忍丢和感知平台接收状态使用。  QOS方式和平台响应方式，二选一，严禁两种方式同时使用。 ☆☆3、IOT为高性能交互平台，单条上报数据报文最大支持256kb，如超出大小，建议走http(s)接口或COS文件上报，业务方自行处理。定频上报频率最高支持0.2HZ(0.2次/s)。非定频不限，平均不高于定频上报频率。   ☆4、平台和车机交互通讯（指令下发、OTA升级等）保障高等级通讯质量，确保数据送达，车机订阅指令和回复指令需QOS>=1（0，1，2）。其他信息如需确认送达平台，建议参考2.2。 ☆☆5、低频基础数据获取，通过接口方式获取，严禁轮询，参考章节5。高频实时数据获取，通过数据通道（kafka）获取，自行通过长连接完成通讯，参考章节6。   ☆6、接口调用频率限流规则：  6.1 设备交互类接口，指定Productkey 或 Productkey和DeviceSn组合调用频率最高支持5HZ（5次/s），同类型指令最高支持1HZ（1次/s）。超出限定返回状态429（Too Many Requests）。  6.2 查询类接口，指定Productkey 或 Productkey和DeviceSn组合调用频率最高支持同类型指令最高支持0.25 Hz（0.25次/s）。超出限定返回状态429（Too Many Requests）。 |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

1. 平台介绍

物联网平台介绍

特别说明:

文档内以${variableName}形式展示均标识为变量

1.1 IoT平台环境

1.1.1 IoT web控制台域名

| 地区  | 环境  | 丰疆域名（默认）                  | 斯维垦域名                              |
| --- | --- | ------------------------- | ---------------------------------- |
|     | 测试  | https://uop-test.fjdac.cn | https://uop-test.sveaverken.cn     |
|     | 生产  | https://uop.fjdac.cn      | https://uop.sveaverken.cn          |
|     | 香港  | https://uop-hk.fjdac.com  | https://uop-hk.sveaverken.com(未开放) |
| 日本  | 生产  | https://uop-jp.fjdac.com  | https://uop-jp.sveaverken.com      |
| 韩国  | 生产  | https://uop-kr.fjdac.com  |                                    |
| 美国  | 生产  | https://uop-us.fjdac.com  | https://uop-us.sveaverken.com      |
| 欧洲  | 生产  | https://uop-ne.fjdac.com  | https://uop-ne.sveaverken.com      |

1.1.2 IoT API三方接口域名

| 地区  | 环境  | 丰疆域名（默认）                       | 斯维垦域名                          | 发布版本   | 备注     |
| --- | --- | ------------------------------ | ------------------------------ | ------ | ------ |
|     | 测试  | https://iot-test.fjdynamics.cn | https://iot-test.sveaverken.cn | V2.4.0 | 默认对接环境 |
|     | 生产  | https://iot.fjdynamics.cn      | https://iot.sveaverken.cn      | V2.4.0 |        |
|     | 香港  | https://iot-hk.fjdynamics.cn   | https://iot-hk.sveaverken.cn   | V2.4.0 |        |
| 日本  | 生产  | https://iot-jp.fjdynamics.com  | https://iot-jp.sveaverken.com  | V2.4.0 |        |
| 韩国  | 生产  | https://iot-kr.fjdynamics.com  |                                | V2.4.0 |        |
| 美国  | 生产  | https://iot-us.fjdynamics.com  | https://iot-us.sveaverken.com  | V2.4.0 |        |
| 欧洲  | 生产  | https://iot-ne.fjdynamics.com  | https://iot-ne.sveaverken.com  | V2.4.0 |        |

1.1.3 IoT MQTT环境信息

| 重要 1、产线测试环境转正式上线前，需要走1.3，新产品接入流程。申请产线的MQTT域名等资源！！！！现有默认使用MQTTS（8883端口）接入，新产品和新版本统一升级使用MQTTS（8884或8885）。 2、MQTT客户端8883端口以及SSL证书连接，SSL配置参数设置 -> SSL SECURE=fasle ！！      3、域名后缀fjdac.cn，8884证书，适配 fjdac.cn新证书.zip.dlpsw；           域名后缀fjdac.com，8884证书，适配 fjdac.com新证书.zip.dlpsw；      4、8884端口证书获取@Zhenglei.He      5、斯维垦MQTT域名需要产线提需求构建。 |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

| 品牌      | 地区   | 环境  | MQTT配置                                                                                                                       |      |                | 用户名/密码                   | 8883证书            | 资源共享 |
| ------- | ---- | --- | ---------------------------------------------------------------------------------------------------------------------------- | ---- | -------------- | ------------------------ | ----------------- | ---- |
| 品牌      | 地区   | 环境  | 域名                                                                                                                           | 端口   | 证书             | 用户名/密码                   | 8883证书            | 资源共享 |
| 丰疆      | 中国   | 测试  | emq-iot-test.fjdac.cn                                                                                                        | 8884 | 咨询@Zhenglei.He | ${Pdk} /${Secret}        | ssl_cer.zip.dlpsw | 否    |
| 丰疆      | 中国   | 生产  | iot-emq.fjdac.com grader-emq.fjdac.com wj-emq.fjdac.com cleaning-robot-emq.fjdac.com big-mower-emq.fjdac.com                 | 8884 | 咨询@Zhenglei.He | ${Pdk} /${Secret}        | ssl_cer.zip.dlpsw | 是    |
| 丰疆      | 中国香港 | 生产  | mqtt-hk.fjdac.com                                                                                                            | 8884 | 咨询@Zhenglei.He | ${Pdk} /${Secret}        | ssl_cer.zip.dlpsw | 是    |
| 丰疆      | 日本   | 生产  | iot-emq-je.fjdac.com(默认) grader-emq-je.fjdac.com cleaning-robot-emq-je.fjdac.com big-mower-emq-je.fjdac.com                  | 8884 | 咨询@Zhenglei.He | ${Pdk} /${Secret}        | ssl_cer.zip.dlpsw | 是    |
| 丰疆      | 韩国   | 生产  | iot-emq-kr.fjdac.com                                                                                                         | 8884 | 咨询@Zhenglei.He | ${Pdk} /${Secret}        | ssl_cer.zip.dlpsw |      |
| 丰疆      | 美国   | 生产  | iot-emq-us.fjdac.com grader-emq-us.fjdac.com big-mower-emq-us.fjdac.com                                                      | 8884 | 咨询@Zhenglei.He | ${Pdk} /${Secret}        | ssl_cer.zip.dlpsw | 是    |
| 丰疆      | 欧洲   | 生产  | iot-emq-ne.fjdac.com grader-emq-ne.fjdac.com cleaning-robot-emq-ne.fjdac.com big-mower-emq-ne.fjdac.com tmr-emq-ne.fjdac.com | 8884 | 咨询@Zhenglei.He | ${Pdk} /${Secret}        | ssl_cer.zip.dlpsw | 是    |
| 斯维肯(待建) | 中国   | 测试  | emq-iot-test.sveaverken.cn                                                                                                   | 8885 |                | ${Productkey} /${Secret} |                   | 否    |
| 斯维肯(待建) | 中国   | 生产  | iot-emq.sveaverken.com                                                                                                       | 8885 |                | ${Productkey} /${Secret} |                   | 是    |
| 斯维肯(待建) | 中国香港 | 生产  | mqtt-hk.sveaverken.com                                                                                                       | 8885 |                | ${Productkey} /${Secret} |                   | 是    |
| 斯维肯(待建) | 日本   | 生产  | iot-emq-je.sveaverken.com                                                                                                    | 8885 |                | ${Productkey} /${Secret} |                   | 是    |
| 斯维肯(待建) | 美国   | 生产  | iot-emq-us.sveaverken.com                                                                                                    | 8885 |                | ${Productkey} /${Secret} |                   | 是    |
| 斯维肯(待建) | 欧洲   | 生产  | iot-emq-ne.sveaverken.com                                                                                                    | 8885 |                | ${Productkey} /${Secret} |                   | 是    |

1.1.4 IoT TLS双向认证证书(HTTP接口)

| 品牌     | 地区  | 环境  | 端口   | 域名                             | 证书                          |
| ------ | --- | --- | ---- | ------------------------------ | --------------------------- |
| 丰疆（默认） |     | 测试  | 8443 | https://iot-test.fjdynamics.cn | fjdynamics.cn.ssl.zip.dlpsw |
| 丰疆（默认） | 中国  | 生产  | 8443 | https://iot.fjdynamics.cn      | fjdynamics.cn.zip           |
| 丰疆（默认） | 中国  | 香港  | 8443 | https://iot-hk.fjdynamics.cn   | fjdynamics.cn.zip           |
| 丰疆（默认） | 日本  | 生产  | 8443 | https://iot-jp.fjdynamics.com  | fjdynamics.com.zip          |
| 丰疆（默认） | 韩国  | 生产  | 8443 | https://iot-kr.fjdynamics.com  | fjdynamics.com.zip          |
| 丰疆（默认） | 美国  | 生产  | 8443 | https://iot-us.fjdynamics.com  | fjdynamics.com.zip          |
| 丰疆（默认） | 欧洲  | 生产  | 8443 | https://iot-ne.fjdynamics.com  | fjdynamics.com.zip          |
| 斯维垦    |     | 测试  | 8443 | https://iot-test.sveaverken.cn | sveaverken.cn.zip           |
| 斯维垦    | 中国  | 生产  | 8443 | https://iot.sveaverken.cn      | sveaverken.cn.zip           |
| 斯维垦    | 中国  | 香港  | 8443 | https://iot-hk.sveaverken.cn   | sveaverken.cn.zip           |
| 斯维垦    | 日本  | 生产  | 8443 | https://iot-jp.sveaverken.com  | sveaverken.com.zip          |
| 斯维垦    | 美国  | 生产  | 8443 | https://iot-us.sveaverken.com  | sveaverken.com.zip          |
| 斯维垦    | 欧洲  | 生产  | 8443 | https://iot-ne.sveaverken.com  | sveaverken.com.zip          |

1.2 产品物模型

IoT平台所有终端接入协议均使用物模型，功能定义参考  物模型传统表格形式

IoT平台会在线进行录入和管理。所有终端对接平台前都需要完成物模型的在线录入，方可进行实际的开发联调。

1.3 资源申请(必要)

| 新产品如需接入IoT平台，可以通过发起飞书工单流程，完成1.3.1-1.3.4的资源开通，接入中遇到问题参照最后一节常见问题或1.4的技术支持。可通过飞书扫描下方二维码或工作台-审批-IoT系统及运维找到申请流程。 |
| ----------------------------------------------------------------------------------------------------------- |

![](IoT三方接入流程和规范说明_images/image_1.png)

![](IoT三方接入流程和规范说明_images/image_2.png)

1.3.1 平台资源申请(新产品pdk)@Milo.Ju

| 产品pdk必须首先完成申请，设备在使用前需要在物联网平台注册，否则MQTT客户端无法连接 |
| -------------------------------------------- |

1.3.2 服务间调用授权申请（APPID）@Milo.Ju

1.3.3 kafka通道资源申请（先完成1.3.1产品pdk申请）@Zhenglei.He

1.3.4 设备数据查询@Zhenglei.He

1.4 技术支持

任何对接过程中发现的问题，先从该文档内寻找帮助，同时可以加入售后服务总群。

![](IoT三方接入流程和规范说明_images/image_3.png)

2. [设备端]终端通道配置(MQTT)

2.1 MQTT连接配置

2.1.1 连接说明

| 重要： 1、如设备已启用设备指纹能力，此时需用户名/密码需使用指纹机密加密（安全方式）。指纹信息通过5.22、5.23章节自注册接口上送。 2、如设备未启用设备指纹能力，用户名/密码采用明文方式（目前方式）。后续废弃！！！       3、指纹接入流程参考文档 IOT设备指纹使用流程(V2) |
| -------------------------------------------------------------------------------------------------------------------------------------------------- |

| 参数       | 规范                                                 | 指纹加密 | 备注                                               |
| -------- | -------------------------------------------------- | ---- | ------------------------------------------------ |
| 代理地址     | emq-iot-test.fjdac.cn                              | 否    |                                                  |
| 端口       | 8884                                               | 否    |                                                  |
| 用户名/密码   | Productkey/Secret                                  | 是    | 如不知道，@Milo.Ju获取                                  |
| ClientID | ${productKey}:${deviceSn}:${timestamp}+randomId(6) | 否    | 样例：5G5xBKZV:SVEALQ15222200300ZC:1662521897111111 |

| 备注： 1、如设备不需要多连接能力【${timestamp}+randomId(6)】规则可不参考。可永久固化ClientId标识，亦可每次开机固化ClientId标识。无需每次连接都变化。 2、如设备存在频繁断电关机或间隔出现网络环境差场景（野外、电梯等），导致设备离线信息无法精准捕捉情况。参考情况1，固化ClientId标识。 |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

2.1.2 调参配置说明

| 参数            | 默认   | 备注                                                                                                                                       |
| ------------- | ---- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| clean session | true | 指示客户端是否应该以干净的会话连接到代理。如果设置为true，则客户端和代理之间的所有订阅和未确认的消息都将在断开连接时丢失。如果设置为false，它们将被保留，以便客户端可以在重新连接时恢复。client不变复用情况可为false。                    |
| keep-alive    | 60s  | 客户端和代理之间发送心跳消息的时间间隔，以确保连接仍然活跃。如果在指定的间隔内没有发送任何消息，客户端将发送一个PINGREQ消息，代理将回复一个PINGRESP消息。 灵敏度要求高，缩短时间60s->30s->15s->10s->5s。抗网络波动弱。反之则抗网络波动强。 |

2.1.3 消息质量等级通信（QoS）

| QoS | 发送方式                | 备注                                                                                                                                       |
| --- | ------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| 0   | At most once（最多一次）  | 尽操作环境所能提供的最大努力分发消息。消息可能会丢失。 消息可能会因为各种原因丢失，重复或顺序错乱，因此它提供了最多一次的消息传递保证。 这个级别的开销最小，因为不需要确认或重发机制。适用于对消息传递的一致性要求不高，且消息重复或丢失对系统影响不大的情况，例如传感器数据。 |
| 1   | At least once（至少一次） | 保证消息可以到达，但是可能会重复。 由于需要确认和可能的重发机制，相比 QoS 0，QoS 1 提供了更可靠的消息传递保证，但可能会引入更多的网络开销。                                                             |
| 2   | Exactly once（仅一次）   | 保证消息只到达一次。 最高的服务质量级别，它保证消息的精确一次传递。确认和重发机制被用于保证消息没有丢失，也不会被重复传递。 QoS 2 提供了最高的消息传递保证，但由于确认和重发机制的开销，它可能导致更大的网络开销。                            |

2.2 设备模拟工具

2.2.1 MQTTX客户端（推荐）

下载地址：

[该类型的内容暂不支持下载]

配置样例：

![](IoT三方接入流程和规范说明_images/image_4.png)

客户端高级配置参数示例：连接超时默认10s和存活时间默认90s(EMQ客户端失联计算规则：keepAlive*1.5)

![](IoT三方接入流程和规范说明_images/image_5.png)

2.2.2 MQTT.fx客户端

下载地址：

[mqttfx-1.7.1-windows-x64.exe]

配置样例：

![](IoT三方接入流程和规范说明_images/image_6.png)

客户端高级配置参数示例：连接超时默认10s和存活时间默认90s(客户端失联计算规则：keepAlive*1.5)

![](IoT三方接入流程和规范说明_images/image_7.png)

3. [设备端]终端上报设备数据(MQTT)[端->云]

| 所有带child的topic为网关子设备消息，topic中的带有gateway标识的为网关设备信息 |
| ------------------------------------------------- |

3.1 终端上报数据规范（必要）

元数据格式定义和要求：

数值型(byte、short、int、long、float、double):终端在上传数值类型的值时，必须采用无双引号value。且精度在支持精度范围。

时间型:终端在上传时间类型数据时，统一以long型unix时间戳上传。

布尔型(bool/boolean):终端在上传数值类型的值时，必须采用无双引号true或者false。

枚举型、字符串型、字符型:终端在上传字符串类型或者字符型的值时需要用使用双引号包裹上传。

KV结构数据：终端在上传数据时,KV结构数据（"key":value），如果key对应的value没有值则不要上传。

固件版本以及子模块版本：终端在上传固件版本数据时，主版本号version字段格式与各子模块版本号要求为d.d.d.d格式的字符串(字符串要求见元数据格式定义和要求)。

上报时间：终端上传数据携带时间戳[timestamp]必须为毫秒，时间戳时区统一是零时区，且时间戳在有效时间范围内。（规则：IoT服务器当前时间±10分钟以内（包含边界10分钟））。

数据大小：单条数据大小不超过262144(byte) ,等价于256kb，IOT主要负载状态和控制类数据交互，大报文（图片、地图等）请使用COS文件方式。

上报标记：默认响应数据"success": true，如为false, 云端识别为终端的无效数据，只做记录，无后续处理。

3.2 终端主动数据上报[JSON]

设备上报数据，通过自主上报是否响应结果字段(response)，平台根据标记结果字段构建下发响应通道，并回写响应结果。如需响应上报结果上报数据配置："response" : true。response为空或false,不响应上报结果。响应结果参见4.4章节。

| 注意："response" : true。此能力资源消耗高，非必要不使用！！！ |
| --------------------------------------- |

3.2.0 拓扑关系维护(网关设备)[信安风险，停用]

3.2.1.1 拓扑关系新增

如果走文档【5.14】或者【5.15】 http网关子设备注册的方式默认已创建好了拓扑关系，不需要单独调用此功能新增。

topic规范:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/topo/add

topic具体路径:

/sys/5G5xBKZV/default/SVEALQ15222200300ZC/topo/add

数据样例:

| JSON 代码块 {     "timestamp": 1694597874000,     "response": false,     "childList":[                  {         "productKey": "3YOAAMHZ",         "deviceSn": "SVBR01CL22C00002ZC"     }         ] } |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

3.2.1.2 拓扑关系删除

topic规范:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/topo/delete

topic具体路径:

/sys/5G5xBKZV/default/SVEALQ15222200300ZC/topo/delete

数据样例:

| JSON 代码块 {     "timestamp": 1694597874000,     "response": false,     "childList":[                  {         "productKey": "3YOAAMHZ",         "deviceSn": "SVBR01CL22C00002ZC"     }         ] } |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

3.2.1.3 拓扑关系查询

topic规范:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/topo/get

topic具体路径:

/sys/5G5xBKZV/default/SVEALQ15222200300ZC/topo/get

数据样例:

| JSON {     "timestamp": 1694597874000,     "response": true } |
| ------------------------------------------------------------- |

3.2.1 属性数据上报

直连/网关设备:

topic规范:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/properties/report

topic具体路径:

/sys/5G5xBKZV/default/SVEALQ15222200300ZC/properties/report

子设备设备:

topic规范:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/properties/report

topic具体路径:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/properties/report

数据样例:

| JSON {     "timestamp": 1627960319000,     "response" : false，//字段缺失或为false不响应上报结果，为true响应上报结果     "properties": {        //严格遵从物模型定义        "netWeight":15,        "tare":10,        "grossWeight":9     } } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

3.2.2 事件数据上报

直连/网关设备:

topic规范:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/event/${eventKey}

topic具体路径:

/sys/5KbEUaGt/default/Lionel/event/taskDetail

子设备设备:

topic规范:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/event/${eventKey}

topic具体路径:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/event/taskDetail

数据样例:

| JSON {     "timestamp": "1660100595858",     "response": false，//字段缺失或为false不响应上报结果，为true响应上报结果     "data": {        //严格遵从物模型定义     } } |
| ---------------------------------------------------------------------------------------------------------------------------------------- |

3.2.3 批量事件数据上报

直连/网关设备:

topic规范:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/batch/events/post

topic具体路径:

/sys/3YOAAMHZ/default/TESTROBOT/batch/events/post

网关子设备:

topic规范:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/batch/events/post

topic具体路径:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/batch/events/post

数据样例:

| JSON {     "timestamp": "1660100595858",//有效时间戳(时间距离当前时间不超过十分钟)     "response": false, //字段缺失或为false不响应上报结果，为true响应上报结果     "events": [                 {                         "timestamp": "1660100595858",//符合时间戳合法(字符串时间戳或者数值时间戳)                         "data": {                            //严格遵从物模型定义                         },                         "eventKey": ""//事件标识                 }         ],     "bizNo":""//终端定义业务批次号 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

3.2.4 固件版本上报(通用)

| 与物模型无关，固定格式 |
| ----------- |

直连/网关设备:

| 版本信息上报为平台默认信息收集，连接物联网平台的设备均需要按照此格式上报版本。其中version会被平台记录，properties中的子模块版本号的标识符，如啊app vcu 可灵活定义，平台不做记录，透传给下一级业务系统 |
| --------------------------------------------------------------------------------------------------------------- |

topic规范:

/ota/${productKey}/${moduleKey:default}/${deviceSn}/firmware/report

topic具体路径:

/ota/5G5xBKZV/default/SVEALQ15222200300ZC/firmware/report

网关子设备:

topic规范:

/ota/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/firmware/report

topic具体路径:

/ota/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/firmware/report

数据样例:

| JSON {     "version": "1.1.1.1",     "properties": {             },     "response": false,//字段缺失或为false不响应上报结果，为true响应上报结果     "timestamp": "1660296921000" } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------- |

3.2.5 ota升级结果上报

直连/网关设备:

topic规范:

/ota/${productKey}/${moduleKey:default}/${deviceSn}/result/report

topic具体路径:

/ota/5G5xBKZV/default/SVEALQ15222200300ZC/result/report

网关子设备:

topic规范:

/ota/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/result/report

topic具体路径:

/ota/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/result/report

数据样例

| JSON {     "timestamp": 1661428800000,     "response": false,//字段缺失或为false不响应上报结果，为true响应上报结果     "result":1, //1升级成功，2升级失败     "taskId": "000009h8" } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------ |

3.2.6 指令透传(需产品开启透传模式)

![](IoT三方接入流程和规范说明_images/image_8.png)

备注：支持跨MQTT服务器转发能力，实际场景几乎不存在。切换至设备自主订阅模式。

![](IoT三方接入流程和规范说明_images/image_9.png)

| 备注 接收终端订阅发送终端up_raw主题，实现透传转发能力。 |
| ------------------------------- |

直连/网关设备:

topic规范:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/thing/up_raw

topic具体路径:

/sys/5G5xBKZV/default/SVEALQ15222200300ZC/thing/up_raw

网关子设备:

topic规范:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/thing/up_raw

topic具体路径:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/thing/up_raw

数据样例(支持任意文本)

| JSON [][][][] |
| ------------- |

3.2.7 设备上线数据上报(网关子设备)

网关子设备:

topic规范:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/online

topic具体路径:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/online

数据格式：

| 参数名          | 是否必填 | 参数类型     | 说明                   |
| ------------ | ---- | -------- | -------------------- |
| timestamp    | 是    | timstamp | 数据上传时间戳              |
| response     | 是    | bool     | 是否响应数据上报结果           |
| clientid     | 是    | String   | 设备客户端id              |
| ipaddress    | 否    | String   | IP信息                 |
| connected_at | 否    | timstamp | 不填写，同数据上报timestamp时间 |

数据样例:

| JSON {   "timestamp": 1694398928013,   "response": false,   "clientid":"5KbEUaGt:Lionel:110",   "ipaddress":"192.168.0.201",   "connected_at": 1694398928013 } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------- |

3.2.8 设备离线数据上报(网关子设备)

网关子设备:

topic规范:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/offline

topic具体路径:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/offline

数据格式：

| 参数名             | 是否必填 | 参数类型     | 说明                   |
| --------------- | ---- | -------- | -------------------- |
| timestamp       | 是    | timstamp | 数据上传时间戳              |
| response        | 是    | bool     | 是否响应数据上报结果           |
| clientid        | 是    | String   | 设备客户端id              |
| disconnected_at | 否    | timstamp | 不填写，同数据上报timestamp时间 |

数据样例:

| JSON {   "timestamp": 1693984097781,   "response": false,   "clientid":"5KbEUaGt:Lionel:110",   "disconnected_at": 1693984097781 } |
| ---------------------------------------------------------------------------------------------------------------------------------- |

3.3 终端应答指令结果上报[JSON]

| 所有带child-reply的topic为网关子设备下行接收消息的应答消息，topic中的带有gateway标识的为网关设备信息 |
| ---------------------------------------------------------------- |

3.3.1 应答结果注意事项

| 1、应答messageId需要与接收到的下发messageId一致。 2、success设备正确响应平台设置为true或不填。success设置为false，表示设备响应请求，但结果为异常。 |
| ----------------------------------------------------------------------------------------------- |

3.3.2 属性设置应答

直连/网关设备:

topic规范:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/properties/write/reply

topic具体路径:

/sys/5G5xBKZV/default/SVEALQ15222200300ZC/properties/write/reply

网关子设备:

topic规范:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child-reply/${productKey}/${moduleKey:default}/${deviceSn}/properties/write/reply

topic具体路径:

/sys/5KbEUaGt/default/Lionel/child-reply/1QAOnzQk/default/Lionel/properties/write/reply

应答数据

1. 数据格式

| 参数名        | 是否必填 | 参数类型     | 说明                    |
| ---------- | ---- | -------- | --------------------- |
| timestamp  | 是    | timstamp | 数据上传时间戳               |
| messageId  | 是    | String   | 指令下发消息ID              |
| properties | 是    | JSON     | 应答的属性信息               |
| success    | 否    | Boolean  | true或者false,不填默认为true |

2. 数据样例

| JSON {     "timestamp": 1661428800000,     "messageId": "订阅的属性设置中的消息ID",     "properties": {         "物模型配置参数1": "参数值1"，         ...     },     "success": true } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |

3.3.3 服务应答

直连/网关设备:

| 终端在收到设备远程调研后（即服务），对需要应答的服务进行数据返回。并非所有服务都需要应答，实际依照平台物模型定义。 |
| --------------------------------------------------------- |

topic规范:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/function/invoke/reply

topic具体路径:

/sys/5G5xBKZV/default/SVEALQ15222200300ZC/function/invoke/reply

网关子设备:

topic规范:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child-reply/${productKey}/${moduleKey:default}/${deviceSn}/function/invoke/reply

topic具体路径:

/sys/5KbEUaGt/default/Lionel/child-reply/1QAOnzQk/default/Lionel/function/invoke/reply

应答数据

1. 数据格式

| 参数名        | 是否必填 | 参数类型     | 说明                    |
| ---------- | ---- | -------- | --------------------- |
| functionId | 是    | String   | 应答服务ID                |
| timestamp  | 是    | timstamp | 数据上传时间戳               |
| messageId  | 是    | String   | 指令下发消息ID              |
| output     | 是    | JSON     | 服务调用的应答内容             |
| success    | 否    | Boolean  | true或者false，不填默认为true |

2. 数据样例

| JSON {     "functionId": "订阅的服务调用信息中的服务ID",     "timestamp": 1661428800000,     "messageId": "订阅的服务调用信息中的消息ID",     "output": {         "command":"1",         ...     },     "success": true //字段固定为true } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

3.3.4 固件版本读取应答

直连/网关设备:

topic规范:

/ota/${productKey}/${moduleKey:default}/${deviceSn}/firmware/read/reply

topic具体路径:

/ota/5G5xBKZV/default/SVEALQ15222200300ZC/firmware/read/reply

网关子设备:

topic规范:

/ota/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child-reply/${productKey}/${moduleKey:default}/${deviceSn}/firmware/read/reply

topic具体路径:

/ota/5KbEUaGt/default/Lionel/child-reply/1QAOnzQk/default/Lionel/firmware/read/reply

应答数据

1. 数据格式

| 参数名        | 是否必填 | 参数类型     | 说明       |
| ---------- | ---- | -------- | -------- |
| timestamp  | 是    | timstamp | 数据上传时间戳  |
| messageId  | 是    | String   | 指令下发消息ID |
| properties | 是    | JSON     | 应答的子固件信息 |
| version    | 是    | String   | 固件主版本信息  |

2. 数据样例

| JSON {     "timestamp": 1661428800000,     "messageId": "订阅的属性设置中的消息ID",     "properties": {         "产品配置固件1": "固件1版本值"，         ...     },     "version": "1.1.1.1" } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

3.3.5 ota升级应答

直连/网关设备:

topic规范:

/ota/${productKey}/${moduleKey:default}/${deviceSn}/inform/reply

topic具体路径:

/ota/5G5xBKZV/default/SVEALQ15222200300ZC/inform/reply

网关子设备:

topic规范:

/ota/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child-reply/${productKey}/${moduleKey:default}/${deviceSn}/inform/reply

topic具体路径:

/ota/5KbEUaGt/default/Lionel/child-reply/1QAOnzQk/default/Lionel/inform/reply

应答数据

1. 数据格式

| 参数名       | 是否必填 | 参数类型     | 说明                                                |
| --------- | ---- | -------- | ------------------------------------------------- |
| timestamp | 是    | timstamp | 数据上传时间戳                                           |
| messageId | 是    | String   | 指令下发消息ID                                          |
| taskId    | 是    | String   | 应答的任务ID                                           |
| result    | 是    | Integer  | 1：同意并开始更新，2：设备非空闲，拒绝更新，3：任务ID不一致，拒绝更新，4：其他异常，拒绝更新 |

2. 数据样例

| JSON {     "timestamp": 1661428800000,     "messageId": "订阅的属性设置中的消息ID",     "result":1,     "taskId": "000009h8" } |
| ------------------------------------------------------------------------------------------------------------------- |

3.4 通用能力上报[JSON]

3.4.1 时间校准同步数据上报

topic规范:

/sys/${productKey}/${deviceSn}/time_sync

topic具体路径:

/sys/5G5xBKZV/SVEALQ15222200300ZC/time_sync

应答数据

1. 数据格式

| 参数名            | 是否必填 | 参数类型     | 说明       |
| -------------- | ---- | -------- | -------- |
| deviceSendTime | 是    | timstamp | 设备发送时间戳  |
| messageId      | 是    | String   | 指令下发消息ID |

2. 数据样例

| JSON {     "messageId" : "1589942558318084236",     "deviceSendTime" : 1667824781322  } |
| --------------------------------------------------------------------------------------- |

3.5 终端主动数据上报[Byte]

设备上报数据，通过自主上报是否响应结果字段(response)，平台根据标记结果字段构建下发响应通道，并回写响应结果。如需响应上报结果上报数据配置："response" : true。response为空或false,不响应上报结果。响应结果参见4.4章节。

| 注意： 1、"response" : true。此能力资源消耗高，非必要不使用！！！ 2、压缩算法为deflate算法，原始数据支持最大64KB数据。 3、payload数据格式为binary二进制数据流(byte[])。 |
| --------------------------------------------------------------------------------------------------------------- |

3.5.1 压缩属性数据上报

直连/网关设备:

topic规范:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/properties/report/compress

topic具体路径:

/sys/5G5xBKZV/default/SVEALQ15222200300ZC/properties/report/compress

子设备设备:

topic规范:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/properties/report/compress

topic具体路径:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/properties/report/compress

数据样例:

| 原始报文： {     "timestamp": 1627960319000,     "response" : false，//字段缺失或为false不响应上报结果，为true响应上报结果     "properties": {        //严格遵从物模型定义        "netWeight":15,        "tare":10,        "grossWeight":9     } } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

| PowerShell  #deflate算法压缩后字节数组(byte[])上报： 00000000 45 CD C1 0A 83 30 0C 06 E0 B3 7D 8A 92 B3 14 52 E....0....}....R 00000010 2D 96 BE C3 4E 7B 82 82 39 C8 70 2D 4D 84 0D F1 -...N{..9.p-M... 00000020 DD 57 EB D8 72 CB C7 FF 27 BB D2 75 20 97 94 A9 .W..r...'..u ... 00000030 C8 42 0C 61 6F D4 98 33 D1 0C 3A 68 87 06 7D AF .B.ao..3..:h..}. 00000040 BA 13 25 F2 E3 2E 51 B6 9A B5 FD 15 6E 78 4B 33 ..%...Q.....nxK3 00000050 41 C0 2F 69 78 D5 C5 3A E3 FE F2 AE 0D 34 76 D0 A./ix..:.....4v. 00000060 BF 17 47 3B 0A 85 38 A7 27 D3 F9 4B CA 46 57 03 ..G;..8.'..K.FW. 00000070 64 59 89 25 AE F9 74 9C 9C B7 D3 E0 71 F4 A3 57 dY.%..t.....q..W 00000080 9D 3A 3E -- -- -- -- -- -- -- -- -- -- -- -- -- .:> |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

4. [设备端]终端订阅下发数据(MQTT)[端<-云]

| 所有带child的topic为网关子设备下行消息，topic中的带有gateway标识的为网关设备信息 |
| --------------------------------------------------- |

4.1 属性设置指令订阅

4.1.1 终端订阅Topic

直连/网关设备:

topic格式:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/properties/write

topic样例:

/sys/5G5xBKZV/default/SVEALQ15222200300ZC/properties/write

网关子设备:

topic格式:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/properties/write

topic样例:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/properties/write

4.1.2终端订阅数据

1. 数据格式

| 参数名         | 是否必填 | 参数类型     | 说明                  |
| ----------- | ---- | -------- | ------------------- |
| timestamp   | 是    | timstamp | 数据上传时间戳             |
| messageId   | 是    | String   | 指令下发消息ID            |
| properties  | 是    | JSON     | 设置的属性信息             |
| messageType | 是    | String   | 固定值"WRITE_PROPERTY" |
| productKey  | 是    | String   | 产品Key               |
| moduleKey   | 是    | String   | 模块Key               |
| deviceId    | 是    | String   | 设备在IoT系统的内部ID       |
| deviceSn    | 是    | String   | 设备sn号               |
| headers     | 是    | JSON     | 消息头信息，后期拓展使用        |

2. 数据样例

| JSON {     "messageId": "1566722950176272384",     "deviceId": "1578655344737738752",     "deviceSn": "SVEALQ15222200300ZC",     "productKey": "5G5xBKZV",     "moduleKey": "default",     "headers": {         "productId": "5G5xBKZV"     },     "timestamp": 1662370834283,     "properties": {         "物模型配置参数1": "物模型配置参数值1",         ...     },     "messageType": "WRITE_PROPERTY" } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

4.2 固件版本读取订阅

4.2.1 终端订阅Topic

直连/网关设备:

topic格式:

/ota/${productKey}/${moduleKey:default}/${deviceSn}/firmware/read

topic样例:

/ota/5G5xBKZV/default/SVEALQ15222200300ZC/firmware/read

网关子设备:

topic格式:

/ota/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/firmware/read

topic样例:

/ota/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/firmware/read

4.2.2终端订阅数据

1. 数据格式

| 参数名          | 是否必填 | 参数类型      | 说明                 |
| ------------ | ---- | --------- | ------------------ |
| timestamp    | 是    | timstamp  | 数据上传时间戳            |
| messageId    | 是    | String    | 指令下发消息ID           |
| firmwareTags | 是    | JSONArray | 需要读取的固件标识列表        |
| messageType  | 是    | String    | 固定值"READ_FIRMWARE" |
| productKey   | 是    | String    | 产品Key              |
| moduleKey    | 是    | String    | 模块Key              |
| deviceId     | 是    | String    | 设备在IoT系统的内部ID      |
| deviceSn     | 是    | String    | 设备sn号              |
| headers      | 是    | JSON      | 消息头信息，后期拓展使用       |

2. 数据样例

| JSON {     "messageId": "1644144636542894080",     "deviceId": "1578655344737738752",     "deviceSn": "SVEALQ15222200300ZC",     "productKey": "5G5xBKZV",     "moduleKey": "default",     "headers": {         "async": false     },     "timestamp": 1680829602757,     "firmwareTags": [         //需要读取的固件标识[范围在IoT平台中产品配置的固件标识]     ],     "messageType": "READ_FIRMWARE" } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

4.3 服务调用指令订阅

4.3.1 终端订阅Topic

直连/网关设备:

| 服务即设备被平台远程控制，终端仅需订阅固定topic即可，通过下面数据包里面的functionId知道具体是哪个服务 |
| ---------------------------------------------------------- |

topic格式:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/function/invoke

topic样例:

/sys/5G5xBKZV/default/SVEALQ15222200300ZC/function/invoke

网关子设备:

topic格式:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/function/invoke

topic样例:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/function/invoke

4.3.2 终端订阅数据

| functionId这里就是物模型“服务”标识符。如reboot |
| -------------------------------- |

1. 数据格式

| 参数名         | 子项字段  | 是否必填 | 参数类型      | 说明                   |
| ----------- | ----- | ---- | --------- | -------------------- |
| timestamp   |       | 是    | timstamp  | 数据上传时间戳              |
| messageId   |       | 是    | String    | 指令下发消息ID             |
| functionId  |       | 是    | String    | 下发服务服务ID             |
| inputs      |       | 是    | JSONArray | 下发服务调用的参数组信息         |
|             | name  | 是    | String    | 物模型配置参数组名            |
|             | value | 是    | 依据物模型配置   | 物模型配置参数组值            |
| messageType |       | 是    | String    | 固定值"INVOKE_FUNCTION" |
| productKey  |       | 是    | String    | 产品Key                |
| moduleKey   |       | 是    | String    | 模块Key                |
| deviceSn    |       | 是    | String    | 设备Sn                 |
| deviceId    |       | 是    | String    | 设备在IoT系统的内部ID        |
| headers     |       | 是    | JSON      | 消息头信息，后期拓展使用         |

2. 数据样例

| JSON {     "messageId": "1566722030159884288",     "deviceId": "1578655344737738752",     "deviceSn": "SVEALQ15222200300ZC",     "productKey": "5G5xBKZV",     "moduleKey": "default",     "headers": {         "productId": "5G5xBKZV",         "async": false     },     "timestamp": 1662370614934,     "functionId": "pathControl",     "inputs": [         {             "name": "command",             "value": "1"         },          {             "name": "物模型配置2",             "value": 数值参数值2         },         ...     ],     "messageType": "INVOKE_FUNCTION" } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |

4.4 上报结果应答订阅(错误码释义见文档:错误码整理文档 )

| 属性、OTA、事件、批量事件、固件支持自主获取上报结果响应能力，结果响应通道构建原则为：${原始topic}+/reply。结果code码为校验结果，code码为00为上报成功。原始数据格式错误（非JSON）03,response无法获取，默认不响应，只能平台查看，或IoT SDK校验原始数据。 |
| ---------------------------------------------------------------------------------------------------------------------------------------------------- |

4.4.1 属性上报结果应答订阅（对应3.2.1属性上报）

4.4.1.1 终端订阅Topic

直连/网关设备:

topic格式:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/properties/report/reply

topic样例:

/sys/3YOAAMHZ/default/TESTROBOT/properties/report/reply

网关子设备:

topic格式:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/properties/report/reply

topic样例:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/properties/report/reply

4.4.1.2 终端订阅数据

1. 数据格式

| 参数名       | 子项字段 | 是否必填 | 参数类型     | 说明                                                                         |
| --------- | ---- | ---- | -------- | -------------------------------------------------------------------------- |
| timestamp |      | 是    | timstamp | 数据上传时间戳                                                                    |
| messageId |      | 否    | String   | IoT内部流转数据ID(数据合法且上报成功才有该字段)                                                |
| code      |      | 是    | String   | 上报结果码: 00:数据处理成功 03:原始数据不是json,无法解析（response无法获取，默认false.无响应） 其他错误码参见错误码文档 |

2. 数据样例

处理成功应答

| JSON {     "code": "00",     "messageId": "1628939027022684160",     "timestamp": 1677204302923 } |
| ------------------------------------------------------------------------------------------------- |

时间超限错误应答

| JSON {     "code": "01",     "timestamp": 1677122746766 } |
| --------------------------------------------------------- |

其他错误应答

| JSON {     "code": "43",     "timestamp": 1677131500644 } |
| --------------------------------------------------------- |

4.4.2 事件上报结果应答订阅（对应3.2.2事件上报）

4.4.2.1 终端订阅Topic

直连/网关设备:

topic格式:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/event/${eventKey}/reply

topic样例:

/sys/3YOAAMHZ/default/TESTROBOT/event/${eventKey}/reply

网关子设备:

topic格式:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/event/${eventKey}/reply

topic样例:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/event/${eventKey}/reply

4.4.2.2 终端订阅数据

1. 数据格式

| 参数名       | 子项字段 | 是否必填 | 参数类型     | 说明                                               |
| --------- | ---- | ---- | -------- | ------------------------------------------------ |
| timestamp |      | 是    | timstamp | 数据上传时间戳                                          |
| messageId |      | 否    | String   | IoT内部流转数据ID(数据合法且上报成功才有该字段)                      |
| code      |      | 是    | String   | 上报结果码: 00:数据处理成功 03:原始数据不是json,无法解析 其他错误码参见错误码文档 |

2. 数据样例

处理成功应答

| JSON {     "code": "00",     "messageId": "1628939027022684160",     "timestamp": 1677204302923 } |
| ------------------------------------------------------------------------------------------------- |

时间超限错误应答

| JSON {     "code": "01",     "timestamp": 1677122746766 } |
| --------------------------------------------------------- |

其他错误应答

| JSON {     "code": "43",     "timestamp": 1677131500644 } |
| --------------------------------------------------------- |

4.4.3 批量事件上报结果应答订阅（对应3.2.3批量事件上报）

4.4.3.1 终端订阅Topic

直连/网关设备:

topic格式:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/batch/events/post/reply

topic样例:

/sys/3YOAAMHZ/default/TESTROBOT/batch/events/post/reply

网关子设备:

topic格式:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/batch/events/post/reply

topic样例:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/batch/events/post/reply

4.4.3.2 终端订阅数据

1. 数据格式

| 参数名       | 子项字段 | 是否必填 | 参数类型     | 说明                                                            |
| --------- | ---- | ---- | -------- | ------------------------------------------------------------- |
| timestamp |      | 是    | timstamp | 数据上传时间戳                                                       |
| messageId |      | 否    | String   | IoT内部流转数据ID(数据合法且上报成功才有该字段)                                   |
| bizNo     |      | 否    | String   | 终端上传业务批次号(格式正确且有该字段才能正常回传)                                    |
| code      |      | 是    | String   | 上报结果码: 00:数据处理成功 03:原始数据不是json,无法解析 41:bizNo字段缺失 其他错误码参见错误码文档 |

2. 数据样例

处理成功应答

| JSON {     "bizNo": "bizNo_batch_01",     "code": "00",     "messageId": "1628939027022684160",     "timestamp": 1677204302923 } |
| -------------------------------------------------------------------------------------------------------------------------------- |

时间超限错误应答

| JSON {     "code": "01",     "timestamp": 1677122746766 } |
| --------------------------------------------------------- |

bizNo字段缺失应答

| JSON {     "code": "41",     "timestamp": 1677131360630 } |
| --------------------------------------------------------- |

其他错误应答

| JSON {     "bizNo": "bizNo_batch_01",     "code": "43",     "timestamp": 1677131500644 } |
| ---------------------------------------------------------------------------------------- |

4.4.4 固件版本上报结果应答订阅（对应3.2.4事件上报）

4.4.4.1 终端订阅Topic

直连/网关设备:

topic格式:

/ota/${productKey}/${moduleKey:default}/${deviceSn}/firmware/report/reply

topic样例:

/ota/3YOAAMHZ/default/TESTROBOT/firmware/report/reply

网关子设备:

topic格式:

/ota/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/firmware/report/reply

topic样例:

/ota/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/firmware/report/reply

4.4.4.2 终端订阅数据

1. 数据格式

| 参数名       | 子项字段 | 是否必填 | 参数类型     | 说明                                               |
| --------- | ---- | ---- | -------- | ------------------------------------------------ |
| timestamp |      | 是    | timstamp | 数据上传时间戳                                          |
| messageId |      | 否    | String   | IoT内部流转数据ID(数据合法且上报成功才有该字段)                      |
| code      |      | 是    | String   | 上报结果码: 00:数据处理成功 03:原始数据不是json,无法解析 其他错误码参见错误码文档 |

2. 数据样例

处理成功应答

| JSON {     "code": "00",     "messageId": "1628939027022684160",     "timestamp": 1677204302923 } |
| ------------------------------------------------------------------------------------------------- |

时间超限错误应答

| JSON {     "code": "01",     "timestamp": 1677122746766 } |
| --------------------------------------------------------- |

其他错误应答

| JSON {     "code": "43",     "timestamp": 1677131500644 } |
| --------------------------------------------------------- |

4.4.5 OTA升级上报结果应答订阅（对应3.2.5事件上报）

4.4.5.1 终端订阅Topic

直连/网关设备:

topic格式:

/ota/${productKey}/${moduleKey:default}/${deviceSn}/result/report/reply

topic样例:

/ota/3YOAAMHZ/default/TESTROBOT/result/report/reply

网关子设备:

topic格式:

/ota/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/result/report/reply

topic样例:

/ota/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/result/report/reply

4.4.5.2 终端订阅数据

1. 数据格式

| 参数名       | 子项字段 | 是否必填 | 参数类型     | 说明                                               |
| --------- | ---- | ---- | -------- | ------------------------------------------------ |
| timestamp |      | 是    | timstamp | 数据上传时间戳                                          |
| messageId |      | 否    | String   | IoT内部流转数据ID(数据合法且上报成功才有该字段)                      |
| code      |      | 是    | String   | 上报结果码: 00:数据处理成功 03:原始数据不是json,无法解析 其他错误码参见错误码文档 |

2. 数据样例

处理成功应答

| JSON {     "code": "00",     "messageId": "1628939027022684160",     "timestamp": 1677204302923 } |
| ------------------------------------------------------------------------------------------------- |

时间超限错误应答

| JSON {     "code": "01",     "timestamp": 1677122746766 } |
| --------------------------------------------------------- |

其他错误应答

| JSON {     "code": "43",     "timestamp": 1677131500644 } |
| --------------------------------------------------------- |

4.4.6 设备上线上报结果应答订阅（对应3.2.7事件上报）

4.4.6.1 终端订阅Topic

网关子设备:

topic格式:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/online/reply

topic样例:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/online/reply

4.4.6.2 终端订阅数据

1. 数据格式

| 参数名       | 子项字段 | 是否必填 | 参数类型     | 说明                                               |
| --------- | ---- | ---- | -------- | ------------------------------------------------ |
| timestamp |      | 是    | timstamp | 数据上传时间戳                                          |
| messageId |      | 否    | String   | IoT内部流转数据ID(数据合法且上报成功才有该字段)                      |
| code      |      | 是    | String   | 上报结果码: 00:数据处理成功 03:原始数据不是json,无法解析 其他错误码参见错误码文档 |

2. 数据样例

处理成功应答

| JSON {     "code": "00",     "messageId": "1628939027022684160",     "timestamp": 1677204302923 } |
| ------------------------------------------------------------------------------------------------- |

时间超限错误应答

| JSON {     "code": "01",     "timestamp": 1677122746766 } |
| --------------------------------------------------------- |

其他错误应答

| JSON {     "code": "43",     "timestamp": 1677131500644 } |
| --------------------------------------------------------- |

4.4.7 设备离线上报结果应答订阅（对应3.2.8事件上报）

4.4.7.1 终端订阅Topic

网关子设备:

topic格式:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/offline/reply

topic样例:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/offline/reply

4.4.7.2 终端订阅数据

1. 数据格式

| 参数名       | 子项字段 | 是否必填 | 参数类型     | 说明                                               |
| --------- | ---- | ---- | -------- | ------------------------------------------------ |
| timestamp |      | 是    | timstamp | 数据上传时间戳                                          |
| messageId |      | 否    | String   | IoT内部流转数据ID(数据合法且上报成功才有该字段)                      |
| code      |      | 是    | String   | 上报结果码: 00:数据处理成功 03:原始数据不是json,无法解析 其他错误码参见错误码文档 |

2. 数据样例

处理成功应答

| JSON {     "code": "00",     "messageId": "1628939027022684160",     "timestamp": 1677204302923 } |
| ------------------------------------------------------------------------------------------------- |

时间超限错误应答

| JSON {     "code": "01",     "timestamp": 1677122746766 } |
| --------------------------------------------------------- |

其他错误应答

| JSON {     "code": "43",     "timestamp": 1677131500644 } |
| --------------------------------------------------------- |

4.5 ota指令升级订阅

4.5.1 终端订阅Topic

直连/网关设备:

topic格式:

/ota/${productKey}/${moduleKey:default}/${deviceSn}/inform

topic样例:

/ota/5G5xBKZV/default/SVEALQ15222200300ZC/inform

网关子设备:

topic格式:

/ota/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/inform

topic样例:

/ota/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/inform

4.5.2终端订阅数据

1. 数据格式

| 参数名         | 是否必填 | 参数类型        | 说明            |
| ----------- | ---- | ----------- | ------------- |
| timestamp   | 是    | timstamp    | 数据上传时间戳       |
| messageId   | 是    | String      | 指令下发消息ID      |
| taskId      | 是    | String      | 指令下发的任务id     |
| upgradeList | 是    | StringArray | 需要升级的固件列表     |
| messageType | 是    | String      | 固定值"OTA"      |
| productKey  | 是    | String      | 产品Key         |
| moduleKey   | 是    | String      | 模块Key         |
| deviceId    | 是    | String      | 设备在IoT系统的内部ID |
| deviceSn    | 是    | String      | 设备sn号         |
| headers     | 是    | JSON        | 消息头信息，后期拓展使用  |

2. 数据样例

| JSON {     "messageId": "1663001286353149952",     "deviceId": "1646469713994760192",     "deviceSn": "TESTROBOT",     "productKey": "3YOAAMHZ",     "moduleKey": "default",     "headers": {         "async": false     },     "timestamp": 1685325378397,     "upgradeList": [         //配置的固件列表信息     ],     "taskId": "000009h8",     "messageType": "OTA" } |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

4.6 透传转发指令订阅(需转发路由信息支持)（废弃）

4.6.1 终端订阅Topic

直连/网关设备:

topic格式:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/thing/forward_raw

topic样例:

/sys/5G5xBKZV/default/SVEALQ15222200300ZC/thing/forward_raw

网关子设备:

topic格式:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/thing/forward_raw

topic样例:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/thing/forward_raw

4.6.2终端订阅数据

1. 数据格式(透传数据原样转发)

2. 数据样例

| JSON {     "timestamp": 1661428800000,     "result":1, //1升级成功，2升级失败     "taskId": "000009h8" } |
| ----------------------------------------------------------------------------------------------- |

4.7 设备透传下行指令订阅

4.7.1 终端订阅Topic

直连/网关设备:

topic格式:

/sys/${productKey}/${moduleKey:default}/${deviceSn}/thing/send_raw

topic样例:

/sys/5G5xBKZV/default/SVEALQ15222200300ZC/thing/send_raw

网关子设备:

topic格式:

/sys/${gateway_productKey}/${gateway_moduleKey:default}/${gateway_deviceSn}/child/${productKey}/${moduleKey:default}/${deviceSn}/thing/send_raw

topic样例:

/sys/5KbEUaGt/default/Lionel/child/1QAOnzQk/default/Lionel/thing/send_raw

4.7.2终端订阅数据

1. 数据格式(透传数据原样转发)

2. 数据样例

| JSON {     "timestamp": 1661428800000,     "result":1, //1升级成功，2升级失败     "taskId": "000009h8" } |
| ----------------------------------------------------------------------------------------------- |

4.8 终端时间校准同步应答订阅

终端向IoT平台请求时间，IoT将云端时间下发给终端，辅助终端完成时间校准。

| 时间校准过程说明： 设备端通过指定Topic向物联网平台发送消息，会携带发送时间deviceSendTime。 物联网平台接收设备端消息后，回复消息中，会增加接收消息的时间serverRecvTime和回复消息的时间serverSendTime。 设备端接收到物联网平台回复，会根据本地时间，给出接收回复的时间deviceRecvTime。 根据以上出现的4个时间，计算设备端与物联网平台的时间差，得出设备端获取到的，服务端当前的精确时间Time。 计算公式： (${serverRecvTime}+${serverSendTime}+${deviceRecvTime}-${deviceSendTime})/2。 |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

4.8.1 终端订阅Topic

topic格式:

/sys/${productKey}/${deviceSn}/time_sync/reply

topic样例:

/sys/5G5xBKZV/SVEALQ15222200300ZC/time_sync/reply

4.8.2终端订阅数据

1. 数据格式

| 参数名               | 是否必填 | 参数类型     | 说明       |
| ----------------- | ---- | -------- | -------- |
| messageId         | 是    | String   | 指令下发消息ID |
| deviceSendTime    | 是    | timstamp | 设备上传时间戳  |
| serverReceiveTime | 是    | timstamp | 平台接收时间戳  |
| serverSendTime    | 是    | timstamp | 平台下发时间戳  |

2. 数据样例

| JSON {         "messageId" : "1589942558318084236" ,         "deviceSendTime" : 1667824781322,         "serverReceiveTime" : 1692251744706,         "serverSendTime" : 1692251744706 } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5. [服务端][低频]平台对外开放API(Http/Https)

| 特别注意： 1、三方调用接口主要提供基础信息共享和设备控制能力，为中低频调用接口，不建议用于高频调用；业务方可通过缓存本地后实现高频访问。 2、高频数据获取参考章节6自行获取，并业务化处理。 3、接入方不合理调用平台接口，如发现以下典型情况：          a. 高频相同请求调用；           b. 批量轮询请求调用；       IoT平台会检查并通知相关接入方整改。接口返回结果以三方调用返回结果码code为准       4、三方调用平台接口实现通用的请求合并规则，原则是根据入参，缓存结果应对高频重复调用。规则：相同参数调用，最高支持1HZ频率（1次/s）。       5、三方调用平台接口实现通用的限流规则，原则是根据来源IP。规则：相同IP单API调用，最高支持1HZ频率（1次/s）。 |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

接口支持国际化：

| 语言  | HTTP Header参数          |
| --- | ---------------------- |
| 中文  | Accept-Language:zh     |
| 英文  | Accept-Language:en/不配置 |

三方调用返回结果码code解释:

| 分类   | 编码(code)                 | 中文描述                               | 备注                                      |
| ---- | ------------------------ | ---------------------------------- | --------------------------------------- |
| 正常响应 | request_handling         | 请求处理中                              | 1、业务根据code自定义多语言翻译                      |
| 正常响应 | client_offline           | 设备已离线                              | 1、业务根据code自定义多语言翻译                      |
| 正常响应 | time_out                 | 超时                                 | 1、业务根据code自定义多语言翻译                      |
| 限流响应 | rate_limit               | 限流                                 |                                         |
| 异常响应 | connection_lost          | 设备连接已断开                            | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | no_reply                 | 设备未回复                              | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | system_error             | 系统错误                               | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | unsupported_message      | 不支持的操作                             | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | parameter_error          | 参数错误                               | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | parameter_undefined      | 参数未定义                              | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | function_undefined       | 功能[{0}]未定义                         | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | property_undefined       | 属性未定义                              | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | unknown_parent_device    | 未知的网关设备                            | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | device_cyclic_dependence | 设备存在循环依赖                           | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | server_not_available     | 服务不可用                              | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | reply_function_error     | 应答的functionId [{0}] 错误,应答结果为 [{1}] | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | third_access_disable     | 当前授权已被禁用                           | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | third_access_expire      | 权限已过期，请联系平台管理员。                    | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | third_access_denied      | 权限不足,拒绝访问!                         | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | third_permission_denied  | 当前授权无权操作产品[{0}]下设备[{1}]            | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | app_not_found            | 三方授权码不存在                           | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | not_found                | 数据[{0}]不存在                         | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | duplicate_key            | 重复的数据:{0}                          | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | request_body_missing     | 请求体缺失                              | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | json_parsing_fail        | JSON解析失败,非法的数据格式                   | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | illegal_argument         | 非法参数                               | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | product_device_not_found | 产品[{0}]下设备[{1}]不存在或被禁用             | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | product_not_found        | 产品[{0}]不存在或被禁用                     | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | product_inconsistency    | 产品[{0}]配置错误                        | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | unknown                  | 未知错误                               | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |
| 异常响应 | validation_device_repeat | 设备编号重复:{0}                         | 1、业务可统一根据code转义，实现多语言友好化提示 2、错误后台记录提供排查 |

通用限流响应结果

| json {     "message": "System busy,too Many Requests.",     "status": 429,     "code": "rate_limit",     "timestamp": 1741068695069 } |
| ------------------------------------------------------------------------------------------------------------------------------------- |

5.1 远程控制

5.1.0 名词说明

说明：【属性】【服务】表示指令下发的类型，

5.1.1 【服务】属性设置(为异步调用接口,需要AppId)

1. 接口地址

测试环境hostAddress：https://iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/third/${productKey}/${moduleKey:default}/${deviceSn}/property?appId=${appId} |
| ---------------------------------------------------------------------------------------------------------------------- |

2. 请求方式

| PUT |
| --- |

3. 请求参数

请求参数为 符合属性物模型的JSON

参数严格遵从属性物模型配置，否则会导致数据发送失败

请求参数说明

| JSON {     "物模型配置属性标识符1": 值1,     "物模型配置属性标识符2": 值2,     ... } |
| -------------------------------------------------------------- |

4. 请求示例

| HTML https://iot-test.fjdynamics.cn/fj-pandas-iot/third/5G5xBKZV/default/SVEALQ15222200300ZC/property?appId=X50Vs66tKCMkl  {     "物模型配置属性1": "物模型配置属性值1",     ... } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       |           | 是否必填 | 参数类型    | 说明     |
| --------- | --------- | ---- | ------- | ------ |
| message   |           | 是    | String  | 结果信息   |
| status    |           | 是    | Integer | 状态码    |
| result    |           | 是    | JSON    | 结果信息   |
|           | messageId | 是    | String  | 指令序列号  |
| code      |           | 是    | String  | 发送信息   |
| timestamp |           | 是    | Long    | 当前时间ms |

2. 返回示例（异步为固定）

| JSON {     "message": "消息已发往设备,处理中...",     "result": {         "messageId": "1569508389270355968"     },     "status": 200,     "code": "request_handling",     "timestamp": 1663034934791 } |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       |           | 是否必填 | 参数类型    | 说明     |
| --------- | --------- | ---- | ------- | ------ |
| message   |           | 是    | String  | 结果信息   |
| status    |           | 是    | Integer | 状态码    |
| code      |           | 是    | String  | 发送信息   |
| timestamp |           | 是    | Long    | 当前时间ms |
| result    |           | 是    | JSON    | 结果信息   |
|           | messageId | 是    | String  | 指令序列号  |

2. 返回示例

| JSON {     "message": "设备已离线",     "result": {         "messageId": "1569507835097939968"     },     "status": 500,     "code": "client_offline",     "timestamp": 1663034802602 } |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5.1.2 【服务】功能指令下发(同异步可配，需要AppId)

| 注意事项 服务是否为异步调用是在物模型配置，同步调用超时时间为10s 异步则会立即返回命令下发成功与否的结果，设备执行后的数据返回需要订阅KAFKA通道获取 设备离线和指令参数不合法，服务调用不记录（只记录真实执行调用指令）；日志记录记录所有记录； 入参要在物模型定义范围内，参数可以缺失。入参不能出现未定义参数。 |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------- |

1. 接口地址

测试环境hostAddress：https://iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/third/${productKey}/${moduleKey:default}/${deviceSn}/function/${functionId}?appId=${appId} |
| ------------------------------------------------------------------------------------------------------------------------------------ |

2. 请求方式

POST

3. 请求参数

请求参数格式 符合属性物模型的json

参数严格遵从该服务定义的物模型，否则会导致数据发送失败

请求参数说明

| JSON {     "物模型服务参数标识符1": 值1,     "物模型服务参数标识符2": 值2,     ... } |
| -------------------------------------------------------------- |

4. 请求示例

| HTML https://iot-test.fjdynamics.cn/fj-pandas-iot/third/5G5xBKZV/default/SVEALQ15222200300ZC/function/pathControl?appId=X50Vs66tKCMkl  {     "command": 值1,     "物模型服务参数标识符2": 值2,     ... } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

异步应答结果

正常返回结果

1. 返回结构

| 参数名       |           | 是否必填 | 参数类型    | 说明     |
| --------- | --------- | ---- | ------- | ------ |
| message   |           | 是    | String  | 结果信息   |
| status    |           | 是    | Integer | 状态码    |
| result    |           | 是    | JSON    | 结果信息   |
|           | messageId | 是    | String  | 指令序列号  |
| code      |           | 是    | String  | 发送信息   |
| timestamp |           | 是    | Long    | 当前时间ms |

2. 返回示例（异步为固定）

| JSON {     "message": "消息已发往设备,处理中...",     "result": {         "messageId": "1569508389270355968"     },     "status": 200,     "code": "request_handling",     "timestamp": 1663034934791 } |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       |           | 是否必填 | 参数类型    | 说明     |
| --------- | --------- | ---- | ------- | ------ |
| message   |           | 是    | String  | 结果信息   |
| status    |           | 是    | Integer | 状态码    |
| code      |           | 是    | String  | 发送信息   |
| timestamp |           | 是    | Long    | 当前时间ms |
| result    |           | 是    | JSON    | 结果信息   |
|           | messageId | 是    | String  | 指令序列号  |

2. 返回示例

| JSON {     "message": "设备已离线",     "result": {         "messageId": "client_offline"     },     "status": 200,     "code": "client_offline",     "timestamp": 1663034802602 } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

同步应答结果

正常返回结果

1. 返回结构

| 参数名       |           | 是否必填 | 参数类型      | 说明     |
| --------- | --------- | ---- | --------- | ------ |
| message   |           | 是    | String    | 结果信息   |
| status    |           | 是    | Integer   | 状态码    |
| result    |           | 是    | JSONArray | 应答结果   |
|           | output    | 是    | JSON      | 结果信息   |
|           | messageId | 是    | String    | 指令序列号  |
| timestamp |           | 是    | Long      | 当前时间ms |

2. 返回示例

| JSON {     "message": "success",     "result": [         {             "output": {                 "终端应答属性值1": "值1",                 ...             },             "messageId": "1569511112577417216"         }     ],     "status": 200,     "timestamp": 1663035590087 } |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回参数

| 参数名       |           | 是否必填 | 类型      | 说明     |
| --------- | --------- | ---- | ------- | ------ |
| message   |           | 是    | String  | 结果信息   |
| status    |           | 是    | Integer | 状态码    |
| code      |           | 是    | String  | 错误信息   |
| timestamp |           | 是    | Long    | 当前时间ms |
| result    |           | 是    | JSON    | 结果信息   |
|           | messageId | 是    | String  | 指令序列号  |

2. 返回示例

| JSON {     "message": "设备已离线",     "result": {         "messageId": "1663001286353149952"     },     "status": 200,     "code": "client_offline",     "timestamp": 1663034802602 } |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5.1.3 【服务】OTA指令下发

1. 接口地址

| SQL https://${hostAddress}/fj-pandas-iot/third/{productKey}/{moduleKey}/{deviceSn}/ota?appId=${appId} |
| ----------------------------------------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名         | 是否必填 | 参数类型        | 说明            |
| ----------- | ---- | ----------- | ------------- |
| appId       | 是    | String      | appId(请求后挂参数) |
| taskId      | 是    | String      | 升级任务id        |
| upgradeList | 否    | StringArray | 升级固件版本列表      |

4. 请求示例

| JSON {     "taskId":"000009h8",     "upgradeList":[        "app"     ] } |
| ------------------------------------------------------------------------ |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       |           |        | 是否必填 | 参数类型      | 说明     |
| --------- | --------- | ------ | ---- | --------- | ------ |
| message   |           |        | 是    | String    | 结果信息   |
| status    |           |        | 是    | Integer   | 状态码    |
| result    |           |        | 是    | JSONArray | 应答结果   |
|           | output    |        |      | JSON      | 终端上传信息 |
|           |           | taskId | 是    | String    | 任务id   |
|           |           | result | 是    | Integer   | 升级结果   |
|           | messageId |        | 是    | String    | 指令序列号  |
| timestamp |           |        | 是    | Long      | 当前时间ms |

2. 返回参数示例

| JSON {     "message": "success",     "result": {         "output": {             "result": 1,             "taskId": "000009h8"         },         "messageId": "1663001286353149952"     },     "status": 200,     "timestamp": 1685325385396 } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回参数

| 参数名       |           | 是否必填 | 类型      | 说明     |
| --------- | --------- | ---- | ------- | ------ |
| message   |           | 是    | String  | 结果信息   |
| status    |           | 是    | Integer | 状态码    |
| code      |           | 是    | String  | 错误信息   |
| timestamp |           | 是    | Long    | 当前时间ms |
| result    |           | 是    | JSON    | 结果信息   |
|           | messageId | 是    | String  | 指令序列号  |

2. 返回示例

| JSON {     "message": "设备已离线",     "result": {         "messageId": "1569507835097939968"     },     "status": 500,     "code": "client_offline",     "timestamp": 1663034802602 } |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5.1.4 【服务】透传指令下发(仅支持透传产品允许使用)

1. 接口地址

| SQL https://${hostAddress}/fj-pandas-iot/third/{productKey}/{moduleKey}/{deviceSn}/raw/send?appId=${appId} |
| ---------------------------------------------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名   | 是否必填 | 参数类型               | 说明            |
| ----- | ---- | ------------------ | ------------- |
| appId | 是    | String             | appId(请求后挂参数) |
| raw   | 是    | String或者JsonObject | 透传指令原始报文      |

4. 请求示例

| JSON {     "raw":{         "device":"test",         "timestamp": 99966678     } } |
| --------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       |           | 是否必填 | 参数类型    | 说明     |
| --------- | --------- | ---- | ------- | ------ |
| message   |           | 是    | String  | 结果信息   |
| status    |           | 是    | Integer | 状态码    |
| result    |           | 是    | JSON    | 结果信息   |
|           | messageId | 是    | String  | 指令序列号  |
| code      |           | 是    | String  | 发送信息   |
| timestamp |           | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "消息已发往设备,处理中...",     "result": {         "messageId": "1569508389270355968"     },     "status": 200,     "code": "request_handling",     "timestamp": 1663034934791 } |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       |           | 是否必填 | 参数类型    | 说明     |
| --------- | --------- | ---- | ------- | ------ |
| message   |           | 是    | String  | 结果信息   |
| status    |           | 是    | Integer | 状态码    |
| code      |           | 是    | String  | 发送信息   |
| timestamp |           | 是    | Long    | 当前时间ms |
| result    |           | 是    | JSON    | 结果信息   |
|           | messageId | 是    | String  | 指令序列号  |

2. 返回示例

| JSON {     "message": "设备已离线",     "result": {         "messageId": "1569507835097939968"     },     "status": 500,     "code": "client_offline",     "timestamp": 1663034802602 } |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5.2 【注册】设备自注册【废弃】[信安等级低]

| 注意事项 设备注册要求产品下设备sn号唯一，设备SN规则：支持大小写字母、数字 设备注册会对产品pdk与产品密钥进行验证 默认端口（443），已废弃，不支持指纹更新。[信安等级低] 优先使用5.22鉴权注册接口和5.23加密注册接口！！！ |
| ----------------------------------------------------------------------------------------------------------------------- |

1. 接口地址

测试环境hostAddress：https://iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/device/instance/register |
| ------------------------------------------------------------------ |

2. 请求方式

POST

3. 请求参数

| 参数名           | 是否必填 | 参数类型    | 说明                                                 |
| ------------- | ---- | ------- | -------------------------------------------------- |
| productKey    | 是    | String  | 产品pdk                                              |
| productSecret | 是    | String  | 产品Secret                                           |
| deviceSn      | 是    | String  | 设备Sn号 格式校验：支持大小写字母和数字，不超过30个字符； 产品下唯一性校验；          |
| name          | 否    | String  | 设备名称 格式校验：支持中文、英文字母、数字、和特殊字符_-@()（），不超过30个字符       |
| fingerprint   | 否    | String  | 设备指纹 硬件特征码，如 CPU ID + MAC + ROM 校验和等,限定[32~256]个字符 |
| fpUpdate      | 否    | Boolean | 是否更新设备指纹， 默认false，当为true执行指纹更新逻辑                   |

4. 请求示例

| HTML https://iot-test.fjdynamics.cn/fj-pandas-iot/device/instance/register {     "productKey": "gAAPBC5Z",     "productSecret": "XF5OAc0dFeOrbueR",     "deviceSn": "testAutoRegister005",     "name": "测试设备注册5号设备",     "fingerprint": "8c859d0ad7f3e19c6e4a937b8f0d2c5a" } |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       |              | 是否必填 | 参数类型    | 说明         |
| --------- | ------------ | ---- | ------- | ---------- |
| message   |              | 是    | String  | 值为:success |
| status    |              | 是    | Integer | 值为:200     |
| result    |              | 是    | JSON    | 结果信息       |
|           | deviceSn     | 是    | String  | 设备sn号      |
|           | productKey   | 是    | String  | 产品Key      |
|           | name         | 否    | String  | 设备名称       |
|           | autoRegister | 否    | Integer | 设备自注册      |
|           | fingerprint  | 否    | String  | 设备指纹       |
| code      |              | 是    | String  | 发送信息       |
| timestamp |              | 是    | Long    | 当前时间ms     |

2. 返回示例

| JSON {     "message": "success",     "result": {         "name": "测试设备注册5号设备",         "deviceSn": "hx002",         "fingerprint": "8c859d0ad7f3e19c6e4a937b8f0d2c5a",         "autoRegister": 1,         "productKey": "axN2H4Vv"     },     "status": 200,     "timestamp": 1665299570638 } |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "产品[gAAPBC5Z]下设备编码[testAutoRegister005]已存在",     "status": 400,     "code": "duplicate_key",     "timestamp": 1665299484570 } |
| --------------------------------------------------------------------------------------------------------------------------------------------------- |

5.3 【平台】设备查询

| 注意事项 权限校验会对接入码appId和产品productKey进行校验 |
| ------------------------------------ |

1. 接口地址

测试环境hostAddress：https://iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/third/device/instance/_query |
| ---------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名        | 是否必填 | 参数类型     | 说明            |
| ---------- | ---- | -------- | ------------- |
| appId      | 是    | String   | appId         |
| appToken   | 否    | String   | appToken      |
| productKey | 是    | String   | 产品pdk         |
| deviceSn   | 否    | String   | 设备Sn号（模糊匹配）   |
| pageIndex  | 是    | Integer  | 页码（从1开始）      |
| pageSize   | 是    | Interger | 每页数量（不大于2000） |

4. 请求示例

| HTML https://iot-test.fjdynamics.cn/fj-pandas-iot/third/device/instance/_query {     "appId": "xxx",     "appToken": "",     "productKey": "xxx",     "pageIndex": 1,     "pageSize": 0 } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       |           |                | 是否必填 | 参数类型    | 说明                                                                                 |
| --------- | --------- | -------------- | ---- | ------- | ---------------------------------------------------------------------------------- |
| message   |           |                | 是    | String  | 值为:success                                                                         |
| status    |           |                | 是    | Integer | 值为:200                                                                             |
| result    |           |                | 是    | JSON    | 结果信息                                                                               |
|           | pageIndex |                | 是    | Integer | 页码                                                                                 |
|           | pageSize  |                | 是    | Integer | 每页数量                                                                               |
|           | total     |                | 是    | Integer | 总页码                                                                                |
|           | data      |                | 是    | JSON    | 数据列表                                                                               |
|           |           | productKey     | 是    | String  |                                                                                    |
|           |           | deviceSn       | 是    | String  |                                                                                    |
|           |           | name           | 是    | String  | 备注名称                                                                               |
|           |           | deviceType     | 是    | String  | 设备类型（ device-直连设备；childrenDevice-网关子设备； gateway-网关设备）                              |
|           |           | linkMode       | 是    | list    | 联网方式（ 0-WIFI； 1-蜂窝网络；(2G/3G/4G/5G)  2-以太网； 3-自定义； 4-BLE； 5-ZigBee； 6-Modbus； 9-其他） |
|           |           | state          | 是    | String  | 离在线状态（ online-在线； offline-离线）                                                      |
|           |           | enabledState   | 是    | Integer | 启用状态（0-禁用；1-已启用）                                                                   |
|           |           | internetAccess | 是    | Integer | 入网状态（0-未入网；1-已入网）                                                                  |
|           |           | createTime     | 是    | Long    | 创建时间ms                                                                             |
|           |           | onlineDate     | 是    | Long    | 上线时间ms                                                                             |
|           |           | offlineDate    | 是    | Long    | 下线时间ms                                                                             |
| timestamp |           |                | 是    | Long    | 当前时间ms                                                                             |

2. 返回示例

| JSON {     "message": "success",     "result": {         "pageIndex": 1,         "pageSize": 25,         "total": 1,         "data": [             {                 "deviceId": "pmv4ocq9f4p",                 "productKey": "lnVzkzQx",                 "deviceSn": "pmv4ocq9f4p",                 "name": "数据流转测试",                 "deviceType": "device",                 "linkMode": [                     0                 ],                 "createTime": 1660638657320,                 "state": "offline",                 "enabledState": 1,                 "internetAccess": 1             }         ]     },     "status": 200,     "timestamp": 1665298752003 } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "每页数量不能大于2000条",     "result": [         {             "property": "pageSize",             "message": "每页数量不能大于2000条"         }     ],     "status": 400,     "code": "illegal_argument",     "timestamp": 1665307574655 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |

5.4 【平台】设备状态查询（废弃）

| 此接口已拆分为5.20章节,5.21章节两个接口。不支持高频调用，仅作为数据开放和分享。 |
| -------------------------------------------- |

| 注意事项 权限校验会对接入码appId和产品productKey以及设备sn进行校验 非必要避免高频调用，调用间隔建议大于4s，如使用1s频率调用，查询属性数据为空需自行处理。 |
| ---------------------------------------------------------------------------------------- |

1. 接口地址

测试环境hostAddress：https://iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/third/${productKey}/${moduleKey:default}/${deviceSn}/latest/info?appId=${appId} |
| ------------------------------------------------------------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

无

4. 请求示例

| HTML https://iot-test.fjdynamics.cn/fj-pandas-iot/third/AGAweoLW/default/R1931YL00/latest/info?appId=6pqvKV6yo82mJ |
| ------------------------------------------------------------------------------------------------------------------ |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       |                    |                    | 是否必填 | 参数类型      | 说明                          |
| --------- | ------------------ | ------------------ | ---- | --------- | --------------------------- |
| message   |                    |                    | 是    | String    | 值为:success                  |
| status    |                    |                    | 是    | Integer   | 值为:200                      |
| result    |                    |                    | 是    | JSON      | 结果信息                        |
|           | productName        |                    | 是    | String    | 产品名称                        |
|           | productKey         |                    | 是    | String    | 产品key                       |
|           | name               |                    | 是    | String    | 设备名称                        |
|           | deviceSn           |                    | 是    | String    | 设备sn                        |
|           | state              |                    | 是    | String    | 离在线状态（online-在线；offline-离线） |
|           | enabledState       |                    | 是    | Integer   | 启用状态（0-禁用；1-已启用）            |
|           | internetAccess     |                    | 是    | Integer   | 入网状态（0-未入网；1-已入网）           |
|           | firstAccessTime    |                    | 是    | Long      | 首次入网时间ms                    |
|           | onlineDate         |                    | 是    | Long      | 上线时间ms                      |
|           | offlineDate        |                    | 是    | Long      | 下线时间ms                      |
|           | version            |                    | 否    | String    | 固件主版本                       |
|           | firmwareUpdateTime |                    | 否    | Long      | 固件信息更新时间                    |
|           | subFirmwareDetail  |                    | 否    | JSONArray | 子固件更新详情列表【固件定义顺序,全量固件】      |
|           |                    | id                 | 是    | String    | 子固件ID                       |
|           |                    | subFirmwareName    | 是    | String    | 子固件名称                       |
|           |                    | subFirmwareTag     | 是    | String    | 子固件标识                       |
|           |                    | description        | 是    | String    | 子固件描述                       |
|           |                    | createTime         | 是    | String    | 子固件创建时间                     |
|           |                    | subFirmwareVersion | 否    | String    | 子固件当前版本                     |
|           |                    | updateTime         | 否    | Long      | 子固件当前版本更新时间                 |
|           | properties         |                    | 是    | JSON      | 数据列表                        |
|           |                    | moduleKey          | 是    | String    | 模块标识                        |
|           |                    | property           | 是    | String    | 参数标识                        |
|           |                    | propertyName       | 是    | String    | 参数名称                        |
|           |                    | type               | 是    | String    | 参数类型                        |
|           |                    | value              | 是    | Object    | 参数值                         |
|           |                    | formatValue        | 是    | Object    | 格式化值（带单位）                   |
|           |                    | timestamp          | 是    | Long      | 设备上报时间ms                    |
|           |                    | createTime         | 是    | Long      | 创建时间ms                      |
|           | country            |                    | 否    | String    | 国家                          |
|           | province           |                    | 否    | String    | 省份                          |
|           | city               |                    | 否    | String    | 城市                          |
|           | isp                |                    | 否    | String    | 服务商                         |
| timestamp |                    |                    | 是    | Long      | 当前时间ms                      |

2. 返回示例

| JSON {     "message": "success",     "result": {         "productKey": "AGAweoLW",         "productName": "R-2215（路面终端套件）",         "name": "zx002",         "deviceSn": "R1931YL001",         "state": {             "text": "Online",             "value": "online"         },         "enabledState": 1,         "internetAccess": 1,         "firstAccessTime": 1670380476994,         "onlineDate": 1673263079145,         "offlineDate": 1673258963035,         "version": "10.5.4.1",         "firmwareUpdateTime": 1681383975287,         "ipAddress": "112.111.55.146",         "country": "中国",         "province": "福建省",         "city": "福州市",         "isp": "联通",         "subFirmwareDetail": [             {                 "id": "1642715991192186880",                 "subFirmwareName": "111111111111111111111111111111",                 "subFirmwareTag": "fdasssssdddddddddddd",                 "description": "",                 "createTime": 1680488987144             },             {                 "id": "1642715913740169216",                 "subFirmwareName": "app",                 "subFirmwareTag": "app",                 "description": "app",                 "createTime": 1680488968678             },             {                 "id": "1642715783812935680",                 "subFirmwareName": "app10",                 "subFirmwareTag": "app10",                 "description": "",                 "createTime": 1680488937701             },             {                 "id": "1642715692893286400",                 "subFirmwareName": "imu15",                 "subFirmwareTag": "imu15",                 "description": "imu15",                 "createTime": 1680488916024             },             {                 "id": "1642715646231654400",                 "subFirmwareName": "vcu30",                 "subFirmwareTag": "vcu30",                 "description": "vcu30",                 "createTime": 1680488904899             }         ],                 "properties": [             {                 "moduleKey": "default",                 "property": "sn",                 "propertyName": "SN号",                 "value": "R1931YL001",                 "formatValue": "R1931YL001",                 "timestamp": 1673258913491,                 "createTime": 1673258913729             },             {                 "moduleKey": "default",                 "property": "speed",                 "propertyName": "速度",                 "value": 2.34,                 "formatValue": "2.34 m/s",                 "timestamp": 1673258913491,                 "createTime": 1673258913729             },             {                 "moduleKey": "default",                 "property": "temperature3",                 "propertyName": "温度3",                 "value": 12.199999809265137,                 "formatValue": "12.199999809265137 ℃",                 "timestamp": 1673258913491,                 "createTime": 1673258913729             },             {                 "moduleKey": "default",                 "property": "temperature2",                 "propertyName": "温度2",                 "value": 12.199999809265137,                 "formatValue": "12.199999809265137 ℃",                 "timestamp": 1673258913491,                 "createTime": 1673258913729             },             {                 "moduleKey": "default",                 "property": "temperature1",                 "propertyName": "温度1",                 "value": 12.199999809265137,                 "formatValue": "12.199999809265137 ℃",                 "timestamp": 1673258913491,                 "createTime": 1673258913729             },             {                 "moduleKey": "default",                 "property": "yaw",                 "propertyName": "偏航角",                 "value": 122.19999694824219,                 "formatValue": "122.19999694824219 °",                 "timestamp": 1673258913491,                 "createTime": 1673258913729             },             {                 "moduleKey": "default",                 "property": "geoidHeight",                 "propertyName": "大地水准面高",                 "value": 0.0,                 "formatValue": "0.0 m",                 "timestamp": 1673258913491,                 "createTime": 1673258913729             },             ...            ]     },     "status": 200,     "timestamp": 1673263107142 } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       |     | 参数类型    | 说明     |
| --------- | --- | ------- | ------ |
| message   |     | String  | 错误信息   |
| status    |     | Integer | 状态码    |
| code      |     | String  | 错误码    |
| timestamp |     | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "产品[AGAweoLW]下设备[R1931YL00]不存在或被禁用",     "status": 404,     "code": "product_device_not_found",     "timestamp": 1673264965110 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------ |

5.5 【平台】产品查询

| 注意事项 权限校验会对接入码appId和产品productKey列表进行校验 |
| -------------------------------------- |

1. 接口地址

测试环境hostAddress：https://iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/third/product/_query |
| -------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名         | 是否必填 | 参数类型          | 说明                         |
| ----------- | ---- | ------------- | -------------------------- |
| appId       | 是    | String        | appId                      |
| appToken    | 否    | String        | appToken                   |
| productKeys | 否    | Array[String] | 产品pdk列表，可为空 规则：授权产品范围列表的子集 |
| pageIndex   | 是    | List          | 页码（从1开始）                   |
| pageSize    | 是    | Interger      | 每页数量（不大于2000）              |

4. 请求示例

| HTML https://iot-test.fjdynamics.cn/fj-pandas-iot/third/product/_query {     "appId": "xxx",     "appToken": "",     "productKeys": ["xxx"，"bbb"],     "pageIndex": 1,     "pageSize": 0 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       |           |                     | 是否必填 | 参数类型          | 说明                                                                                 |
| --------- | --------- | ------------------- | ---- | ------------- | ---------------------------------------------------------------------------------- |
| message   |           |                     | 是    | String        | 值为:success                                                                         |
| status    |           |                     | 是    | Integer       | 值为:200                                                                             |
| result    |           |                     | 是    | JSON          | 结果信息                                                                               |
|           | pageIndex |                     | 是    | Integer       | 页码                                                                                 |
|           | pageSize  |                     | 是    | Integer       | 每页数量                                                                               |
|           | total     |                     | 是    | Integer       | 总页码                                                                                |
|           | data      |                     | 是    | JSON          | 数据列表                                                                               |
|           |           | name                | 是    | String        | 产品名称                                                                               |
|           |           | productKey          | 是    | String        | 产品Key                                                                              |
|           |           | deviceType          | 是    | String        | 节点类型（ device-直连设备； childrenDevice-网关子设备； gateway-网关设备）                             |
|           |           | state               | 是    | String        | 发布状态（ 0-未发布； 1-已发布； 2-已下线）                                                         |
|           |           | dataFormat          | 是    | Integer       | 数据格式(0-ICA标准数据格式；1-直连/透传)                                                          |
|           |           | linkMode            | 是    | list          | 联网方式（ 0-WIFI； 1-蜂窝网络；(2G/3G/4G/5G)  2-以太网； 3-自定义； 4-BLE； 5-ZigBee； 6-Modbus； 9-其他） |
|           |           | dataCheckLevel      | 是    | Integer       | 数据校验级别(0-弱校验；1-强校验)                                                                |
|           |           | networkGuidance     | 是    | Boolean       | 是否支持配网（false-不支持；true-支持）                                                          |
|           |           | distributionNetwork | 否    | list[Integer] | 配网类型( 0-WIFI配网 ； 1-蓝牙配网 ； 2-AP配网 ； 3-EZ配网)                                         |
|           |           | description         | 是    | String        | 产品描述                                                                               |
| timestamp |           |                     | 是    | Long          | 当前时间ms                                                                             |

2. 返回示例

| JSON {     "message": "success",     "result": {         "pageIndex": 1,         "pageSize": 20,         "total": 1,         "data": [             {                 "name": "清扫机器人",                 "productKey": "gAAPBC5Z",                 "deviceType": {                     "text": "直连设备",                     "value": "device"                 },                 "description": "12121",                 "state": 1,                 "dataFormat": 0,                 "linkMode": [                     0                 ],                 "dataCheckLevel": 0,                 "networkGuidance": true,                 "distributionNetwork": [                     0,                     1                 ]             }         ]     },     "status": 200,     "timestamp": 1673235158817 } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "每页数量不能大于2000条",     "result": [         {             "property": "pageSize",             "message": "每页数量不能大于2000条"         }     ],     "status": 400,     "code": "illegal_argument",     "timestamp": 1665307574655 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |

5.6 【注册】设备批量注册接口

| 注意事项 权限校验会对接入码appId和产品productKey列表进行校验 |
| -------------------------------------- |

1. 接口地址

测试环境hostAddress：https://iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/third/device/instance/batchRegister |
| ----------------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名        |          | 是否必填 | 参数类型   | 说明                                           |
| ---------- | -------- | ---- | ------ | -------------------------------------------- |
| appId      |          | 是    | string | appId                                        |
| apptoken   |          | 否    | string | appToken                                     |
| productKey |          | 是    | string | 产品pdk                                        |
| deviceList |          | 是    | list   | 设备清单 最多同时添加1000台设备                           |
|            | deviceSn | 是    | string | 设备编号 格式校验：支持大小写字母和数字，不超过30个字符； 产品下唯一性校验；     |
|            | name     | 是    | String | 设备名称 格式校验：支持中文、英文字母、数字、和特殊字符_-@()（），不超过30个字符 |

4. 请求示例

| HTML https://iot-test.fjdynamics.cn/fj-pandas-iot/third/device/instance/batchRegister {     "appId": "xxx",     "productKey": "xxx",     "deviceList": [         {             "name": "6",             "deviceSn": "6"         },         {             "name": "7",             "deviceSn": "7"         }     ] } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明         |
| --------- | ---- | ------- | ---------- |
| message   | 是    | String  | 值为:success |
| status    | 是    | Integer | 值为:200     |
| result    | 是    | String  | 结果信息       |
| timestamp | 是    | Long    | 当前时间ms     |

2. 返回示例

| JSON {     "message": "success",     "result": "成功2条, 库中重复0条, 跳过0条",     "status": 200,     "timestamp": 1675315951155 } |
| ------------------------------------------------------------------------------------------------------------------------ |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "备注名称支持中文、英文字母、数字、和特殊字符_-@()（）",     "result": [         {             "property": "deviceList[0].name",             "message": "备注名称支持中文、英文字母、数字、和特殊字符_-@()（）"         }     ],     "status": 400,     "code": "illegal_argument",     "timestamp": 1675318375322 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |

5.7 【平台】产品固件列表查询

| 注意事项 权限校验会对接入码appId和产品productKey列表进行校验 |
| -------------------------------------- |

1. 接口地址

测试环境hostAddress：https://iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/third/sub_firmware/query/${productKey}?appId=${appId} |
| ----------------------------------------------------------------------------------------------- |

2. 请求方式

GET

3. 请求参数

| 参数名        |     | 是否必填 | 参数类型   | 说明       |
| ---------- | --- | ---- | ------ | -------- |
| appId      |     | 是    | string | appId    |
| apptoken   |     | 否    | string | appToken |
| productKey |     | 是    | string | 产品pdk    |

4. 请求示例

| HTML https://iot-test.fjdynamics.cn/fj-pandas-iot/third/sub_firmware/query/3YOAAMHZ?appId=ByuQDcac7XD0g |
| ------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       |         |                 | 是否必填 | 参数类型    | 说明                                          |
| --------- | ------- | --------------- | ---- | ------- | ------------------------------------------- |
| message   |         |                 | 是    | String  | 值为:success                                  |
| status    |         |                 | 是    | Integer | 值为:200                                      |
| result    |         |                 | 是    | String  | 结果信息                                        |
|           | current |                 |      |         | 固件列表： current -当前发布 history - 历史 draft - 草稿 |
|           |         | id              | 是    | String  | ID                                          |
|           |         | subFirmwareName | 是    | String  | 固件名称                                        |
|           |         | subFirmwareTag  | 是    | String  | 固件标识                                        |
|           |         | description     | 是    | String  | 描述                                          |
|           |         | createTime      | 是    | Long    | 创建时间                                        |
| timestamp |         |                 | 是    | Long    | 当前时间ms                                      |

2. 返回示例

| JSON {     "message": "success",     "result": {         "current": [             {                 "id": "1643063920040165376",                 "subFirmwareName": "车机版本号",                 "subFirmwareTag": "imu",                 "description": "",                 "createTime": 1680571939846             },             {                 "id": "1643063868194406400",                 "subFirmwareName": "车控版本号",                 "subFirmwareTag": "vcu",                 "description": "",                 "createTime": 1680571927485             },             {                 "id": "1643063809935523840",                 "subFirmwareName": "App版本号",                 "subFirmwareTag": "app",                 "description": "",                 "createTime": 1680571913595             }         ],         "draft": [             {                 "id": "1643063920040165376",                 "subFirmwareName": "车机版本号",                 "subFirmwareTag": "imu",                 "description": "",                 "createTime": 1680571939846             },             {                 "id": "1643063868194406400",                 "subFirmwareName": "车控版本号",                 "subFirmwareTag": "vcu",                 "description": "",                 "createTime": 1680571927485             },             {                 "id": "1643063809935523840",                 "subFirmwareName": "App版本号",                 "subFirmwareTag": "app",                 "description": "",                 "createTime": 1680571913595             }         ],         "history": []     },     "status": 200,     "timestamp": 1680595583416 } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "权限不足,拒绝访问!",     "status": 403,     "code": "third_access_denied",     "timestamp": 1680595991852 } |
| -------------------------------------------------------------------------------------------------------------------------- |

5.8 【平台】多设备详情列表查询

| 注意事项 权限校验会对接入码appId和产品productKey以及设备sn进行校验 单次查询限制100个 |
| ----------------------------------------------------- |

1. 接口地址

测试环境hostAddress：https://iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/third/device/instance/multi/_query |
| ---------------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名      |            | 参数类型      | 是否必填 | 说明                  |
| -------- | ---------- | --------- | ---- | ------------------- |
| appID    |            | String    | 是    | appId               |
| appToken |            | String    | 否    | appToken            |
| devices  |            | JSONArray | 是    | 设备查询信息列表数不超过100个    |
|          | productKey | String    | 是    | 即productkey，产品唯一标识符 |
|          | deviceSn   | String    | 是    | 设备唯一标识符             |

4. 请求示例

| JSON https://iot-test.fjdynamics.cn/fj-pandas-iot/third/device/instance/multi/_query {     "appId": "hexH4t8rjGpfB",     "devices": [         {             "productKey": "3YOAAMHZ",             "deviceSn": "TESTROBOT"         },         {             "productKey": "fPkn5LBm",             "deviceSn": "rtfc2d6vu69"         },         {             "productKey": "iwnu8UmC",             "deviceSn": "FJLQ10121219518CB"         }     ] } |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果（创建时间、设备sn倒序排列）

正常返回结果

1. 返回结构

| 参数名       |                 |       | 是否必填 | 参数类型        | 说明                                                                         |
| --------- | --------------- | ----- | ---- | ----------- | -------------------------------------------------------------------------- |
| message   |                 |       | 是    | String      | 值为:success                                                                 |
| status    |                 |       | 是    | Integer     | 值为:200                                                                     |
| result    |                 |       | 是    | JSON        | 结果信息                                                                       |
|           | productKey      |       | 是    | String      | 所属产品唯一标识                                                                   |
|           | productName     |       | 是    | String      | 所属产品名称                                                                     |
|           | deviceSn        |       | 是    | String      | 设备唯一标识符                                                                    |
|           | name            |       | 是    | String      | 即备注名称                                                                      |
|           | deviceType      |       | 是    | JSON        | 设备类型: device-直连设备；gateway-网关设备；childrenDevice-网关子设备                        |
|           |                 | text  | 是    | String      | 设备类型说明                                                                     |
|           |                 | value | 是    | String      | 设备类型值                                                                      |
|           | linkMode        |       | 是    | StringArray | 连网方式(0 WIFI  1 蜂窝网络(2G/3G/4G/5G) 2 以太网 3 自定义 4 BLE 5 ZigBee 6 Modbus 9 其他) |
|           | createTime      |       | 是    | Long        | 设备在平台创建的时间                                                                 |
|           | firstAccessTime |       | 否    | Long        | 设备首次入网时间                                                                   |
|           | enabledState    |       | 是    | Byte        | 启用状态，0代表禁用，1代表启用                                                           |
|           | state           |       | 是    | JSON        | 设备状态:offline-离线；online-在线                                                  |
|           |                 | text  | 是    | String      | 设备状态说明                                                                     |
|           |                 | value | 是    | String      | 设备类型值                                                                      |
|           | internetAccess  |       | 是    | Byte        | 0：未入网；1：已入网                                                                |
|           | onlineDate      |       | 否    | Long        | 最近一次设备发生上线行为的时间                                                            |
|           | ipAddress       |       | 否    | String      | 最近一次设备发生上线行为的IP地址 如：59.174.224.252                                         |
|           | address         |       | 否    | String      | 最近一次设备发生上线行为的IP地址解析 如：中国,湖北省,武汉市                                           |
|           | offlineDate     |       | 否    | Long        | 最近一次设备发生下线行为的时间                                                            |
|           | country         |       | 否    | String      | 国家                                                                         |
|           | province        |       | 否    | String      | 省份                                                                         |
|           | city            |       | 否    | String      | 城市                                                                         |
|           | isp             |       | 否    | String      | 服务商                                                                        |
| timestamp |                 |       | 是    | Long        | 当前时间ms                                                                     |

2. 返回示例

| JSON {     "message": "success",     "result": [         {             "productKey": "3YOAAMHZ",             "productName": "小清扫机器人_R1919",             "name": "",             "deviceSn": "TESTROBOT",             "state": {                 "text": "未启用",                 "value": "notActive"             },             "enabledState": 0,             "internetAccess": 1,             "version": "10.5.4.1",             "firstAccessTime": 1681383975287,             "onlineDate": 1681383975287,             "offlineDate": 1681383975567,             "linkMode": [                 0             ],             "deviceType": {                 "text": "直连设备",                 "value": "device"             },             "ipAddress": "192.168.38.208",             "city": "内网IP",             "address": "内网IP",             "isp": "内网IP",             "createTime": 1681383944382         },         {             "productKey": "3YOAAMHZ",             "productName": "小清扫机器人_R1919",             "name": "12",             "deviceSn": "12",             "state": {                 "text": "离线",                 "value": "offline"             },             "enabledState": 0,             "internetAccess": 0,             "linkMode": [                 0             ],             "deviceType": {                 "text": "直连设备",                 "value": "device"             },             "createTime": 1678343521188         },         {             "productKey": "fPkn5LBm",             "productName": "lj产品002",             "name": "12",             "deviceSn": "rtfc2d6vu69",             "state": {                 "text": "离线",                 "value": "offline"             },             "enabledState": 1,             "internetAccess": 0,             "linkMode": [                 0             ],             "deviceType": {                 "text": "直连设备",                 "value": "device"             },             "country": "中国",             "province": "江苏省",             "city": "南京市",             "address": "中国,江苏省,南京市",             "createTime": 1662639229127         }     ],     "status": 200,     "timestamp": 1681803914208 } |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5.9 【平台】产品商品列表查询

1. 接口地址

| HTML https://${hostAddress}/fj-pandas-iot/third/product/goods/_query |
| -------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名           | 是否必填 | 参数类型          | 说明                                               |
| ------------- | ---- | ------------- | ------------------------------------------------ |
| appId         | 是    | String        | appId                                            |
| appToken      | 否    | String        | appToken                                         |
| productKeys   | 否    | Array[String] | 产品pdk列表，可为空,最大为99个 规则：授权产品范围列表的子集                |
| goodsCodeList | 否    | Array[String] | 查询商品列表                                           |
| brand         | 否    | String        | 商品品牌                                             |
| goodsType     | 否    | String        | 商品类型                                             |
| extend        | 是    | Array[Int]    | 指定要返回的扩展信息类型。 1、商品信息，2：使用说明，3：操作视频，4：隐私政策，5：用户协议 |
| lang          | 是    | String        | 语言,语言编码列表                                        |
| defaultLang   | 否    | String        | 指定默认语言，不存在 -> 系统默认语言,语言编码列表                      |
| pageIndex     | 是    | List          | 页码（从1开始）                                         |
| pageSize      | 是    | Interger      | 每页数量（不大于2000）                                    |

4. 请求示例

| JSON {     "appId": "X50Vs66tKCMkl",     "extend": [         1,2,3,4,5     ],     "lang": "zh-rCN",     "pageIndex": 1,     "pageSize": 2000 } |
| ---------------------------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       | 参数        | 数据参数                | 子参数             | 子参数的子参数  | 是否必填 | 参数类型          | 说明                                                                                 |
| --------- | --------- | ------------------- | --------------- | -------- | ---- | ------------- | ---------------------------------------------------------------------------------- |
| message   |           |                     |                 |          | 是    | String        | 值为:success                                                                         |
| status    |           |                     |                 |          | 是    | Integer       | 值为:200                                                                             |
| result    |           |                     |                 |          | 是    | JSON          | 结果信息                                                                               |
|           | pageIndex |                     |                 |          | 是    | Integer       | 页码                                                                                 |
|           | pageSize  |                     |                 |          | 是    | Integer       | 每页数量                                                                               |
|           | total     |                     |                 |          | 是    | Integer       | 总页码                                                                                |
|           | data      |                     |                 |          | 是    | JSONArray     | 数据列表                                                                               |
|           |           | name                |                 |          | 是    | String        | 产品名称                                                                               |
|           |           | productKey          |                 |          | 是    | String        | 产品Key                                                                              |
|           |           | deviceType          |                 |          | 是    | JSON          | 节点类型（ device-直连设备； childrenDevice-网关子设备； gateway-网关设备）                             |
|           |           | state               |                 |          | 是    | Integer       | 发布状态（ 0-未发布； 1-已发布； 2-已下线）                                                         |
|           |           | dataFormat          |                 |          | 是    | Integer       | 数据格式(0-ICA标准数据格式；1-直连/透传)                                                          |
|           |           | linkMode            |                 |          | 是    | list[Integer] | 联网方式（ 0-WIFI； 1-蜂窝网络；(2G/3G/4G/5G)  2-以太网； 3-自定义； 4-BLE； 5-ZigBee； 6-Modbus； 9-其他） |
|           |           | dataCheckLevel      |                 |          | 是    | Integer       | 数据校验级别(0-弱校验；1-强校验)                                                                |
|           |           | description         |                 |          | 是    | String        | 产品描述                                                                               |
|           |           | networkGuidance     |                 |          | 是    | Boolean       | 是否支持配网（false-不支持；true-支持）                                                          |
|           |           | distributionNetwork |                 |          | 否    | list[Integer] | 配网类型( 0-WIFI配网 ； 1-蓝牙配网 ； 2-AP配网 ； 3-EZ配网)                                         |
|           |           | goods               |                 |          | 否    | JSONArray     | 商品信息                                                                               |
|           |           |                     | lang            |          | 是    | String        | 语言                                                                                 |
|           |           |                     | name            |          | 是    | String        | 商品名称                                                                               |
|           |           |                     | typeName        |          |      | String        | 商品类型名称                                                                             |
|           |           |                     | defaultLang     |          | 是    | String        | 默认语言                                                                               |
|           |           |                     | defaultName     |          | 是    | String        | 默认商品名称                                                                             |
|           |           |                     | defaultTypeName |          |      | String        | 默认商品类型名称                                                                           |
|           |           |                     | code            |          | 是    | String        | 商品编码                                                                               |
|           |           |                     | type            |          |      | String        | 商品类型                                                                               |
|           |           |                     | model           |          |      | String        | 商品型号                                                                               |
|           |           |                     | modelList       |          |      | Array[String] | 商品型号原始值                                                                            |
|           |           |                     | brand           |          |      | String        | 商品品牌                                                                               |
|           |           |                     | brandName       |          |      | String        | 商品品牌名称                                                                             |
|           |           |                     | image           |          | 否    | JSON          | 商品图片                                                                               |
|           |           |                     |                 | fileName | 是    | String        | 文件名称                                                                               |
|           |           |                     |                 | url      | 是    | String        | 文件链接                                                                               |
|           |           |                     |                 | md5      | 是    | String        | MD5                                                                                |
|           |           |                     |                 | fileSize | 是    | String        | 文件大小                                                                               |
|           |           | manul               |                 |          | 否    | JSONArray     | 使用说明                                                                               |
|           |           |                     | fileName        |          | 是    | String        | 文件名称                                                                               |
|           |           |                     | url             |          | 是    | String        | 文件链接                                                                               |
|           |           |                     | md5             |          | 是    | String        | MD5                                                                                |
|           |           |                     | fileSize        |          | 是    | String        | 文件大小                                                                               |
|           |           | tutorialVideo       |                 |          | 否    | JSONArray     | 操作视频                                                                               |
|           |           |                     | fileName        |          | 是    | String        | 文件名称                                                                               |
|           |           |                     | url             |          | 是    | String        | 文件链接                                                                               |
|           |           |                     | md5             |          | 是    | String        | MD5                                                                                |
|           |           |                     | fileSize        |          | 是    | String        | 文件大小                                                                               |
|           |           | privacyPolicy       |                 |          | 否    | JSON          | 隐私政策                                                                               |
|           |           |                     | fileName        |          | 是    | String        | 文件名称                                                                               |
|           |           |                     | url             |          | 是    | String        | 文件链接                                                                               |
|           |           |                     | md5             |          | 是    | String        | MD5                                                                                |
|           |           |                     | fileSize        |          | 是    | String        | 文件大小                                                                               |
|           |           | userAgreement       |                 |          | 否    | JSON          | 用户协议                                                                               |
|           |           |                     | fileName        |          | 是    | String        | 文件名称                                                                               |
|           |           |                     | url             |          | 是    | String        | 文件链接                                                                               |
|           |           |                     | md5             |          | 是    | String        | MD5                                                                                |
|           |           |                     | fileSize        |          | 是    | String        | 文件大小                                                                               |
| timestamp |           |                     |                 |          | 是    | Long          | 当前时间ms                                                                             |

2. 返回示例

| JSON {     "message": "success",     "result": {         "pageIndex": 1,         "pageSize": 2000,         "total": 2,         "data": [             {                 "name": "test0012",                 "productKey": "lnVzkzQx",                 "deviceType": {                     "text": "直连设备",                     "value": "device"                 },                 "description": "",                 "state": 1,                 "dataFormat": 0,                 "linkMode": [                     0                 ],                 "dataCheckLevel": 0,                 "networkGuidance": true,                 "distributionNetwork": [                     0,                     1                 ],                 "goods": [                     {                                                 "lang": "zh-rCN-",                         "type": "01001",                         "typeName": "",                         "defaultLang": "zh-rCN",                         "defaultName": "AT2疆驭套件（国内）",                         "defaultTypeName": "导航套件",                         "code": "1PBtNfxLwpHiQ",                         "model": "AT2",                         "modelList": [                             "AT2"                         ],                         "brand": "FJDynamic",                         "brandName": "FJDynamic",                         "image": {                             "fileName": "2.png",                             "url": "https://aggregate-cn-test-1304943718.cos.ap-nanjing.myqcloud.com/75b593.png",                             "md5": "d04f1b7ec7ab826829489c6d2aa12ed4",                             "fileSize": 99103                         }                     }],                 "tutorialVideo": []             },             {                 "name": "清扫机器人",                 "productKey": "3YOAAMHZ",                 "deviceType": {                     "text": "直连设备",                     "value": "device"                 },                 "state": 1,                 "dataFormat": 0,                 "linkMode": [                     0                 ],                 "dataCheckLevel": 0,                 "goods": [                     {                         "code": "8WMcnGvppLRIS",                         "type": "1663071796084670464",                         "model": "test-001,test-00",                         "modelList": [                             "test-001",                             "test-00"                         ],                         "brand": "FJDynamic",                         "brandName": "FJDynamic"                     },                     {                         "code": "BbSeiAVLO7CX2",                         "type": "1663071796625735680",                         "model": "test-002,test-00",                         "modelList": [                             "test-002",                             "test-00"                         ],                         "brand": "Sveabot",                         "brandName": "Sveabot"                     }                 ],                 "tutorialVideo": []             }         ]     },     "status": 200,     "timestamp": 1685351766172 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "拓展信息列表不为空",     "result": [         {             "property": "extend",             "message": "拓展信息列表不为空"         }     ],     "status": 400,     "code": "illegal_argument",     "timestamp": 1685411426278 } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5.10 【平台】商品类型查询

1. 接口地址

| HTML https://${hostAddress}/fj-pandas-iot/third/goods/type/_query |
| ----------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名      | 是否必填 | 参数类型   | 说明                                               |
| -------- | ---- | ------ | ------------------------------------------------ |
| appId    | 是    | String | appId                                            |
| appToken | 否    | String | appToken                                         |
| lang     | 否    | String | 语言,语言编码列表                                        |
| typeList | 否    | list   | 若用户不填写分类编码，则返回全部分类数据； 若用户填写分类编码，则返回指定编码的商品品分类信息； |

4. 请求示例

| JSON {     "appId":"pXIAiTKqCaVsr",     "lang":"en",     "typeList":[         "01","01001"     ] } |
| -------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       | 参数   | 子参数      | 子参数的子参数 | 是否必填 | 参数类型      | 说明         |
| --------- | ---- | -------- | ------- | ---- | --------- | ---------- |
| message   |      |          |         | 是    | String    | 值为:success |
| status    |      |          |         | 是    | Integer   | 值为:200     |
| result    |      |          |         | 是    | JSON      | 结果信息       |
|           | data |          |         | 是    | JSONArray | 数据列表       |
|           |      | type     |         | 是    | String    | 商品分类编码     |
|           |      | typeName |         | 是    | String    | 分类名称       |
|           |      | imageUrl |         | 是    | String    | 分类图片链接     |
|           |      | md5      |         | 是    | String    | 图片MD5      |
|           |      | fileSize |         | 是    | Long      | 图片大小       |
| timestamp |      |          |         | 是    | Long      | 当前时间ms     |

2. 返回结果

| JSON {     "message": "success",     "result": [         {             "type": "01",             "typeName": "Smart Agriculture"         },         {             "type": "01001",             "typeName": "Navigation Kit"         }     ],     "status": 200,     "timestamp": 1685348324014 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |

5.11 【平台】产品物模型查询

1. 接口地址

| HTML https://${hostAddress}/fj-pandas-iot/third/product/physicalModel |
| --------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名          | 是否必填 | 参数类型          | 说明                                                                        |
| ------------ | ---- | ------------- | ------------------------------------------------------------------------- |
| appId        | 是    | String        | appId                                                                     |
| appToken     | 否    | String        | appToken                                                                  |
| productKey   | 是    | String        | 产品pdk                                                                     |
| metadataType | 否    | Integer       | 1：属性，2：事件，3：服务 当传参时，则返回指定类型下的功能信息； 不传参时，返回完整的物模型信息；                       |
| tags         | 否    | Array[String] | 功能标识符，如getLog； 不传参时，返回产品的完整物模型信息； 当传参时，返回指定功能的物模型信息； 支持传入多个参数，则返回多个功能的信息。 |

4. 请求示例

| JSON {     "appId":"X50Vs66tKCMkl",     "productKey":"3YOAAMHZ",     "metadataType": 2,     "tags":["communicationLog"] } |
| ------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       | 参数        | 数据参数       | 子参数         | 子参数的子参数     | 是否必填 | 参数类型                        | 说明                                                            |
| --------- | --------- | ---------- | ----------- | ----------- | ---- | --------------------------- | ------------------------------------------------------------- |
| message   |           |            |             |             | 是    | String                      | 值为:success                                                    |
| status    |           |            |             |             | 是    | Integer                     | 值为:200                                                        |
| result    |           |            |             |             | 是    | JSON                        | 结果信息                                                          |
|           | pageIndex |            |             |             | 是    | Integer                     | 页码                                                            |
|           | pageSize  |            |             |             | 是    | Integer                     | 每页数量                                                          |
|           | total     |            |             |             | 是    | Integer                     | 总页码                                                           |
|           | data      |            |             |             | 是    | JSONArray                   | 数据列表                                                          |
|           |           | functions  |             |             | 是    | PandasFunctionMetadataArray | 服务物模型信息                                                       |
|           |           |            | inputs      |             | 否    | JSONArray                   | 参数输入                                                          |
|           |           |            |             | id          | 是    | String                      | 属性标识符                                                         |
|           |           |            |             | name        | 是    | String                      | 属性名称                                                          |
|           |           |            |             | description | 是    | String                      | 属性描述                                                          |
|           |           |            |             | expands     | 是    | JSON                        | 拓展信息                                                          |
|           |           |            |             | valueType   | 是    | DataType                    | 值类型，参见物模型文档数据类型章节                                             |
|           |           |            | output      |             | 否    | PandasPropertyMetadata      | 服务输出                                                          |
|           |           |            | id          |             | 是    | String                      | 服务标识符                                                         |
|           |           |            | name        |             | 是    | String                      | 服务名称                                                          |
|           |           |            | description |             | 是    | String                      | 服务描述                                                          |
|           |           |            | async       |             | 是    | boolean                     | 同步异步标识                                                        |
|           |           |            | expands     |             | 是    | JSON                        | 拓展信息                                                          |
|           |           | properties |             |             |      | JSONArray                   | 属性物模型信息                                                       |
|           |           |            | id          |             | 是    | String                      | 属性标识符                                                         |
|           |           |            | name        |             | 是    | String                      | 属性名称                                                          |
|           |           |            | description |             | 是    | String                      | 属性描述                                                          |
|           |           |            | expands     |             | 是    | JSON                        | 拓展信息                                                          |
|           |           |            | valueType   |             | 是    | DataType                    | 值类型，参见物模型文档数据类型章节                                             |
|           |           | events     |             |             |      | JASONArray                  | 事件物模型信息                                                       |
|           |           |            | id          |             | 是    | String                      | 事件标识符                                                         |
|           |           |            | name        |             | 是    | String                      | 事件名称                                                          |
|           |           |            | description |             | 是    | String                      | 事件描述                                                          |
|           |           |            | expands     |             | 是    | JSON                        | 告警等级,格式为: {"level": "ordinary"} ordinary:一般 warn:告警 urgent:紧急 |
|           |           |            | type        |             | 是    | DataType                    | 值类型，参见物模型文档数据类型章节                                             |
| timestamp |           |            |             |             | 是    | Long                        | 当前时间ms                                                        |

2. 返回结果

| JSON {     "message": "success",     "result": [         {             "type": "01",             "typeName": "Smart Agriculture"         },         {             "type": "01001",             "typeName": "Navigation Kit"         }     ],     "status": 200,     "timestamp": 1685348324014 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |

5.12 【平台】产品配网指引查询

1. 接口地址

| HTML https://${hostAddress}/fj-pandas-iot/third/product/disNetwork/_query |
| ------------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名        | 是否必填 | 参数类型    | 说明                                      |
| ---------- | ---- | ------- | --------------------------------------- |
| appId      | 是    | String  | appId                                   |
| appToken   | 否    | String  | appToken                                |
| productKey | 是    | String  | 产品pdk                                   |
| mode       | 是    | Integer | 配网类型( 0-WIFI配网； 1-蓝牙配网； 2-AP配网； 3-EZ配网) |
| lang       | 否    | String  | 语言，不填获取默认语言，语言编码列表                      |

4. 请求示例

| JSON {     "appId": "hexH4t8rjGpfB",     "productKey": "8S5c9cV7",     "mode":0,     "lang":"zh-rCN" } |
| ------------------------------------------------------------------------------------------------------ |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       | 参数    | 数据参数             | 子参数          | 是否必填 | 参数类型      | 说明         |
| --------- | ----- | ---------------- | ------------ | ---- | --------- | ---------- |
| message   |       |                  |              | 是    | String    | 值为:success |
| status    |       |                  |              | 是    | Integer   | 值为:200     |
| result    |       |                  |              | 是    | JSON      | 结果信息       |
|           | name  |                  |              | 是    | String    | 配网名称       |
|           | mode  |                  |              | 是    | Integer   | 配网编码       |
|           | lang  |                  |              | 是    | String    | 语言         |
|           | steps |                  |              | 是    | JSONArray | 数据列表       |
|           |       | step             |              | 是    | Integer   | 步骤         |
|           |       | guidanceCopy     |              | 否    | String    | 指导提示       |
|           |       | guidanceMedia    |              | 是    | String    | 指导多媒体文件    |
|           |       | guidancePrompt   |              | 是    | String    | 指导提示       |
|           |       | ossGuidanceMedia |              | 是    | JSON      | 指导多媒体文件信息  |
|           |       |                  | uid          | 是    | Integer   | 文件Id       |
|           |       |                  | originalName | 是    | String    | 原始名称       |
|           |       |                  | md5          | 否    | Integer   | 文件MD5      |
|           |       |                  | fileSize     | 是    | Integer   | 文件大小       |
| timestamp |       |                  |              | 是    | Long      | 当前时间ms     |

2. 返回结果

| JSON {     "message": "success",     "result": {         "name": "WIFI配网",         "mode": 0,         "lang": "zh-rCN",         "steps": [              {                 "step": 0,                 "guidanceCopy": "1",                 "guidanceMedia": "https://electro-commerce-test-1304943718.cos.ap-beijing.myqcloud.com/iotPaaS/%E5%BE%AE%E4%BF%A1%E6%88%AA%E5%9B%BE_20230614111306.png",                 "guidancePrompt": "",                 "ossGuidanceMedia": {                     "uid": "vc-upload-1692844525262-2",                     "originalName": "微信截图_20230614111306.png",                     "md5": "\"1cf32fbe8be2d3f9e4954565a3b228b7\"",                     "fileSize": 47556                 }             },             {                 "step": 1,                 "guidanceCopy": "1",                 "guidanceMedia": "https://electro-commerce-test-1304943718.cos.ap-beijing.myqcloud.com/iotPaaS/1111111111111111.png",                 "guidancePrompt": "",                 "ossGuidanceMedia": {                     "uid": "vc-upload-1692844525262-2",                     "originalName": "微信截图_20230614111306.png",                     "md5": "\"1cf32fbe8be2d3f9e4954565a3b228b7\"",                     "fileSize": 47556                 }             }          ]     },     "status": 200,     "timestamp": 1693377843399 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "产品[8S5c9cV7]下配网类型[wifi(0)]，所选语言[en]未配置配网信息",     "status": 404,     "code": "not_found",     "timestamp": 1693210085963 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------ |

5.13 【平台】网关子设备数据查询

1. 接口地址

| HTML http://{hostAddress}/fj-pandas-iot/third/device/gateway/_query |
| ------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名        | 是否必填 | 参数类型     | 说明            |
| ---------- | ---- | -------- | ------------- |
| appId      | 是    | String   | appId         |
| appToken   | 否    | String   | appToken      |
| productKey | 是    | String   | 产品pdk         |
| deviceSn   | 否    | String   | 设备Sn号（模糊匹配）   |
| pageIndex  | 是    | Integer  | 页码（从1开始）      |
| pageSize   | 是    | Interger | 每页数量（不大于2000） |

4. 请求示例

| JSON {     "appId": "X50Vs66tKCMkl",     "productKey": "3YOAAMHZ",     "deviceSn": "TESTROBOT",     "pageIndex": 1,     "pageSize": 2000 } |
| ------------------------------------------------------------------------------------------------------------------------------------------ |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       |                |     | 是否必填 | 参数类型          | 说明                                                                         |
| --------- | -------------- | --- | ---- | ------------- | -------------------------------------------------------------------------- |
| message   |                |     | 是    | String        | 值为:success                                                                 |
| status    |                |     | 是    | Integer       | 值为:200                                                                     |
| result    |                |     | 是    | JSON          | 结果信息                                                                       |
|           | id             |     | 是    | String        | 设备id                                                                       |
|           | productId      |     | 否    | String        | 父设备信息                                                                      |
|           | productName    |     | 是    | String        | 产品名称                                                                       |
|           | productKey     |     | 是    | String        | 产品key                                                                      |
|           | name           |     | 是    | String        | 设备名称                                                                       |
|           | deviceSn       |     | 是    | String        | 设备sn                                                                       |
|           | state          |     | 是    | String        | 离在线状态（online-在线；offline-离线）                                                |
|           | enabledState   |     | 是    | Integer       | 启用状态（0-禁用；1-已启用）                                                           |
|           | internetAccess |     | 是    | Integer       | 入网状态（0-未入网；1-已入网）                                                          |
|           | onlineDate     |     | 是    | Long          | 上线时间ms                                                                     |
|           | offlineDate    |     | 是    | Long          | 下线时间ms                                                                     |
|           | linkMode       |     | 是    | Array[String] | 联网方式(0 WIFI  1 蜂窝网络(2G/3G/4G/5G) 2 以太网 3 自定义 4 BLE 5 ZigBee 6 Modbus 9 其他) |
|           | deviceType     |     | 是    | String        | 设备类型(device:直连设备,childrenDevice:网关子设备,gateway:网关设备)                        |
|           | dataFormat     |     | 是    | String        | 数据格式 0 ICA标准数据格式/物模型 1 直连/透传 2 透传&物模型                                      |
| timestamp |                |     | 是    | Long          | 当前时间ms                                                                     |

2. 返回结果

| JSON {     "message": "success",     "result": {         "pageIndex": 1,         "pageSize": 2000,         "total": 1,         "data": [             {                 "id": "1658752094921056256",                 "productId": "3YOAAMHZ",                 "deviceSn": "SVBR01CL22C00002ZC",                 "name": "清扫deviceId验证",                 "onlineDate": 1687310190234,                 "offlineDate": 1687155538063,                 "state": "online",                 "enabledState": 1,                 "internetAccess": 1,                 "productName": "清扫机器人",                 "deviceType": "childrenDevice",                 "linkMode": [                     0                 ],                 "dataFormat": 0,                 "productKey": "3YOAAMHZ"             }         ]     },     "status": 200,     "timestamp": 1695007171033 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "相关设备不存在",     "status": 404,     "code": "not_found",     "timestamp": 1695007453680 } |
| ------------------------------------------------------------------------------------------------------------- |

5.14 【注册】网关子设备注册

1. 接口地址

| HTML http://{hostAddress}/fj-pandas-iot/third/device/child/register |
| ------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名                  | 是否必填 | 参数类型     | 说明                                           |
| -------------------- | ---- | -------- | -------------------------------------------- |
| gatewayProductKey    | 是    | String   | 网关产品pdk                                      |
| gatewayProductSecret | 否    | String   | 网关产品Secret                                   |
| gatewayDeviceSn      | 是    | String   | 网关设备SN                                       |
| productKey           | 否    | String   | 网关子设备产品pdk                                   |
| productSecret        | 是    | Integer  | 网关子设备产品Secret                                |
| deviceSn             | 是    | Interger | 设备Sn号 格式校验：支持大小写字母和数字，不超过64个字符； 产品下唯一性校验；    |
| name                 | 是    | Interger | 设备名称 格式校验：支持中文、英文字母、数字、和特殊字符_-@()（），不超过30个字符 |

4. 请求示例

| JSON https://iot-test.fjdynamics.cn/fj-pandas-iot/third/device/child/register  {     "gatewayProductKey":"NvT7HER9",     "gatewayProductSecret":"OBRokRIfmivvhK86",     "gatewayDeviceSn":"gw001",     "productSecret":"B3fnWpqF3L3aIkL2",     "productKey":"fRRrdyIx",     "deviceSn":"gwd003",     "name":"测试子设备"      } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       |                | 是否必填 | 参数类型    | 说明          |
| --------- | -------------- | ---- | ------- | ----------- |
| message   |                | 是    | String  | 值为:success  |
| status    |                | 是    | Integer | 值为:200      |
| result    |                | 是    | JSON    | 结果信息        |
|           | id             | 是    | String  | IoT平台内部设备ID |
|           | deviceSn       | 是    | String  | 设备sn号       |
|           | productId      | 是    | String  | IoT平台内部产品ID |
|           | productKey     | 是    | String  | 产品Key       |
|           | productName    | 是    | String  | 产品名称        |
|           | state          | 否    | JSON    | 离在线状态       |
|           | enabledState   | 否    | Integer | 设备启用状态      |
|           | internetAccess | 否    | Integer | 设备入网状态      |
|           | createTime     | 否    | Long    | 设备数据创建时间    |
|           | delFlag        | 否    | Integer | 删除标志        |
|           | deviceType     | 否    | String  | 设备类型        |
| code      |                | 是    | String  | 发送信息        |
| timestamp |                | 是    | Long    | 当前时间ms      |

2. 返回结果

| JSON {     "message": "success",     "result": {         "id": "1703703781075709952",         "createTime": 1695029609344,         "creatorId": "1560569324400381953",         "modifyTime": 1695029609351,         "delFlag": "0",         "uid": "1560569324400381953",         "platformId": "26",         "productId": "fRRrdyIx",         "productName": "HZL网关设备",         "name": "测试子设备",         "deviceSn": "gwd003",         "autoRegister": 1,         "state": {             "text": "Offline",             "value": "offline"         },         "enabledState": 1,         "internetAccess": 0,         "parentId": "1702618004438700032",         "features": [],         "deviceType": "childrenDevice",         "productKey": "fRRrdyIx"     },     "status": 200,     "timestamp": 1695029609363 } |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "产品[NvT7HE9]不存在或被禁用",     "status": 400,     "code": "product_not_found",     "timestamp": 1695030732243 } |
| -------------------------------------------------------------------------------------------------------------------------------- |

5.15 【注册】网关子设备批量注册

| 注意事项 权限校验会对接入码appId和产品productKey列表进行校验 |
| -------------------------------------- |

1. 接口地址

测试环境hostAddress：iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/third/device/child/batchRegister |
| -------------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名          |          | 是否必填 | 参数类型   | 说明                                           |
| ------------ | -------- | ---- | ------ | -------------------------------------------- |
| appId        |          | 是    | String | appId                                        |
| apptoken     |          | 否    | String | appToken                                     |
| productKey   |          | 是    | string | 产品pdk                                        |
| deviceSn     |          | 是    | String | 设备SN                                         |
| childDevices |          | 是    | list   | 子设备清单 最多同时添加1000台设备                          |
|              | deviceSn | 是    | String | 设备编号 格式校验：支持大小写字母和数字，不超过64个字符； 产品下唯一性校验；     |
|              | name     | 是    | String | 设备名称 格式校验：支持中文、英文字母、数字、和特殊字符_-@()（），不超过30个字符 |

4. 请求示例

| PowerShell https://iot-test.fjdynamics.cn/fj-pandas-iot/third/device/instance/batchRegister  {     "appId": "hexH4t8rjGpfB",     "productKey": "NvT7HER9",     "deviceSn": "gw0011",     "childProductKey": "fRRrdyIx",     "childDevices":[         {             "name": "agw0011",             "deviceSn": "agw0011"         },         {             "name": "agw0012",             "deviceSn": "agw0012"         }] } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明         |
| --------- | ---- | ------- | ---------- |
| message   | 是    | String  | 值为:success |
| status    | 是    | Integer | 值为:200     |
| result    | 是    | String  | 结果信息       |
| timestamp | 是    | Long    | 当前时间ms     |

2. 返回示例

| JSON {     "message": "success",     "result": "成功2条, 库中重复0条, 跳过0条",     "status": 200,     "timestamp": 1675315951155 } |
| ------------------------------------------------------------------------------------------------------------------------ |

5.16 【平台】设备状态变更（启用/禁用）

| 注意事项 权限校验会对接入码appId和产品productKey列表进行校验 |
| -------------------------------------- |

1. 接口地址

测试环境hostAddress：iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/third/device/instance/update |
| ---------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名          |     | 是否必填 | 参数类型    | 说明               |
| ------------ | --- | ---- | ------- | ---------------- |
| appId        |     | 是    | string  | appId            |
| apptoken     |     | 否    | string  | appToken         |
| productKey   |     | 是    | string  | 产品pdk            |
| deviceSn     |     | 是    | string  | 设备SN             |
| enabledState |     | 是    | Integer | 启用状态，0代表禁用，1代表启用 |

4. 请求示例

| PowerShell http://iot-test.fjdynamics.cn/fj-pandas-iot/third/device/instance/update  {     "appId" : "ICiEJzVApzzhb",     "productKey" : "axN2H4Vv",     "deviceSn" : "hzl001",     "enabledState": 1 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明         |
| --------- | ---- | ------- | ---------- |
| message   | 是    | String  | 值为:success |
| status    | 是    | Integer | 值为:200     |
| result    | 是    | String  | 结果信息       |
| timestamp | 是    | Long    | 当前时间ms     |

2. 返回示例

| JSON {     "message": "success",     "result": true,     "status": 200,     "timestamp": 1703502150515 } |
| -------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "设备已启用",     "status": 400,     "code": "illegal_argument",     "timestamp": 1703502419475 } |
| ------------------------------------------------------------------------------------------------------------------ |

5.17 【平台】设备透传转发关系查询

1. 接口地址

| HTML http://{hostAddress}/fj-pandas-iot/third/forward/relation/_query |
| --------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名           |            | 是否必填 | 参数类型     | 说明                                        |
| ------------- | ---------- | ---- | -------- | ----------------------------------------- |
| appId         |            | 是    | String   | appId                                     |
| appToken      |            | 否    | String   | appToken                                  |
| device1       |            | 否    | Object   | 设备1                                       |
|               | productKey | 是    | String   | 产品pdk                                     |
|               | deviceSn   | 是    | String   | 设备Sn号                                     |
| device2       |            | 否    | Object   | 设备2                                       |
|               | productKey | 是    | String   | 产品pdk                                     |
|               | deviceSn   | 是    | String   | 设备Sn号                                     |
| relationState |            | 否    | Integer  | 关系状态 1启用,0禁用                              |
| relationType  |            | 否    | Integer  | 关系类型：  0: 双向订阅  1: 单向订阅（device1订阅device2） |
| pageIndex     |            | 是    | Integer  | 页码（从1开始）                                  |
| pageSize      |            | 是    | Interger | 每页数量（不大于2000）                             |

4. 请求示例

| PowerShell http://iot-test.fjdynamics.cn/fj-pandas-iot/third/forward/relation/_query  {     "appId" : "ICiEJzVApzzhb",     "device1": {         "productKey" : "axN2H4Vv",         "deviceSn" : "hzl001"     },     "device2": {         "productKey" : "axN2H4Vv",         "deviceSn" : "hzl002"     },     "relationState": 1,     "relationType": 1,     "pageIndex":1,     "pageSize":10  } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       |           |                   | 是否必填 | 参数类型    | 说明                                        |
| --------- | --------- | ----------------- | ---- | ------- | ----------------------------------------- |
| message   |           |                   | 是    | String  | 值为:success                                |
| status    |           |                   | 是    | Integer | 值为:200                                    |
| result    |           |                   | 是    | JSON    | 结果信息                                      |
|           | pageIndex |                   | 是    | Integer | 页码                                        |
|           | pageSize  |                   | 是    | Integer | 每页数量                                      |
|           | total     |                   | 是    | Integer | 总页码                                       |
|           | data      |                   | 是    | JSON    | 数据列表                                      |
|           |           | id                | 是    | String  | ID                                        |
|           |           | device1ProductKey | 是    | String  | 设备1ProductKey                             |
|           |           | device1Sn         | 是    | String  | 设备1SN                                     |
|           |           | device2ProductKey | 是    | String  | 设备2ProductKey                             |
|           |           | device2Sn         | 是    | String  | 设备2SN                                     |
|           |           | relationState     | 是    | String  | 关系状态 1启用,0禁用                              |
|           |           | relationType      | 是    | Integer | 关系类型：  0: 双向订阅  1: 单向订阅（device1订阅device2） |
| timestamp |           |                   | 是    | Long    | 当前时间ms                                    |

2. 返回结果

| JSON {     "message": "success",     "result": {         "pageIndex": 1,         "pageSize": 10,         "total": 2,         "data": [             {                 "id": "1739567057471787008",                 "device1ProductKey": "pSgs1bz4",                 "device2ProductKey": "f0bucEY2",                 "device2Sn": "hzl004",                 "relationState": 1,                 "relationType": 1,                 "device1Sn": "hzl004"             },             {                 "id": "1739554783646404608",                 "device1ProductKey": "pSgs1bz4",                 "device2ProductKey": "f0bucEY2",                 "device2Sn": "hzl005",                 "relationState": 1,                 "relationType": 1,                 "device1Sn": "hzl004"             }         ]     },     "status": 200,     "timestamp": 1703581234222 } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "接入授权不存在或被禁用",     "status": 400,     "code": "app_not_found",     "timestamp": 1703581843467 } |
| --------------------------------------------------------------------------------------------------------------------- |

5.18 【平台】设备透传转发关系绑定

1. 接口地址

| HTML http://{hostAddress}/fj-pandas-iot/third/forward/relation/bind |
| ------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名           |            | 是否必填 | 参数类型      | 说明                                        |
| ------------- | ---------- | ---- | --------- | ----------------------------------------- |
| appId         |            | 是    | String    | appId                                     |
| appToken      |            | 否    | String    | appToken                                  |
| device1       |            | 是    | Object    | 设备1                                       |
|               | productKey | 是    | String    | 产品pdk                                     |
|               | deviceSn   | 是    | String    | 设备Sn号                                     |
| device2       |            | 是    | JSONArray | 设备2列表（最大5个）                               |
|               | productKey | 是    | String    | 产品pdk                                     |
|               | deviceSn   | 是    | String    | 设备Sn号                                     |
| relationState |            | 否    | Integer   | 关系状态 1启用,0禁用                              |
| relationType  |            | 否    | Integer   | 关系类型：  0: 双向订阅  1: 单向订阅（device1订阅device2） |

4. 请求示例

| PowerShell http://iot-test.fjdynamics.cn/fj-pandas-iot/third/forward/relation/bind  {     "appId" : "hexH4t8rjGpfB",     "device1": {         "productKey" : "pSgs1bz4",         "deviceSn" : "hzl004"     },     "device2": [         {         "productKey" : "f0bucEY2",         "deviceSn" : "hzl004"         },         {         "productKey" : "f0bucEY2",         "deviceSn" : "hzl005"         }     ],     "relationType": 1  } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明         |
| --------- | ---- | ------- | ---------- |
| message   | 是    | String  | 值为:success |
| status    | 是    | Integer | 值为:200     |
| result    | 是    | Integer | 结果信息(成功数量) |
| timestamp | 是    | Long    | 当前时间ms     |

2. 返回结果

| JSON {     "message": "success",     "result": 2,     "status": 200,     "timestamp": 1703581234222 } |
| ----------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "接入授权不存在或被禁用",     "status": 400,     "code": "app_not_found",     "timestamp": 1703581843467 } |
| --------------------------------------------------------------------------------------------------------------------- |

5.19 【平台】设备透传转发关系解绑

1. 接口地址

| HTML http://{hostAddress}/fj-pandas-iot/third/forward/relation/unbind |
| --------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

| 参数名        |            | 是否必填 | 参数类型      | 说明                                        |
| ---------- | ---------- | ---- | --------- | ----------------------------------------- |
| appId      |            | 是    | String    | appId                                     |
| appToken   |            | 否    | String    | appToken                                  |
| device1    |            | 是    | Object    | 设备1                                       |
|            | productKey | 是    | String    | 产品pdk                                     |
|            | deviceSn   | 是    | String    | 设备Sn号                                     |
| device2    |            | 否    | JSONArray | 设备2列表（最大5个）                               |
|            | productKey | 是    | String    | 产品pdk                                     |
|            | deviceSn   | 是    | String    | 设备Sn号                                     |
| unBindType |            | 是    | Integer   | 解绑类型 0: 根据device1批量解绑 1: 根据device1与关系匹配删除 |

4. 请求示例

| PowerShell http://iot-test.fjdynamics.cn/fj-pandas-iot/third/forward/relation/unbind  {     "appId" : "hexH4t8rjGpfB",     "device1": {         "productKey" : "pSgs1bz4",         "deviceSn" : "hzl004"     },     "device2": [         {         "productKey" : "f0bucEY2",         "deviceSn" : "hzl004"         }     ],     "unBindType" : 1 } |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明         |
| --------- | ---- | ------- | ---------- |
| message   | 是    | String  | 值为:success |
| status    | 是    | Integer | 值为:200     |
| result    | 是    | Integer | 结果信息(成功数量) |
| timestamp | 是    | Long    | 当前时间ms     |

2. 返回结果

| JSON {     "message": "success",     "result": 1,     "status": 200,     "timestamp": 1703580075015 } |
| ----------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "接入授权不存在或被禁用",     "status": 400,     "code": "app_not_found",     "timestamp": 1703581843467 } |
| --------------------------------------------------------------------------------------------------------------------- |

5.20【平台】设备基础信息查询

| 注意事项 权限校验会对接入码appId和产品productKey以及设备sn进行校验 |
| ------------------------------------------ |

1. 接口地址

测试环境hostAddress：https://iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/third/${productKey}/${moduleKey:default}/${deviceSn}?appId=${appId} |
| ------------------------------------------------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

无

4. 请求示例

| HTML https://iot-test.fjdynamics.cn/fj-pandas-iot/third/AGAweoLW/default/R1931YL00?appId=6pqvKV6yo82mJ |
| ------------------------------------------------------------------------------------------------------ |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       |                    |                    | 是否必填 | 参数类型      | 说明                          |
| --------- | ------------------ | ------------------ | ---- | --------- | --------------------------- |
| message   |                    |                    | 是    | String    | 值为:success                  |
| status    |                    |                    | 是    | Integer   | 值为:200                      |
| result    |                    |                    | 是    | JSON      | 结果信息                        |
|           | productName        |                    | 是    | String    | 产品名称                        |
|           | productKey         |                    | 是    | String    | 产品key                       |
|           | name               |                    | 是    | String    | 设备名称                        |
|           | deviceSn           |                    | 是    | String    | 设备sn                        |
|           | state              |                    | 是    | String    | 离在线状态（online-在线；offline-离线） |
|           | enabledState       |                    | 是    | Integer   | 启用状态（0-禁用；1-已启用）            |
|           | internetAccess     |                    | 是    | Integer   | 入网状态（0-未入网；1-已入网）           |
|           | firstAccessTime    |                    | 是    | Long      | 首次入网时间ms                    |
|           | onlineDate         |                    | 是    | Long      | 上线时间ms                      |
|           | offlineDate        |                    | 是    | Long      | 下线时间ms                      |
|           | version            |                    | 否    | String    | 固件主版本                       |
|           | firmwareUpdateTime |                    | 否    | Long      | 固件信息更新时间                    |
|           | subFirmwareDetail  |                    | 否    | JSONArray | 子固件更新详情列表【固件定义顺序,全量固件】      |
|           |                    | id                 | 是    | String    | 子固件ID                       |
|           |                    | subFirmwareName    | 是    | String    | 子固件名称                       |
|           |                    | subFirmwareTag     | 是    | String    | 子固件标识                       |
|           |                    | description        | 是    | String    | 子固件描述                       |
|           |                    | createTime         | 是    | String    | 子固件创建时间                     |
|           |                    | subFirmwareVersion | 否    | String    | 子固件当前版本                     |
|           |                    | updateTime         | 否    | Long      | 子固件当前版本更新时间                 |
|           | country            |                    | 否    | String    | 国家                          |
|           | province           |                    | 否    | String    | 省份                          |
|           | city               |                    | 否    | String    | 城市                          |
|           | isp                |                    | 否    | String    | 服务商                         |
| timestamp |                    |                    | 是    | Long      | 当前时间ms                      |

2. 返回示例

| JSON {     "message": "success",     "result": {         "productKey": "AGAweoLW",         "productName": "R-2215（路面终端套件）",         "name": "zx002",         "deviceSn": "R1931YL001",         "state": {             "text": "Online",             "value": "online"         },         "enabledState": 1,         "internetAccess": 1,         "firstAccessTime": 1670380476994,         "onlineDate": 1673263079145,         "offlineDate": 1673258963035,         "version": "10.5.4.1",         "firmwareUpdateTime": 1681383975287,         "ipAddress": "112.111.55.146",         "country": "中国",         "province": "福建省",         "city": "福州市",         "isp": "联通",         "subFirmwareDetail": [             {                 "id": "1642715991192186880",                 "subFirmwareName": "111111111111111111111111111111",                 "subFirmwareTag": "fdasssssdddddddddddd",                 "description": "",                 "createTime": 1680488987144             },             {                 "id": "1642715913740169216",                 "subFirmwareName": "app",                 "subFirmwareTag": "app",                 "description": "app",                 "createTime": 1680488968678             },             {                 "id": "1642715783812935680",                 "subFirmwareName": "app10",                 "subFirmwareTag": "app10",                 "description": "",                 "createTime": 1680488937701             },             {                 "id": "1642715692893286400",                 "subFirmwareName": "imu15",                 "subFirmwareTag": "imu15",                 "description": "imu15",                 "createTime": 1680488916024             },             {                 "id": "1642715646231654400",                 "subFirmwareName": "vcu30",                 "subFirmwareTag": "vcu30",                 "description": "vcu30",                 "createTime": 1680488904899             }         ],             "status": 200,     "timestamp": 1673263107142 } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       |     | 参数类型    | 说明     |
| --------- | --- | ------- | ------ |
| message   |     | String  | 错误信息   |
| status    |     | Integer | 状态码    |
| code      |     | String  | 错误码    |
| timestamp |     | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "产品[AGAweoLW]下设备[R1931YL00]不存在或被禁用",     "status": 404,     "code": "product_device_not_found",     "timestamp": 1673264965110 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------ |

5.21 【平台】设备实时属性查询

| 注意事项 权限校验会对接入码appId和产品productKey以及设备sn进行校验 非必要避免高频调用，调用间隔建议大于4s，如使用1s频率调用，查询属性数据为空需自行处理。 |
| ---------------------------------------------------------------------------------------- |

1. 接口地址

测试环境hostAddress：https://iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/third/${productKey}/${moduleKey:default}/${deviceSn}/latest/property?appId=${appId} |
| ----------------------------------------------------------------------------------------------------------------------------- |

2. 请求方式

POST

3. 请求参数

无

4. 请求示例

| HTML https://iot-test.fjdynamics.cn/fj-pandas-iot/third/AGAweoLW/default/R1931YL00/latest/property?appId=6pqvKV6yo82mJ |
| ---------------------------------------------------------------------------------------------------------------------- |

5. 返回结果

正常返回结果

1. 返回结构

| 参数名       |              | 是否必填 | 参数类型    | 说明                   |
| --------- | ------------ | ---- | ------- | -------------------- |
| message   |              | 是    | String  | 值为:success           |
| status    |              | 是    | Integer | 值为:200               |
| result    |              | 是    | JSON    | 数据列表                 |
|           | moduleKey    | 是    | String  | 模块标识                 |
|           | property     | 是    | String  | 参数标识                 |
|           | propertyName | 是    | String  | 参数名称                 |
|           | type         | 是    | String  | 参数类型                 |
|           | value        | 是    | Object  | 参数值                  |
|           | formatValue  | 是    | Object  | 格式化值（带单位）            |
|           | timestamp    | 是    | Long    | 设备上报时间ms             |
|           | createTime   | 是    | Long    | 创建时间ms               |
|           | empty        | 是    | Bool    | 是否空（true: 本次查询，结果为空） |
| timestamp |              | 是    | Long    | 当前时间ms               |

2. 返回示例

| JSON {     "message": "success",     "result": [         {             "moduleKey": "default",             "property": "taskStatus",             "propertyName": "任务状态",             "timestamp": 0,             "createTime": 0,             "empty": true         },         {             "moduleKey": "default",             "property": "speed",             "propertyName": "风速",             "timestamp": 0,             "createTime": 0,             "empty": true         }     ],     "status": 200,     "timestamp": 1719912742429 } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       |     | 参数类型    | 说明     |
| --------- | --- | ------- | ------ |
| message   |     | String  | 错误信息   |
| status    |     | Integer | 状态码    |
| code      |     | String  | 错误码    |
| timestamp |     | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "产品[AGAweoLW]下设备[R1931YL00]不存在或被禁用",     "status": 404,     "code": "product_device_not_found",     "timestamp": 1673264965110 } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------ |

5.22 【鉴权注册】设备自注册

| 注意事项 设备注册要求产品下设备sn号唯一，设备SN规则：支持大小写字母、数字 设备注册会对产品pdk与产品密钥进行验证 设备指纹更新会对设备与用户绑定关系验证 支持TLS双向认证端口(8443)和443端口 需要携带用户中心鉴权信息，header头需携带Authorization和X-Platform-Header信息 |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |

1. 接口地址

测试环境hostAddress：https://iot-test.fjdynamics.cn

| HTML https://${hostAddress}/fj-pandas-iot/device/instance/auth/register TLS双向 https://${hostAddress}:8443/fj-pandas-iot/device/instance/auth/register |
| ----------------------------------------------------------------------------------------------------------------------------------------------------- |

2. TLS证书

| 1.1.4章节获取 |
| --------- |

3. 请求方式

POST

4. 请求头

| 参数名               | 是否必填 | 参数类型   | 说明               |
| ----------------- | ---- | ------ | ---------------- |
| Authorization     | 是    | String | 鉴权TOKEN信息，来源用户中心 |
| X-Platform-Header | 是    | String | 鉴权平台信息，来源用户中心    |

5. 请求参数

| 参数名           | 是否必填 | 参数类型    | 说明                                                 |
| ------------- | ---- | ------- | -------------------------------------------------- |
| productKey    | 是    | String  | 产品pdk                                              |
| productSecret | 是    | String  | 产品Secret                                           |
| deviceSn      | 是    | String  | 设备Sn号 格式校验：支持大小写字母和数字，不超过30个字符； 产品下唯一性校验；          |
| name          | 否    | String  | 设备名称 格式校验：支持中文、英文字母、数字、和特殊字符_-@()（），不超过30个字符       |
| fingerprint   | 否    | String  | 设备指纹 硬件特征码，如 CPU ID + MAC + ROM 校验和等，限定[32~256]个字符 |
| fpUpdate      | 否    | Boolean | 是否更新设备指纹 默认false，当为true执行指纹更新逻辑                    |

6. 请求示例

| HTML https://iot-test.fjdynamics.cn/fj-pandas-iot/device/instance/auth/register --header 'Authorization: eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIxNTYwNTY5MzI0NDAwMzgxOTUzIiwicGxhdGZvcm1JZHMiOlsyNiwyOCwxNjEzMzg0OTI0MTQ0NDAyNDMzLDE3MjE0MTAyNDQ3MjkyMjExMjFdLCJ0eXBlIjoiaHVtYW4iLCJicmFuZCI6ImZqIiwiaWF0IjoxNzUzMjM2NTY0fQ.gBAlPMxmpr9AclANpnVEnKKyhK9gB4BeMG8eT8gV10U'  --header 'x-platform-header: 10' {     "productKey": "gAAPBC5Z",     "productSecret": "XF5OAc0dFeOrbueR",     "deviceSn": "testAutoRegister005",     "name": "测试设备注册5号设备",     "fingerprint": "8c859d0ad7f3e19c6e4a937b8f0d2c5a" } |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

7. 返回结果

正常返回结果

1. 返回结构

| 参数名       |              | 是否必填 | 参数类型    | 说明         |
| --------- | ------------ | ---- | ------- | ---------- |
| message   |              | 是    | String  | 值为:success |
| status    |              | 是    | Integer | 值为:200     |
| result    |              | 是    | JSON    | 结果信息       |
|           | deviceSn     | 是    | String  | 设备sn号      |
|           | productKey   | 是    | String  | 产品Key      |
|           | name         | 否    | String  | 设备名称       |
|           | autoRegister | 否    | Integer | 设备自注册      |
|           | fingerprint  | 否    | String  | 设备指纹       |
| code      |              | 是    | String  | 发送信息       |
| timestamp |              | 是    | Long    | 当前时间ms     |

2. 返回示例

| JSON {     "message": "success",     "result": {         "id": "1579006960667504640",         "productId": "gAAPBC5Z",         "productName": "清扫机器人",         "name": "测试设备注册5号设备",         "deviceSn": "testAutoRegister006",         "autoRegister": 1,         "state": {             "text": "离线",             "value": "offline"         },         "enabledState": 1,         "internetAccess": 0,         "features": [],         "createTime": 1665299570603,         "delFlag": "0",         "deviceType": "device",         "productKey": "gAAPBC5Z"     },     "status": 200,     "timestamp": 1665299570638 } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "产品[gAAPBC5Z]下设备编码[testAutoRegister005]已存在",     "status": 400,     "code": "duplicate_key",     "timestamp": 1665299484570 } |
| --------------------------------------------------------------------------------------------------------------------------------------------------- |

5.23 【加密注册】设备自注册

| 注意事项 设备会对产品deviceSn和fingerprint使用AES-256-GCM算法根据密钥productSecret加密数据      IOT平台使用AES-256-GCM算法根据匹配到的productKey获取密钥productSecret解密数据 设备注册要求产品下设备sn号唯一，设备SN规则：支持大小写字母、数字 TLS双向认证端口(8443)，增强通道安全，支持指纹公钥更新，指纹公钥的生成规则参考 2.2 RSA-2048签名算法 优先使用5.22的带鉴权方式注册接口！！！ |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

1. 接口地址

测试环境hostAddress：https://iot-test.fjdynamics.cn

TLS双向认证安全接口：

| HTTP curl --cert client.crt --key client.key --cacert ca.crt   https://${hostAddress}:8443/fj-pandas-iot/device/instance/crypto/register |
| ---------------------------------------------------------------------------------------------------------------------------------------- |

2. TLS证书

| 1.1.4章节获取 |
| --------- |

3. 请求方式

POST

4. 请求参数

| 参数名         | 是否必填 | 参数类型    | 说明                                            |
| ----------- | ---- | ------- | --------------------------------------------- |
| productKey  | 是    | String  | 产品pdk                                         |
| deviceSn    | 是    | String  | 设备Sn号（密文） 格式校验：支持大小写字母和数字，不超过30个字符； 产品下唯一性校验； |
| name        | 否    | String  | 设备名称 格式校验：支持中文、英文字母、数字、和特殊字符_-@()（），不超过30个字符  |
| fingerprint | 否    | String  | 指纹公钥（密文） 设备私钥派生出的公钥，长度[32-512]个字符             |
| fpUpdate    | 否    | Boolean | 是否更新指纹公钥 默认false，当为true执行指纹公钥更新逻辑             |

5. 请求示例

| PowerShell https://iot-test.fjdynamics.cn:8884/fj-pandas-iot/device/instance/crypto/register {     "productKey": "axN2H4Vv",     "deviceSn": "Nd64oaMiPWcmhUW98HVNvnCr3SZPkgjI3xSEzh7C_afVhk7d22rlOGlIQxeZUcrVq0UEvbp3gbBuPRgAeYb1Tw",     "name": "测试设备注册5号设备",     "fingerprint": "Xm0TmVgRtVXmGf2waDvxMTNK5lOlg6duEwK0bhQ__x_yj8oDNFPFJW7_pR1kE1HlqLMXBg_TTbNBGAeTKZdjT5hIdSh-vxXdFg7Fnute_8s" }  curl --cert client.crt --key client.key --cacert ca.crt  \ --location --request POST 'https://iot-test.fjdynamics.cn:8443/fj-pandas-iot/device/instance/crypto/register' \ --header 'Content-Type: application/json' \ --data '{     "productKey":"axN2H4Vv",     "name": "测试设备注册5号设备",     "deviceSn": "tWWLe5lYT2sW97ZKJYkX0JteSbcNjuJvPIKBo1NBCPwFttyTfssh_GxwhDvoEVCJ1t6wy7uT8Lm6TQNDgw",     "fingerprint": "XMTZALPpL9t3yqP8usthFUDggjFLoamB5z-uqWmrTcTO5Bv8Hvi3zLv5bOXVaTw0UWzj0c_Kmwvh1Oxj65VXwGZuUEmz-vvObvmStWi5sKd5lhMl9aNTt_MA9rbw0-OBhNQqbkRN2YOQ3C79oixjHmrWaJuScfLj0DNmtY9kYLG9pbApPi6w9uUSS6ivrn7afWRCc_16CP9PAs9d3ri0hWClPkQyzIX_KR_B2j97xNMcL04yKxzgNEX9C2vk9X8evQ2Qy2e6lm0De-ig7KXEmF9ucqktj_EW9VpduHowz77ej1v7g9Bm-Bd-THrwrhCgTEzIpC0Hx2p1n1qa1fncHHZLccKgoVDTHy1OQ-PcaEJLQ9LFfWjTpMa4dKSeH1juxSfTaAcCY5sPkVKp0r4GqC5moFdcn8lH-rsNJhJzh_7fZ4eLNhcJlvBTRgMzL_4sK63HRLGH2E8BHdOcwF-H_peyf9ux2AmnRk2JgG8I-YRu1JyubgDiNntOe__ZS4r9IDDYJVmmuLiZpQJop052DF6JG7HpA53FPiT9e4sq31wp0-sHhf6vBaqRHc8ZwB_juLJBFl0KCNc_xeW_f6skcA" }' |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

6. 返回结果

正常返回结果

1. 返回结构

| 参数名       |              | 是否必填 | 参数类型    | 说明         |
| --------- | ------------ | ---- | ------- | ---------- |
| message   |              | 是    | String  | 值为:success |
| status    |              | 是    | Integer | 值为:200     |
| result    |              | 是    | JSON    | 结果信息       |
|           | deviceSn     | 是    | String  | 设备sn号      |
|           | productKey   | 是    | String  | 产品Key      |
|           | name         | 否    | String  | 设备名称       |
|           | autoRegister | 否    | Integer | 设备自注册      |
|           | fingerprint  | 否    | String  | 设备指纹公钥     |
| code      |              | 是    | String  | 发送信息       |
| timestamp |              | 是    | Long    | 当前时间ms     |

| Python {     "message": "success",     "result": {         "name": "测试设备注册5号设备",         "deviceSn": "hx002",         "fingerprint": "8c859d0ad7f3e19c6e4a937b8f0d2c5a",         "autoRegister": 1,         "productKey": "axN2H4Vv"     },     "status": 200,     "timestamp": 1665299570638 } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

异常返回结果

1. 返回结构

| 参数名       | 是否必填 | 参数类型    | 说明     |
| --------- | ---- | ------- | ------ |
| message   | 是    | String  | 错误信息   |
| status    | 是    | Integer | 状态码    |
| code      | 是    | String  | 错误码    |
| timestamp | 是    | Long    | 当前时间ms |

2. 返回示例

| JSON {     "message": "产品[gAAPBC5Z]下设备编码[testAutoRegister005]已存在",     "status": 400,     "code": "duplicate_key",     "timestamp": 1665299484570 } |
| --------------------------------------------------------------------------------------------------------------------------------------------------- |

6. [服务端][高频]平台设备数据分享通道(Kafka)

此功能开放是为了让服务端开发人员可以实时订阅到设备的上行数据，进行实时数据处理的开发。如需公网订阅，请联系运维人员配置。

6.1 Kafka配置信息

| 地区  | 环境  | kafka集群bootstrap-servers                                 |
| --- | --- | -------------------------------------------------------- |
|     | 测试  | 10.200.4.90:9092,10.200.5.85:9092,10.200.4.91:9092       |
| 中国  | 生产  | fj-ckafka-bj-prod-iot-midplatform-01.fjdynamics.com:9092 |
| 中国  | 香港  | 10.200.26.49:9092                                        |
| 日本  | 生产  | 172.20.16.7:9092,172.20.16.8:9092,172.20.16.9:9092       |
| 美国  | 生产  | 172.20.18.181:9092,172.20.18.184:9092,172.20.18.182:9092 |
| 欧洲  | 生产  | 172.20.5.36:9092,172.20.5.37:9092,172.20.5.38:9092       |

样例：测试环境

| YAML kafka:   bootstrap-servers: 10.200.4.90:9092,10.200.5.85:9092,10.200.4.91:9092   producer:     key-serializer: org.apache.kafka.common.serialization.StringSerializer     value-serializer: org.apache.kafka.common.serialization.StringSerializer |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

6.2 数据分享通道

6.2.1  设备上行通道

6.2.1.1 属性数据上报

topic规范:

fjiot-sys-primitive-${productKey}-${moduleKey:default}-properties

topic样例:

fjiot-sys-primitive-5G5xBKZV-default-properties

数据格式：

| 参数名         | 参数类型     | 说明       |
| ----------- | -------- | -------- |
| receiveTime | timstamp | 数据上传时间戳  |
| messageId   | String   | 指令下发消息ID |
| data        | JSON     | 属性信息     |
| deviceSn    | String   | 设备编码     |
| productKey  | String   | 产品Key    |
| moduleKey   | String   | 模块Key    |
| storeTime   | timstamp | 数据转发时间   |

数据样例:

| JSON {     "deviceSn": "FJLQ10120B09145CB",     "moduleKey": "default",     "productKey": "TkMZmdVW",     "receiveTime": 1678264920048,     "storeTime": 1678264921867,     "messageId": "1633387585197895680",     "data": {             "controlStatus": "0",             "deviceStatus": "13",             "direct": 0.0     } } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

6.2.1.2 事件数据上报

topic规范:

fjiot-sys-primitive-${productKey}-${moduleKey:default}-event

topic样例:

fjiot-sys-primitive-5G5xBKZV-default-event

数据格式：

| 参数名         | 参数类型     | 说明       |
| ----------- | -------- | -------- |
| receiveTime | timstamp | 数据上传时间戳  |
| messageId   | String   | 指令下发消息ID |
| level       | String   | 事件等级     |
| eventKey    | String   | 事件key    |
| data        | JSON     | 事件信息     |
| deviceSn    | String   | 设备编码     |
| productKey  | String   | 产品Key    |
| moduleKey   | String   | 模块Key    |
| storeTime   | timstamp | 数据转发时间   |

数据样例:

| JSON {         "deviceSn": "FJLQ10120B09145CB",         "moduleKey": "default",         "productKey": "TkMZmdVW",         "receiveTime": 1678265283820,         "storeTime": 1678265285643,         "messageId": "1633389111010193408",         "level": "ordinary",         "eventKey": "workLog",         "data": {                 "direct": 0.0,                 "nlat": 0.0,                 "nlng": 0.0,                 "offSet": 0.0,                 "rtkStatus": "0",                 "searchStarCount": 0,                 "speed": 0.0         } } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

6.2.1.3 批量事件数据上报

topic规范:

fjiot-sys-primitive-${productKey}-${moduleKey:default}-event-batch

topic样例:

fjiot-sys-primitive-3YOAAMHZ-default-event-batch

数据格式：

| 参数名               |           | 参数类型     | 说明          |
| ----------------- | --------- | -------- | ----------- |
| receiveTime       |           | timstamp | 数据上传时间戳     |
| messageId         |           | String   | IoT内部数据流转ID |
| events(JSONArray) | level     | String   | 事件等级        |
| events(JSONArray) | eventKey  | String   | 事件key       |
| events(JSONArray) | data      | JSON     | 事件信息        |
| events(JSONArray) | timestamp | timstamp | 事件时间戳       |
| bizNo             |           | String   | 业务批次号       |
| deviceSn          |           | String   | 设备编码        |
| productKey        |           | String   | 产品Key       |
| moduleKey         |           | String   | 模块Key       |
| storeTime         |           | timstamp | 数据转发时间      |

数据样例:

| JSON {   "deviceSn": "TESTROBOT",   "moduleKey": "default",   "productKey": "3YOAAMHZ",   "receiveTime": 1678071892858,   "storeTime": 1678071900998,   "messageId": "1632577995822120960",   "events": [     {       "data": {         "arg1": "3",         "arg2": "Fri Jul 29 10:55:40 CST 2022",         "arg3": "12",         "arg4": {           "status": "0",           "taskType": "1",           "workMode": "1",           "taskId": "fj-loucenghao1",           "performedTaskId": "qingcaolouceng",           "mapGroupId": "aaa1",           "mapId": "fj-map1",           "yw": "0.6",           "x": "0.002",           "y": "0.006"         }       },       "level": "warn",       "eventKey": "tipsInfo",       "timestamp": 1660100667860     },     {       "data": {         "remainCharge": 0,         "voltage": 155.52,         "current": 1.45,         "temperature": 0.0,         "batteryLife": 95,         "usedRom": 251991576,         "usedRam": 140729591198880,         "totalRom": 521939384,         "totalRam": 9423352,         "rateCpu0": 4,         "rateCpu1": 7,         "rateCpu2": 2,         "rateCpu3": 4,         "rateCpu4": 5,         "rateCpu5": 12,         "rateCpu6": 2,         "rateCpu7": 2,         "rateCpu8": "4",         "rateCpu9": "5",         "rateCpu10": "3",         "rateCpu11": "3",         "rateCpu12": "2",         "rateCpu13": "1",         "rateCpu14": "2",         "rateCpu15": "2"       },       "level": "ordinary",       "eventKey": "systemLog",       "timestamp": 1660100627857     }   ],   "bizNo": "bizNo_batch_01" } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

6.2.1.4 上线事件上报

topic规范:

fjiot-sys-primitive-${productKey}-${moduleKey:default}-online

topic样例:

fjiot-sys-primitive-5G5xBKZV-default-online

数据格式：

| 参数名         | 参数类型     | 说明       |
| ----------- | -------- | -------- |
| receiveTime | timstamp | 数据上传时间戳  |
| messageId   | String   | 指令下发消息ID |
| eventKey    | String   | 事件key    |
| deviceSn    | String   | 设备编码     |
| productKey  | String   | 产品Key    |
| expand      | JSON     | 上线IP信息   |
| storeTime   | timstamp | 数据转发时间   |

数据样例:

| JSON {     "receiveTime": 1660552034413,     "eventKey": "online",     "storeTime": 1660552034679,     "productKey": "5G5xBKZV",     "messageId": "1633387585197895610",     "deviceSn": "SVEALQ15222200300ZC",     "expand": {         "country": "中国",         "address": "中国江苏省南京市",         "province": "江苏省",         "city": "南京市",         "ip": "121.225.85.250",         "isp": "电信",         "addressAndIsp": "中国 江苏省 南京市 电信"     } } |
| ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

6.2.1.5 下线事件上报

topic规范:

fjiot-sys-primitive-${productKey}-default-offline

topic样例:

fjiot-sys-primitive-5G5xBKZV-default-offline

数据格式：

| 参数名         | 参数类型     | 说明                            |
| ----------- | -------- | ----------------------------- |
| receiveTime | timstamp | 数据上传时间戳                       |
| messageId   | String   | 指令下发消息ID                      |
| eventKey    | String   | 事件key                         |
| deviceSn    | String   | 设备编码                          |
| productKey  | String   | 产品Key                         |
| expand      | JSON     | 离线原因：kicked-强制下线；normal-正常下线； |
| storeTime   | timstamp | 数据转发时间                        |

数据样例:

| JSON {     "receiveTime": 1660553083000,     "eventKey": "offline",     "storeTime": 1660553119961,     "productKey": "5G5xBKZV",     "messageId": "1633387585197895611",     "deviceSn": "SVEALQ15222200300ZC"，     "expand": {         "reason": "normal"     } } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

6.2.1.5 固件版本上报

topic规范:

fjiot-sys-primitive-${productKey}-${moduleKey:default}-firmware-version

topic样例:

fjiot-sys-primitive-5G5xBKZV-default-firmware-version

数据格式：

| 参数名         | 参数类型     | 说明       |
| ----------- | -------- | -------- |
| receiveTime | timstamp | 数据上传时间戳  |
| messageId   | String   | 指令下发消息ID |
| version     | String   | 版本号      |
| properties  | JSON     | 版本信息     |
| deviceSn    | String   | 设备编码     |
| productKey  | String   | 产品Key    |
| moduleKey   | String   | 模块Key    |
| storeTime   | timstamp | 数据转发时间   |

数据样例:

| JSON {     "receiveTime": 1660726287331,     "storeTime": 1660726287517,     "productKey": "5G5xBKZV",     "deviceSn": "SVEALQ15222200300ZC",     "version": "0.0.1.1",     "messageId": "1633387585197894610",     "properties": {             "app": "0.0.1.1"     },     "moduleKey": "default" } |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

6.2.1.6 升级结果转发

topic规范:

fjiot-sys-primitive-${productKey}-${moduleKey:default}-ota

topic样例:

fjiot-sys-primitive-5G5xBKZV-default-ota

数据格式：

| 参数名         | 参数类型     | 说明       |
| ----------- | -------- | -------- |
| receiveTime | timstamp | 数据上传时间戳  |
| messageId   | String   | 指令下发消息ID |
| taskId      | String   | 升级任务id   |
| result      | Integer  | ota升级结果  |
| deviceSn    | String   | 设备编码     |
| productKey  | String   | 产品Key    |
| moduleKey   | String   | 模块Key    |
| storeTime   | timstamp | 数据转发时间   |

数据样例:

| JSON {     "deviceSn": "FJLQ10120B09145CB",     "moduleKey": "default",     "productKey": "5G5xBKZV",     "receiveTime": 1678264920048,     "storeTime": 1678264921867,     "messageId": "1633387585197895680",     "result": 1,     "taskId": "task001" } |
| ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

6.2.1.7 透传报文转发

topic规范:

fjiot-sys-primitive-${productKey}-${moduleKey:default}-raw

topic样例:

fjiot-sys-primitive-5G5xBKZV-default-raw

数据格式：

| 参数名         | 参数类型     | 说明            |
| ----------- | -------- | ------------- |
| receiveTime | timstamp | 数据解码时间戳       |
| messageId   | String   | 指令下发消息ID      |
| data        | String   | 原始报文Base64编码值 |
| deviceSn    | String   | 设备编码          |
| productKey  | String   | 产品Key         |
| moduleKey   | String   | 模块Key         |
| storeTime   | timstamp | 数据转发时间        |

数据样例:

| JSON {         "deviceSn": "TESTROBOT",         "moduleKey": "default",         "productKey": "3YOAAMHZ",         "receiveTime": 1689318938048,         "storeTime": 1689318938284,         "messageId": "1679751489721020416",         "data": "MHg5OTg4NjU0NDQyMjI=" } |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |

6.2.2 下发应答通道

6.2.2.1 属性设置应答

topic格式:

fjiot-sys-primitive-${productKey}-${moduleKey:default}-write-reply

topic样例:

fjiot-sys-primitive-5G5xBKZV-default-write-reply

数据格式

| 参数名         | 参数类型     | 说明          |
| ----------- | -------- | ----------- |
| receiveTime | timstamp | 数据上传时间戳     |
| messageId   | String   | 消息ID        |
| properties  | JSON     | 应答的属性信息     |
| success     | Boolean  | true或者false |
| deviceSn    | String   | 设备编码        |
| productKey  | String   | 产品Key       |
| moduleKey   | String   | 模块Key       |
| storeTime   | timstamp | 数据转发时间      |

数据样例

| JSON {     "receiveTime": 1661428800000,     "success": true,     "messageId": "1565223530003709952",     "storeTime": 1662013349811,     "productKey": "5G5xBKZV",     "deviceSn": "SVEALQ15222200300ZC",     "properties": {     // 物模型定义信息     },     "moduleKey": "default" } |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

6.2.2.2 服务调用应答

topic格式:

fjiot-sys-primitive-${productKey}-${moduleKey:default}-function-invoke

topic样例:

fjiot-sys-primitive-5G5xBKZV-default-function-invoke

数据格式：

| 参数名         | 参数类型     | 说明                           |
| ----------- | -------- | ---------------------------- |
| receiveTime | timstamp | 数据上传时间戳                      |
| messageId   | String   | 消息ID                         |
| async       | Boolean  | 是否是异步消息:true为异步消息，false为同步消息 |
| functionId  | String   | 物模型配置服务ID                    |
| output      | JSON     | 应答的属性信息                      |
| success     | Boolean  | true或者false                  |
| deviceSn    | String   | 设备编码                         |
| productKey  | String   | 产品Key                        |
| moduleKey   | String   | 模块Key                        |
| storeTime   | timstamp | 数据转发时间                       |

数据样例

| JSON {     "output": {         "reply":"枚举值"     },     "async": true,     "functionId": "service1",     "receiveTime": 1661428800000,     "success": false,     "messageId": "1565249433064767488",     "storeTime": 1662019526985,     "productKey": "5G5xBKZV",     "deviceSn": "SVEALQ15222200300ZC",     "moduleKey": "default" } |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |

7. [服务端]设备历史数据查询(大数据)

7.1 数据服务配置说明

| IOT平台项目代号，平台所有设备的事件数据持久化大数据中心 |
| ----------------------------- |

数据查询服务API文档参照：bcdi

IoT项目编号projectCode入参：R2006

IoT接口编号methodCode入参：{I036,I040。。。}

7.2 【原始数据】相关数据接口

I040：原始数据列表数据接口

备注：原始数据包括{事件、属性、服务调用、固件版本、上下线}

7.3 【结构化数据】相关数据接口

事件接口（包含上下线事件）

I036：事件列表数据接口

属性接口

I041：属性数据列表数据接口

服务调用接口

I042：服务调用数据列表数据接口

固件版本接口

I043：固件版本数据列表数据接口

属性设置接口

I044：属性设置数据列表数据接口

常见问题

IoT三方对接QA