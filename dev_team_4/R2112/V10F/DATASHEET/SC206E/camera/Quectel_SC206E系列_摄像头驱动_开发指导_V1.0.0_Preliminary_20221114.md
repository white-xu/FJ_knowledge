SC206E 系列
摄像头驱动开发指导

  智能模块系列

  版本：1.0.0

  日期：2022-11-14

  状态：临时文件

                                                                      SC206E 系列摄像头驱动开发指导

上海移远通信技术股份有限公司（以下简称“移远通信”）始终以为客户提供最及时、最全面的服务为宗旨。
如需任何帮助，请随时联系我司上海总部，联系方式如下：

上海移远通信技术股份有限公司
上海市闵行区田林路 1016 号科技绿洲 3 期（B 区）5 号楼      邮编：200233
电话：+86 21 5108 6236          邮箱：info@quectel.com

或联系我司当地办事处，详情请登录：http://www.quectel.com/cn/support/sales.htm。

如需技术支持或反馈我司技术文档中的问题，请随时登陆网址：
http://www.quectel.com/cn/support/technical.htm  或发送邮件至：support@quectel.com。

前言

移远通信提供该文档内容以支持客户的产品设计。客户须按照文档中提供的规范、参数来设计产品。同时，
您理解并同意，移远通信提供的参考设计仅作为示例。您同意在设计您目标产品时使用您独立的分析、评
估和判断。在使用本文档所指导的任何硬软件或服务之前，请仔细阅读本声明。您在此承认并同意，尽管
移远通信采取了商业范围内的合理努力来提供尽可能好的体验，但本文档和其所涉及服务是在“可用”基
础上提供给您的。移远通信可在未事先通知的情况下，自行决定随时增加、修改或重述本文档。

使用和披露限制

许可协议
除非移远通信特别授权，否则我司所提供硬软件、材料和文档的接收方须对接收的内容保密，不得将其用
于除本项目的实施与开展以外的任何其他目的。

版权声明
移远通信产品和本协议项下的第三方产品可能包含受移远通信或第三方材料、硬软件和文档版权保护的相
关资料。除非事先得到书面同意，否则您不得获取、使用、向第三方披露我司所提供的文档和信息，或对
此类受版权保护的资料进行复制、转载、抄袭、出版、展示、翻译、分发、合并、修改，或创造其衍生作
品。移远通信或第三方对受版权保护的资料拥有专有权，不授予或转让任何专利、版权、商标或服务商标
权的许可。为避免歧义，除了正常的非独家、免版税的产品使用许可，任何形式的购买都不可被视为授予
许可。对于任何违反保密义务、未经授权使用或以其他非法形式恶意使用所述文档和信息的违法侵权行为，
移远通信有权追究法律责任。

商标
除另行规定，本文档中的任何内容均不授予在广告、宣传或其他方面使用移远通信或第三方的任何商标、
商号及名称，或其缩略语，或其仿冒品的权利。

第三方权利
您理解本文档可能涉及一个或多个属于第三方的硬软件和文档（“第三方材料”）。您对此类第三方材料的使
用应受本文档的所有限制和义务约束。

上海移远通信技术股份有限公司                                                                                                                    1  / 40

                                                                      SC206E 系列摄像头驱动开发指导

移远通信针对第三方材料不做任何明示或暗示的保证或陈述，包括但不限于任何暗示或法定的适销性或特
定用途的适用性、平静受益权、系统集成、信息准确性以及与许可技术或被许可人使用许可技术相关的不
侵犯任何第三方知识产权的保证。本协议中的任何内容都不构成移远通信对任何移远通信产品或任何其他
硬软件、设备、工具、信息或产品的开发、增强、修改、分销、营销、销售、提供销售或以其他方式维持
生产的陈述或保证。此外，移远通信免除因交易过程、使用或贸易而产生的任何和所有保证。

隐私声明

为实现移远通信产品功能，特定设备数据将会上传至移远通信或第三方服务器（包括运营商、芯片供应商
或您指定的服务器）。移远通信严格遵守相关法律法规，仅为实现产品功能之目的或在适用法律允许的情况
下保留、使用、披露或以其他方式处理相关数据。当您与第三方进行数据交互前，请自行了解其隐私保护
和数据安全政策。

免责声明

1)  移远通信不承担任何因未能遵守有关操作或设计规范而造成损害的责任。
2)  移远通信不承担因本文档中的任何因不准确、遗漏、或使用本文档中的信息而产生的任何责任。
3)  移远通信尽力确保开发中功能的完整性、准确性、及时性，但不排除上述功能错误或遗漏的可能。除
非另有协议规定，否则移远通信对开发中功能的使用不做任何暗示或法定的保证。在适用法律允许的
最大范围内，移远通信不对任何因使用开发中功能而遭受的损害承担责任，无论此类损害是否可以预
见。

4)  移远通信对第三方网站及第三方资源的信息、内容、广告、商业报价、产品、服务和材料的可访问性、

安全性、准确性、可用性、合法性和完整性不承担任何法律责任。

版权所有  ©上海移远通信技术股份有限公司  2022，保留一切权利。

Copyright © Quectel Wireless Solutions Co., Ltd. 2022.

上海移远通信技术股份有限公司                                                                                                                    2  / 40

                                                                      SC206E 系列摄像头驱动开发指导

文档历史

修订记录

版本

日期

作者

变更描述

-

2022-11-14

Kaylee CAI

文档创建

1.0.0

2022-11-14

Kaylee CAI

临时版本

上海移远通信技术股份有限公司                                                                                                                    3  / 40

                                                                      SC206E 系列摄像头驱动开发指导

目录

文档历史 ....................................................................................................................................................... 3
目录 .............................................................................................................................................................. 4
表格索引 ....................................................................................................................................................... 5
图片索引 ....................................................................................................................................................... 6

1  引言 ....................................................................................................................................................... 7

2  摄像头模块摆放位置.............................................................................................................................. 8

3  摄像头模块厂商提供的信息 ................................................................................................................. 10

4  硬件电路原理图 ................................................................................................................................... 11

5  添加传感器驱动 ................................................................................................................................... 13
5.1.  代码路径 ................................................................................................................................... 13
5.2.  传感器驱动添加步骤 ................................................................................................................. 14
5.2.1.  配置硬件电路连接 ......................................................................................................... 14
5.2.1.1.  摄像头属性配置 .................................................................................................. 15
regulator 电源控制 .............................................................................................. 16
5.2.1.2.
5.2.1.3.  GPIO 配置 .......................................................................................................... 16
5.2.1.4.  CCI 总线配置 ...................................................................................................... 18
5.2.1.5.  时钟源配置 ......................................................................................................... 18
5.2.2.  驱动参数配置 ................................................................................................................. 19
5.2.2.1.  添加传感器驱动 .................................................................................................. 19
5.2.2.2.  配置传感器驱动 .................................................................................................. 19
5.2.3.  效果参数配置 ................................................................................................................. 30
5.2.4.  配置摄像头模块信息 ...................................................................................................... 30
5.2.5.  配置 bin 编译文件 .......................................................................................................... 31
5.2.6.  配置镜像打包文件 ......................................................................................................... 32

6  添加对焦马达驱动 ............................................................................................................................... 33
6.1.  配置设备树 ............................................................................................................................... 33
6.2.  添加 AF 驱动参数文件 .............................................................................................................. 35
6.3.  更新摄像头模块配置文件 ......................................................................................................... 35
6.4.  bin 文件编译配置 ...................................................................................................................... 35

7  编译 ..................................................................................................................................................... 36
7.1.  整编 .......................................................................................................................................... 36
7.2.  单独编译 ................................................................................................................................... 36
7.2.1.  单独编译 ........................................................................................................................ 36

8  异常排查 .............................................................................................................................................. 38
8.1.  摄像头传感器运行失败 ............................................................................................................. 38
8.2.  MIPI 异常 .................................................................................................................................. 38

9  附录  术语缩写 ..................................................................................................................................... 39

上海移远通信技术股份有限公司                                                                                                                    4  / 40

                                                                      SC206E 系列摄像头驱动开发指导

表格索引

表 1：<laneAssign>的位域 ........................................................................................................................ 31
表 2：术语缩写 ........................................................................................................................................... 39

上海移远通信技术股份有限公司                                                                                                                    5  / 40

                                                                      SC206E 系列摄像头驱动开发指导

图片索引

图 1：摄像头模块纵向安装 ........................................................................................................................... 8
图 2：摄像头模块横向安装 ........................................................................................................................... 8
图 3：摄像头硬件电路连接原理图 ...............................................................................................................11

上海移远通信技术股份有限公司                                                                                                                    6  / 40

                                                                      SC206E 系列摄像头驱动开发指导

1  引言

本文档以移远通信配套 EVB 开发板上的主摄像头 S5K3P9 为例介绍如何在移远通信 SC206E 系列模块

Linux 系统上点亮摄像头模块相关器件。

摄像头模块驱动调试主要包括以下部分：

⚫  传感器驱动
⚫  对焦马达（AF）驱动
⚫  闪光灯（Flash）驱动

上海移远通信技术股份有限公司                                                                                                                    7  / 40

                                                                      SC206E 系列摄像头驱动开发指导

2  摄像头模块摆放位置

在设计摄像头模块的摆放位置时，需要注意摄像头模块摆放与屏幕显示方向的位置关系。

为确保在屏幕上可以正常显示摄像头的预览图像（无图像拉伸），摄像头模块中感光芯片的长边需始

终对着显示屏的长边（对应图中小人图像的脚始终对着显示屏的长边），如下图所示：

⚫  如果显示屏是竖屏显示，摄像头模块的安装方向与显示屏相对位置如下：

图 1：摄像头模块纵向安装

⚫  如果显示屏是横屏显示，摄像头模块的安装方向与显示屏相对位置如下：

图 2：摄像头模块横向安装

上海移远通信技术股份有限公司                                                                                                                    8  / 40

                                                                      SC206E 系列摄像头驱动开发指导

备注

1.  上述摄像头模块的设计原理图仅作为示例参考，具体原理图请从相应的摄像头模块供应商处获取。
2.  摄像头角度可以通过修改摄像头模块配置文件 src\vendor\qcom\proprietary\camera-devicetree\qrb2

210-rb1-camera-sensor-idp.dtsi 中的 sensor-position-roll 进行调整。以 S5K3P9 为例：

sensor-position-roll = <270>;//取值 0，90，180，270

⚫  如果摄像头模块位置相比上图所示相差 180 度，即小人图像是头对着显示屏的长边，最终图像
显示会相差 180 度。此时，对于后摄需将角度调整为 270 度，对于前摄需将角度调整为 90 度。
⚫  如果摄像头模块位置相比上图所示相差 90 度，是无法通过软件配置进行调整的，只能通过重新

打样摄像头模块来解决。若强行修改上述参数中的方向，显示时将会出现拉伸现象。

上海移远通信技术股份有限公司                                                                                                                    9  / 40

                                                                      SC206E 系列摄像头驱动开发指导

3 摄像头模块厂商提供的信息

摄像头模块厂商/IC 厂商应提供如下调试信息：

1.  摄像头模块规格书和传感器 IC 数据手册。若摄像头有自动对焦功能，还需提供对焦马达驱动 IC 数

据手册。

2.  传感器的驱动代码（若该代码经过移远通信验证，则将由移远通信提供。摄像头模块厂商至少要提
供寄存器配置，移远通信可协助重新创建驱动，但调试时间需要增加，用户也可以自行参考平台已
有的驱动自行创建）。

3.  传感器的 Chromatix 效果参数代码。（摄像头点亮时，可临时使用移远通信已有的效果参数，等点

亮以后，可再根据具体模块进行重新调试）。

4.  若摄像头模块带有对焦马达，需提供马达的用户空间驱动代码或初始化代码以及马达驱动 IC 厂商
验证过的寄存器。如果对焦马达型号是模块支持的，则可以直接使用模块中自带的驱动代码。

备注

1.  建议优先寻求供应商支持进行 Chromatix 优化，若供应商无法支持，可联系移远通信技术支持沟通

是否可以协助调试。

2.  移远通信可以提供支持添加马达驱动，但无法支持马达效果调试，请协调供应商支持。

上海移远通信技术股份有限公司                                                                                                                    10  / 40

                                                                      SC206E 系列摄像头驱动开发指导

4  硬件电路原理图

下图为移远通信 SC206E 系列模块连接到对应 EVB 开发板后置摄像头的电路原理图。

图 3：摄像头硬件电路连接原理图

上海移远通信技术股份有限公司                                                                                                                    11  / 40

                                                                      SC206E 系列摄像头驱动开发指导

⚫  供电：AVDD、DOVDD(IOVDD)、DVDD、AF_VDD
⚫  摄像头复位：RST
⚫  摄像头关断：PWDN
⚫  主时钟：MCLK
⚫  MIPI 数据：MDP0 MDN0、MDP1 MDN1、MDP2 MDN2、MDP3 MDN3
⚫  MIPI 时钟：MCP MCN
I2C：SDA、SCL
⚫

备注

1.  摄像头传感器的主要供电引脚是 AVDD（2.8  V）、DOVDD（IOVDD）（1.8  V）、DVDD（1.2  V）和
AF_VDD（2.8  V）用于对焦马达供电，存在马达的时候才需要配置。通常情况下，电压值如上述括
号中标识，具体的电压值需要查阅所使用的传感器 IC 数据手册。

2.  具体的引脚连接方式，请查看摄像头硬件电路连接原理图。如果供电、MCLK、I2C、RST、PWDN
引脚和上电时序配置正确，则摄像头传感器可正常工作。在开机过程中，SC206E 系列模块会通过
CCI 与传感器通信，并读取传感器的 ID 与驱动中配置的 ID 进行匹配，如果匹配成功，则认为该传感
器注册成功。

上海移远通信技术股份有限公司                                                                                                                    12 / 40

                                                                      SC206E 系列摄像头驱动开发指导

5  添加传感器驱动

5.1. 代码路径

对于 SC206E 系列模块，摄像头配置相关文件路径如下：

1.  硬件相关配置路径：
src/vendor/qcom/proprietary/camera-devicetree/qrb2210-rb1-camera-sensor-idp.dtsi
src/vendor/qcom/proprietary/devicetree/qcom/qrb2210-rb1-pinctrl.dtsi
src/vendor/qcom/proprietary/devicetree/qcom/qrb2210-rb1-regulator.dtsi

2.  摄像头传感器驱动参数文件路径：
src/vendor/qcom/proprietary/chi-cdk/oem/qcom/sensor/
src/vendor/qcom/proprietary/chi-cdk/core/build/linuxembedded/CMakeLists.txt

3.  摄像头传感器效果参数文件路径：
src/vendor/qcom/proprietary/chi-cdk/oem/qcom/tuning/

4.  摄像头模块配置文件路径：
src/vendor/qcom/proprietary/chi-cdk/oem/qcom/module

5.  so 库配置文件的路径：
src/vendor/qcom/proprietary/chi-cdk/configs/product.mk
src/vendor/qcom/proprietary/chi-cdk/tools/buildbins/buildbins_bengal.yaml
src/vendor/qcom/proprietary/chi-cdk/tools/buildbins/buildbins.yaml

备注

1.  上述文件 1 属于内核空间代码文件；文件 2~5 属于用户空间代码文件。
2.  内核空间摄像头传感器驱动代码路径：src\kernel\msm-5.4\techpack\camera\drivers。
3.  摄像头 HAL 层代码路径：src\vendor\qcom\proprietary\camx\src\core\hal。

上海移远通信技术股份有限公司                                                                                                                    13 / 40

                                                                      SC206E 系列摄像头驱动开发指导

5.2. 传感器驱动添加步骤

步骤 1：配置硬件电路连接；
步骤 2：配置驱动参数；
步骤 3：配置 Chromatix 效果参数；
步骤 4：配置摄像头模块信息；
步骤 5：配置 bin 编译文件；
步骤 6：配置镜像打包文件。

5.2.1.  配置硬件电路连接

摄像头模块的硬件电路配置在设备树 dtsi 文件中配置，文件路径如下：
src/vendor/qcom/proprietary/camera-devicetree/qrb2210-rb1-camera-sensor-idp.dtsi

以主摄 S5K3P9 为例，其设备树文件配置如下：

qcom,cam-sensor0 {

cell-index = <0>;
compatible = "qcom,cam-sensor";
csiphy-sd-index = <0>;
sensor-position-roll = <270>;
sensor-position-pitch = <0>;
sensor-position-yaw = <180>;
actuator-src = <&actuator_rear>;

                //led-flash-src = <&led_flash_rear>;

cam_vio-supply = <&L15A>;//DOVDD
cam_vana-supply = <&cam_avdd2v8>;//AVDD GPIO25
cam_vdig-supply = <&cam_vdig1v2>;//DVDD GPIO100
cam_clk-supply = <&gcc_camss_top_gdsc>;
cam_vaf-supply = <&cam_af_vdd2v8>;//AFVDD GPIO60
regulator-names = "cam_vio", "cam_vana", "cam_vdig",

"cam_clk", "cam_vaf";

rgltr-cntrl-support;
pwm-switch;
rgltr-min-voltage = <1800000 0 0 0 2800000>;
rgltr-max-voltage = <1800000 0 0 0 2800000>;
rgltr-load-current = <120000 0 0 0 100000>;
gpio-no-mux = <0>;
pinctrl-names = "cam_default", "cam_suspend";
pinctrl-0 = <&cam_sensor_mclk0_active

&cam_sensor_rear0_reset_active>;

pinctrl-1 = <&cam_sensor_mclk0_suspend

&cam_sensor_rear0_reset_suspend>;

上海移远通信技术股份有限公司                                                                                                                    14 / 40

                                                                      SC206E 系列摄像头驱动开发指导

gpios = <&tlmm 20 0>,
<&tlmm 18 0>,
<&tlmm 4 0>;
gpio-reset = <1>;
gpio-standby = <2>;
gpio-req-tbl-num = <0 1 2>;
gpio-req-tbl-flags = <1 0 0>;
gpio-req-tbl-label = "CAMIF_MCLK0",

"CAM_RESET0",
"CAM_PWDN0";

sensor-mode = <0>;
cci-master = <0>;
status = "ok";
clocks = <&gcc GCC_CAMSS_MCLK0_CLK>;
clock-names = "cam_clk";
clock-cntl-level = "turbo";
clock-rates = <19200000>;

};

5.2.1.1.  摄像头属性配置

qcom,cam-sensor0 {

cell-index = <0>;
compatible = "qcom,cam-sensor";
csiphy-sd-index = <0>;
sensor-position-roll = <270>;
sensor-position-pitch = <0>;
sensor-position-yaw = <180>;
actuator-src = <&actuator_rear>;
led-flash-src = <&led_flash_rear>;

⚫  参数

参数

描述

qcom,cam-sensor0

取值为 0，与摄像头模块配置文件中的<cameraId>对应，指定摄像头使用
的是哪一组硬件配置。

csiphy-sd-index

摄像头使用的 MIPI CSIPHY 通路。

actuator-src

对应马达硬件电路配置。若不存在马达，可删除该参数。

led-flash-src

对应闪光灯硬件电路配置。若不存在闪光灯，可删除该参数。

上海移远通信技术股份有限公司                                                                                                                    15 / 40

                                                                      SC206E 系列摄像头驱动开发指导

5.2.1.2.  regulator 电源控制

cam_vio-supply = <&L15A>;//DOVDD
cam_vana-supply = <&cam_avdd2v8>;//AVDD GPIO25
cam_vdig-supply = <&cam_vdig1v2>;//DVDD GPIO100
cam_clk-supply = <&gcc_camss_top_gdsc>;
cam_vaf-supply = <&cam_af_vdd2v8>;//AFVDD GPIO60
regulator-names = "cam_vio", "cam_vana", "cam_vdig",

"cam_clk", "cam_vaf";

rgltr-cntrl-support;
pwm-switch;
rgltr-min-voltage = <1800000 0 0 0 2800000>;
rgltr-max-voltage = <1800000 0 0 0 2800000>;
rgltr-load-current = <120000 0 0 0 100000>;

⚫  参数

参数

描述

cam_vio-supply

DOVDD（IOVDD）

cam_vana-supply

AVDD

cam_vdig-supply

DVDD

cam_vaf-supply

AFVDD

regulator-names

上述电源控制部分的名称，需要一一对应。

rgltr-min-voltage
rgltr-max-voltage

对应 regulator 的电压范围，单位：μV。如果是 0，代表的是默认值。注意，电压
范围需要根据的对应 regulator 的输出范围来配，不可随意配置。具体电源电压范
围可以配置的范围请参考文件  src\vendor\qcom\proprietary\devicetree\qcom/qrb2
210-rb1-regulator.dtsi。

rgltr-load-current

对应 regulator 输出的电流大小。单位：μA。如果是 0，代表的是对应 regulator 的
默认值。

5.2.1.3.  GPIO 配置

pinctrl-names = "cam_default", "cam_suspend";

pinctrl-0 = <&cam_sensor_mclk0_active

&cam_sensor_rear0_reset_active>;

pinctrl-1 = <&cam_sensor_mclk0_suspend

&cam_sensor_rear0_reset_suspend>;

gpios = <&tlmm 20 0>,

上海移远通信技术股份有限公司                                                                                                                    16 / 40

                                                                      SC206E 系列摄像头驱动开发指导

<&tlmm 18 0>,
<&tlmm 4 0>;
gpio-reset = <1>;
gpio-standby = <2>;
gpio-req-tbl-num = <0 1 2>;
gpio-req-tbl-flags = <1 0 0>;
gpio-req-tbl-label = "CAMIF_MCLK0",

"CAM_RESET0",
"CAM_PWDN0";

⚫  参数

参数

描述

gpio-reset

传感器的复位引脚，<1>表示使用了 gpios 中的第 2 个成员，即 GPIO18。注意：
<0>默认配置为主时钟引脚，配置文件中不需要特别定义。

gpio-standby

传感器的关断引脚。

gpio-req-tbl-num

对应 gpios 中的序号，如果有增减，需要对应修改。

gpio-req-tbl-flags

指定 gpio 功能。根据 gpios，对应修改即可。仅 MCLK 为 1，其他均为 0。

gpio-req-tbl-label

gpios 中成员的描述。

除了上面列出来的 gpio-reset 和 gpio-standby，还可以配置 gpio-vdig、gpio-vio、gpio-vana 和 gpio-v
af 等外部 LDO 使能引脚，具体可参考 src/kernel/msm-5.4/techpack/camera/drivers/cam_sensor_module/
cam_sensor_utils/cam_sensor_util.c 文件中的解析函数 cam_sensor_util_init_gpio_pin_tbl()。

pinctrl-0 和 pinctrl-1 对应 GPIO 的两种状态。

gpios 中 描 述 使 用 到 的 GPIO 。 如 果 修 改 了 gpios 中 的 引 脚 ， cam_sensor_active_rear 和
cam_sensor_suspend_rear 也要相应修改。cam_sensor_active_rear 和 cam_sensor_suspend_rear 定义
文件在如下路径中：src/vendor/qcom/proprietary/devicetree/qcom/qrb2210-rb1-pinctrl.dtsi。

cam_sensor_rear0_reset_active: cam_sensor_rear0_reset_active {

/* RESET0 */
mux {

pins = "gpio18", "gpio4";
function = "gpio";

};

config {

pins = "gpio18", "gpio4";
bias-disable; /* No PULL */
drive-strength = <2>; /* 2 MA */

上海移远通信技术股份有限公司                                                                                                                    17 / 40

                                                                      SC206E 系列摄像头驱动开发指导

};

};

cam_sensor_rear0_reset_suspend: cam_sensor_rear0_reset_suspend {

/* RESET0 */
mux {

pins = "gpio18", "gpio4";
function = "gpio";

};

config {

pins = "gpio18", "gpio4";
bias-pull-down; /* PULL DOWN */
drive-strength = <2>; /* 2 MA */
output-low;

};

};

5.2.1.4.  CCI 总线配置

SC206E 系列模块共有两组 CCI，CCI 总线配置如下：

&cam_cci0 {
              cci-master = <0>; indicates SDA0/SCL0
              cci-master = <1>; indicates SDA1/SCL1
}

⚫  参数

参数

描述

cci-master

指定使用的 CCI 总线。

5.2.1.5.  时钟源配置

clocks = <&gcc GCC_CAMSS_MCLK0_CLK>;clocks = <&gcc GCC_CAMSS_MCLK0_CLK>;

clock-names = "cam_clk";
clock-cntl-level = "turbo";
clock-rates = <19200000>;

需要和 gpios 中的主时钟引脚对应。如果修改了 gpios 中主时钟引脚，此处也需要变更为对应的时钟源

上海移远通信技术股份有限公司                                                                                                                    18 / 40

                                                                      SC206E 系列摄像头驱动开发指导

配置。除此之外不建议修改上述配置。

5.2.2.  驱动参数配置

摄像头传感器的驱动文件主要包含传感器寄存器和驱动相关参数，如分别率、数据格式等。通常需要
摄像头模块厂商提供。如果传感器驱动经过移远通信验证，则可以由移远通信提供相关驱动文件。如果模
块厂商也没有对应的驱动文件，至少需要提供寄存器配置和传感器数据手册，移远通信可以基于此协助配
置驱动参数。

5.2.2.1.  添加传感器驱动

将驱动文件添加至如下路径中：src/vendor/qcom/proprietary/chi-cdk/oem/qcom/sensor/。

以开发板上的 S5K3P9 为例，该摄像头驱动文件的参考路径如下：

src/vendor/qcom/proprietary/chi-cdk/oem/qcom/sensor/quec_s5k3p9sx_evb/

├── build
│      └── linuxembedded
│              └── CMakeLists.txt
├── s5k3p9sx_pdaf.xml
├── s5k3p9sx_sensor.cpp
└── s5k3p9sx_sensor.xml

其中驱动参数在 s5k3p9sx_sensor.xml 文件中。

5.2.2.2.  配置传感器驱动

添加传感器驱动后，可以根据需要对驱动文件 s5k3p9sx_sensor.xml 进行配置，重要参数配置说明如

下。一般来说，移远通信提供的驱动文件不需要修改配置。

1.  配置 I2C 地址和传感器 ID

<sensorName>s5k3p9sx_evb</sensorName>
              <slaveAddress>0x20</slaveAddress>
              <regAddrType range="[1,4]">2</regAddrType>
              <regDataType range="[1,4]">2</regDataType>
              <sensorIdRegAddr>0x0000</sensorIdRegAddr>
<sensorId>0x3109</sensorId>
<sensorIdMask>4294967295</sensorIdMask>
<i2cFrequencyMode>FAST</i2cFrequencyMode>

上海移远通信技术股份有限公司                                                                                                                    19 / 40

                                                                      SC206E 系列摄像头驱动开发指导

⚫  参数

参数

描述

sensorname

传感器名称。

slaveAddress

摄像头传感器 I2C 8 位地址。

regAddrType

regDataType

传感器 ID 寄存器地址的数据类型。
1  Byte 类型
2  Word 类型

传感器 ID 寄存器的数据类型。
1  Byte 类型
2  Word 类型

sensorIdRegAddr

传感器 ID 的寄存器地址。

sensorId

i2cFrequencyMode

2.  配置上下电序列

传感器 ID。传感器 ID 主要是用于开机过程中摄像头的识别。模块开机时
会通过 I2C 读取传感器 ID 并将其与驱动中配置的 ID 相匹配来判断摄像头
是否存在。

用来设置 I2C 通信的速率，支持的值如下：
SENSOR_I2C_MODE_STANDARD：100 kHz
SENSOR_I2C_MODE_FAST：400 kHz
SENSOR_I2C_MODE_CUSTOM：用户自定义值
SENSOR_I2C_MODE_FAST_PLUS：1 MHz

<powerUpSequence>
      <powerSetting>
            <configType>RESET</configType>
            <configValue>0</configValue>
            <delayMs>1</delayMs>
      </powerSetting>
      <powerSetting>
              <configType>STANDBY</configType>
              <configValue>0</configValue>
              <delayMs>1</delayMs>
        </powerSetting>
        <powerSetting>
                <configType>VAF</configType>
                <configValue>1</configValue>
                <delayMs>1</delayMs>
            </powerSetting>
            <powerSetting>
                <configType>MCLK</configType>

上海移远通信技术股份有限公司                                                                                                                    20 / 40

                                                                      SC206E 系列摄像头驱动开发指导

                <configValue>24000000</configValue>
                <delayMs>1</delayMs>
            </powerSetting>
            <powerSetting>
                <configType>VANA</configType>
                <configValue>1</configValue>
                <delayMs>1</delayMs>
            </powerSetting>
            <powerSetting>
                <configType>CUSTOM_REG1</configType>
                <configValue>1</configValue>
                <delayMs>1</delayMs>
            </powerSetting>
            <powerSetting>
                <configType>VIO</configType>
                <configValue>1</configValue>
                <delayMs>1</delayMs>
            </powerSetting>
            <powerSetting>
                <configType>VDIG</configType>
                <configValue>1</configValue>
                <delayMs>5</delayMs>
            </powerSetting>
            <powerSetting>
                <configType>RESET</configType>
                <configValue>1</configValue>
                <delayMs>1</delayMs>
            </powerSetting>
            <powerSetting>
                <configType>STANDBY</configType>
                <configValue>1</configValue>
                <delayMs>1</delayMs>
            </powerSetting>
        </powerUpSequence>
        <powerDownSequence>
            <powerSetting>
                <configType>STANDBY</configType>
                <configValue>0</configValue>
                <delayMs>0</delayMs>
            </powerSetting>
            <powerSetting>
                <configType>RESET</configType>
                <configValue>0</configValue>
                <delayMs>0</delayMs>

上海移远通信技术股份有限公司                                                                                                                    21 / 40

                                                                      SC206E 系列摄像头驱动开发指导

            </powerSetting>
            <powerSetting>
                <configType>MCLK</configType>
                <configValue>0</configValue>
                <delayMs>0</delayMs>
            </powerSetting>
            <powerSetting>
                <configType>VDIG</configType>
                <configValue>0</configValue>
                <delayMs>0</delayMs>
            </powerSetting>
            <powerSetting>
                <configType>VIO</configType>
                <configValue>0</configValue>
                <delayMs>0</delayMs>
            </powerSetting>
            <powerSetting>
                <configType>VANA</configType>
                <configValue>0</configValue>
                <delayMs>0</delayMs>
            </powerSetting>
            <powerSetting>
                <configType>CUSTOM_REG1</configType>
                <configValue>0</configValue>
                <delayMs>0</delayMs>
            </powerSetting>
            <powerSetting>
                <configType>VAF</configType>
                <configValue>0</configValue>
                <delayMs>0</delayMs>
            </powerSetting>
        </powerDownSequence>

⚫  参数

参数

描述

powerUpSequence

powerDownSequence

上电序列。其中每路的先后顺序代表实际供电的先后顺序。需要参考摄像头
传感器的数据手册来配置。

下电序列。其中每路的先后顺序代表实际供电的先后顺序。需要参考摄像头
传感器的数据手册来配置。

上海移远通信技术股份有限公司                                                                                                                    22 / 40

                                                                      SC206E 系列摄像头驱动开发指导

3.  配置传感器输出

                        <colorFilterArrangement>BAYER_GRBG</colorFilterArrangement>
                        <streamInfo>
                                <streamConfiguration>
                                        <vc range="[0,3]">0</vc>
                                        <dt>43</dt>
                                        <frameDimension>
                                                <xStart>0</xStart>
                                                <yStart>0</yStart>
                                                <width>4640</width>
                                                <height>3488</height>
                                        </frameDimension>
                                        <bitWidth>10</bitWidth>
                                        <type>IMAGE</type>
                                </streamConfiguration>
                        </streamInfo>

⚫  参数

参数

colorFilterArrangement

vc

dt

描述

传感器输出格式，根据实际的传感器输出来配置。
BAYER_BGGR
BAYER_GBRG
BAYER_GRBG
BAYER_RGGB
BAYER_Y
YUV_UYVY
YUV_YUYV

虚拟通道。默认值：0。

传感器输出类型。0x2B 为 10-bit RAW。
0x1E  CSI_YUV422_8
0x2A  CSI_RAW8
0x2B  CSI_RAW10
0x2C  CSI_RAW12
0x2D  CSI_RAW14

frameDimension

数据帧的尺寸信息。

bitWidth

type

传感器输出的数据位宽。

保持默认配置 IMAGE。

上海移远通信技术股份有限公司                                                                                                                    23 / 40

                                                                      SC206E 系列摄像头驱动开发指导

4.  配置寄存器

1)  开始/停止寄存器，用来开始和结束数据传输。

    <streamOnSettings>
        <regSetting>
            <registerAddr>0x0100</registerAddr>
            <registerData>0x1</registerData>
            <regAddrType range="[1,4]">2</regAddrType>
            <regDataType range="[1,4]">1</regDataType>
            <operation>WRITE</operation>
            <delayUs>0</delayUs>
        </regSetting>
    </streamOnSettings>
<streamOffSettings>
<regSetting>
    <registerAddr>0x0100</registerAddr>
    <registerData>0x0</registerData>
    <regAddrType range="[1,4]">2</regAddrType>
    <regDataType range="[1,4]">1</regDataType>
    <operation>WRITE</operation>
      <delayUs>0</delayUs>
  </regSetting>
    </streamOffSettings>

2)  groupon/groupoff 寄存器。开启传感器端的 group 功能，可以将 framelengthlines、增益等打包，保证
  在同一帧生效。在曝光函数中使用该寄存器。

    <groupHoldOnSettings>
        <regSetting>
            <registerAddr>0x0104</registerAddr>
            <registerData>0x1</registerData>
            <regAddrType range="[1,4]">2</regAddrType>
            <regDataType range="[1,4]">1</regDataType>
            <operation>WRITE</operation>
            <delayUs>0</delayUs>
        </regSetting>
    </groupHoldOnSettings>
    <groupHoldOffSettings>
        <regSetting>
            <registerAddr>0x0104</registerAddr>
            <registerData>0x0</registerData>
            <regAddrType range="[1,4]">2</regAddrType>
            <regDataType range="[1,4]">1</regDataType>
            <operation>WRITE</operation>

上海移远通信技术股份有限公司                                                                                                                    24 / 40

                                                                      SC206E 系列摄像头驱动开发指导

            <delayUs>0</delayUs>
        </regSetting>
    </groupHoldOffSettings>

3)  基础参数寄存器。<regAddrInfo>中包含了需要填写的基础参数寄存器的地址。

                      <regAddrInfo>
                                  <xOutput>0x034C</xOutput>
                                  <yOutput>0x034E</yOutput>
                                  <frameLengthLines>0x0340</frameLengthLines>
                                  <lineLengthPixelClock>0x0342</lineLengthPixelClock>
                                  <coarseIntgTimeAddr>0x0202</coarseIntgTimeAddr>
                                  <shortCoarseIntgTimeAddr>0x0224</shortCoarseIntgTimeAddr>
                                  <globalGainAddr>0x0204</globalGainAddr>
                                  <shortGlobalGainAddr>0x0216</shortGlobalGainAddr>
<digitalGlobalGainAddr>0x020E</digitalGlobalGainAddr>
<testPatternRAddr>0x0602</testPatternRAddr>
<testPatternGRAddr>0x0604</testPatternGRAddr>
<testPatternBAddr>0x0606</testPatternBAddr>
<testPatternGBAddr>0x0608</testPatternGBAddr>
                      </regAddrInfo>

⚫  参数

参数

描述

xOutput/yOutput

摄像头传感器输出尺寸配置寄存器地址

frameLengthLines

帧长控制寄存器地址

lineLengthPixelClock

行长控制寄存器地址

coarseIntgTimeAddr

曝光控制寄存器地址

shortCoarseIntgTimeAddr

短曝光控制寄存器地址

globalGainAddr

增益控制寄存器地址

shortGlobalGainAddr

短增益控制寄存器地址

digitalGlobalGainAddr

数字增益控制寄存器地址

其中，并非所有寄存器地址均需配置，地址中没有的摄像头传感器可不填写。这些寄存器地址在曝光
控制函数中会使用到。可参考本章节曝光处理函数中的内容来确定哪些寄存器地址需要填写，一般重要的
有 frameLengthLines、coarseIntgTimeAddr 和 globalGainAddr 三个寄存器地址。

上海移远通信技术股份有限公司                                                                                                                    25 / 40

                                                                      SC206E 系列摄像头驱动开发指导

4)  初始化寄存器，摄像头启动时将一次性写入该配置。

    <initSettings>
        <initSetting>

                  < intermediate register is omitted>

          </initSetting>
      </initSettings>

5)  分辨率寄存器，如下所示。每组寄存器对应一种尺寸帧率配置，通常来说只需要配置一组全尺寸的寄
存器即可。如果客户有多种配置的需求，可以配置多组。

<resolutionData>
                        <colorFilterArrangement>BAYER_GRBG</colorFilterArrangement>
            <lineLengthPixelClock>5088</lineLengthPixelClock>
            <frameLengthLines>3668</frameLengthLines>
            <minHorizontalBlanking>0</minHorizontalBlanking>
            <minVerticalBlanking>0</minVerticalBlanking>
            <outputPixelClock>585600000</outputPixelClock>
            <horizontalBinning>1</horizontalBinning>
            <verticalBinning>1</verticalBinning>
            <frameRate>30</frameRate>
            <laneCount>4</laneCount>
            <downScaleFactor>1.0</downScaleFactor>
            <settleTimeNs>0x18</settleTimeNs>
            <is3Phase>0</is3Phase>
            <integrationInfo>
                <integrationTimeMin>0</integrationTimeMin>
                <integrationTimeStep>0</integrationTimeStep>
                <integrationTimeMargin>0</integrationTimeMargin>
            </integrationInfo>
              <resSettings>
                  <regSetting>
                              <中间为寄存器数据配置，  省略...>

          </regSetting>
      </resSettings>

            <capability>NORMAL</capability>
</resolutionData>

⚫  参数

参数

描述

lineLengthPixelClock

包括消影的行长。

frameLengthLines

包括消影的帧长。

上海移远通信技术股份有限公司                                                                                                                    26 / 40

                                                                      SC206E 系列摄像头驱动开发指导

minHorizontalBlanking

最小的水平消影。需要参考数据手册或与供应商确认参数值。

minVerticalBlanking

最小的垂直消影。需要参考数据手册或与供应商确认参数值。

outputPixelClock

传感器输出的 MIPI 时钟值，计算公式如下：
outputPixelClock=传感器总数据速率  / bits-per-pixel

frameRate

帧率。

capability

与 frameRate 配合，当帧率为 30 fps 时，capability 要配置成 NORMAL；当
帧率大于 30 fps 是，如 60/90/120 fps 时，capability 须配置成 HFR。

例如，如果 MIPI DDR 时钟值（MIPI 的时钟通道速度）为 300 MHz，且传感器在 4 条通道上进行传输，
每个通道的数据速率为 300 × 2 = 600 MHz，那么，总数据速率为 600 × 4 = 2400 MHz。对于每个像素 10
位的 Bayer 数据，转换为 outputPixelClock 值则为 2400 / 10 = 240 MHz。这些值必须根据摄像头传感器数
据手册进行填写，可以根据为传感器配置的寄存器值计算这些值。

当 op_pixel_clk 超过单个 ISP 的处理时钟，平台会分配两个 ISP 来处理。

5.  配置 MIPI

<laneCount>4</laneCount>
<settleTimeNs>0x14</settleTimeNs>

⚫  参数

参数

描述

laneCount

设置硬件 CSI 数据通道数，决定几条通道用于数据传输。

settleTimeNs

MIPI 开始切换到高速模式的稳定时间。必须根据传感器输出特性配置该值，以确保传
感器的 PHY 发送器与模块的 PHY 接收器无障碍同步。

上海移远通信技术股份有限公司                                                                                                                    27 / 40

                                                                      SC206E 系列摄像头驱动开发指导

通常 settleTimeNs 值有一个范围，在合理范围内都不影响摄像头工作，但是如果数值接近临界值，则

会导致摄像头工作异常。

如果传感器已经注册成功，并且 MIPI 配置检查无误，但是传感器工作异常，或者同一批次摄像头模块
中，有的工作正常，有的工作异常，并且硬件确定无误的情况下，那么可能是 settleTimeNs 配置出现问
题。建议按照如下步骤尝试调整数值：

1)  增加 settleTimeNs 值，直到传感器不能正常工作，获得 settleTimeNs 上限值；
2)  减小 settleTimeNs 值，直到传感器不能正常工作，获得 settleTimeNs 下限值；
3)  使用平均值，settleTimeNs = (settleTimeNs 上限值  + settleTimeNs 下限值) / 2。

6.  曝光处理函数

曝 光 处 理 函 数 定 义 在 s5k3p9_sensor.cpp 文 件 中 ， 平 台 通 过 pCalculateExposure() 和

pFillExposureSettings()这两个接口调用到具体传感器对应的函数，如下所示：

VOID GetSensorLibraryAPIs(
        SensorLibraryAPI* pSensorLibraryAPI)
{
        pSensorLibraryAPI->majorVersion                    = 1;
        pSensorLibraryAPI->minorVersion                    = 0;
        pSensorLibraryAPI->pCalculateExposure        = CalculateExposure;
        pSensorLibraryAPI->pFillExposureSettings      = FillExposureSettings;
}

对于 SC206E 系列模块，系统的 3A 算法会计算出下一帧需要的曝光时间 lineCount 和总的增益，该增
益需要分别转换为摄像头传感器内部的模拟增益和数字增益，如果摄像头传感器本身的模拟增益和数字增

上海移远通信技术股份有限公司                                                                                                                    28 / 40

                                                                      SC206E 系列摄像头驱动开发指导

益的总和也达不到总增益，则平台会使用 ISP 增益来补充。

增益和曝光时间应用到摄像头传感器前，需要转换成传感器对应的寄存器值。转换公式需要参考传感

器的数据手册。转换在 CalculateExposure()中完成。

BOOL CalculateExposure(
        SensorExposureInfo*                    pExposureInfo,
        SensorCalculateExposureData* pCalculateExposureData)
{
        BOOL result = FALSE;

        if ((NULL != pExposureInfo) && (NULL != pCalculateExposureData))
        {
                pExposureInfo->analogRegisterGain
RealToRegisterGain(pCalculateExposureData->realGain);
                pExposureInfo->analogRealGain
static_cast<FLOAT>(RegisterToRealGain(pExposureInfo->analogRegisterGain));
                pExposureInfo->digitalRegisterGain
CalculateDigitalGain(pCalculateExposureData->realGain,

pExposureInfo->analogRealGain);
                pExposureInfo->digitalRealGain
static_cast<FLOAT>(pExposureInfo->digitalRegisterGain /

S5K3P9DigitalGainDecimator);
                pExposureInfo->ISPDigitalGain              = pCalculateExposureData->realGain /
                                                                                            (pExposureInfo->analogRealGain
pExposureInfo->digitalRealGain);
                pExposureInfo->lineCount                        = pCalculateExposureData->lineCount;
                result = TRUE;
        }
        return result;
}

⚫  参数

参数

描述

pExposureInfo->analogRegisterGain  传感器的模拟增益转化后对应的寄存器值。

pExposureInfo->analogRealGain

寄存器值转换成实际的模拟增益值。

pExposureInfo->digitalRegisterGain  传感器的数字增益转化后对应的寄存器值。

pExposureInfo->digitalRealGain

寄存器值转换成实际的数字增益值。

=

=

=

*

上海移远通信技术股份有限公司                                                                                                                    29 / 40

                                                                      SC206E 系列摄像头驱动开发指导

pExposureInfo->ISPDigitalGain

系统的 ISP 增益。

pExposureInfo->lineCount

曝光时间对应的 lineCount 值。

CalculateExposure() 函 数 将 转 换 后 的 数 据 和 对 应 的 寄 存 器 地 址 组 合 成 I2C 数 据 数 组 （ 在

FillExposureSettings()函数中完成），最终由平台的 CCI 读写接口写入传感器中。

5.2.3.  效果参数配置

将效果参数文件放置到如下代码路径中：src/vendor/qcom/proprietary/chi-cdk/oem/qcom/tuning/。

5.2.4.  配置摄像头模块信息

摄像头模块信息通过.xml 文件配置，路径如下：
src/vendor/qcom/proprietary/chi-cdk/oem/qcom/module/quec_s5k3p9sx_evb_module.xml

      <moduleGroup>
        <moduleConfiguration description="Module configuration">
            <cameraId>0</cameraId>
            <moduleName>quec</moduleName>
            <sensorName>s5k3p9sx_evb</sensorName>
            <actuatorName>dw9763b</actuatorName>
            <flashName>pmic</flashName>
            <chromatixName>lce_s5k3p9</chromatixName>
            <position>REAR</position>
            <CSIInfo description="CSI Information">
                    <laneAssign>0x3210</laneAssign>
                    <isComboMode>0</isComboMode>
            </CSIInfo>
            <lensInfo description="Lens Information">
                <focalLength>3.65</focalLength>
                <fNumber>1.85</fNumber>
                <minFocusDistance>0.1</minFocusDistance>
                <maxFocusDistance>1.9</maxFocusDistance>
                <horizontalViewAngle>61.5</horizontalViewAngle>
                <verticalViewAngle>46.05</verticalViewAngle>
                <maxRollDegree>270</maxRollDegree>
                <maxPitchDegree>0</maxPitchDegree>
                <maxYawDegree>180</maxYawDegree>
            </lensInfo>
        </moduleConfiguration>
    </moduleGroup>
</cameraModuleData>

上海移远通信技术股份有限公司                                                                                                                    30 / 40

                                                                      SC206E 系列摄像头驱动开发指导

⚫  参数

参数

描述

<cameraId>

dtsi 文件中的 camera 节点。例如 0 对应 qcom,camera@0。

<sensorName>

摄像头传感器名称。代码中会根据此处配置的名称加载对应的库文件。

<actuatorName>

马达配置。

<flashName>

闪光灯配置。

<chromatixName>

Chromatix 效果参数，如果点亮摄像头传感器时没有效果参数，可以先设置为
default。

<position>

<isComboMode>

摄 像 头 位 置 。 取 值 包 括 REAR 、 FRONT 、 REAR_AUX 、 FRONT_AUX 和
EXTERNAL。

0 表示仅有一个摄像头连接到指定的 PHY 接口；
1 表示两个摄像头共享这个指定的 PHY 接口，这种情况下：
⚫  第一个摄像头：连接到 2:0  PHY 通道。其中，时钟线连接到通道 1；数据线

（最多 2 个）可以连接到通道 0 或 2 中的任何一个。

⚫  第二个摄像头：连接到 4:3  PHY 通道。其中，时钟线连接到通道 3；数据线

可连接到通道 4。

<laneAssign>

有时客户现场的数据通道映射可能与 SC206E 系列模块的摄像头接口参考设计中
的不同。例如，传感器的数据通道 0 可以连接到 SC206E 系列模块的  MIPI  数据
通道 3。可通过配置该参数配置来解决此问题。

参数<laneAssign>是一个 16 位值，每个位域的含义显示如下：

表 1：<laneAssign>的位域

位域

含义

15:12

模块侧 PHY 通道编号，连接传感器的数据通道 3

11:8

模块侧 PHY 通道编号，连接传感器的数据通道 2

7:4

3:0

模块侧 PHY 通道编号，连接传感器的数据通道 1

模块侧 PHY 通道编号，连接传感器的数据通道 0

5.2.5.  配置 bin 编译文件

打开 src/vendor/qcom/proprietary/chi-cdk/tools/buildbins/buildbins_bengal.yaml 和 buildbins.yaml 配

置文件，在 sensor_driver 下添加新增加的摄像头信息。示例如下：

上海移远通信技术股份有限公司                                                                                                                    31 / 40

                                                                      SC206E 系列摄像头驱动开发指导

sensor_drivers:
- com.qti.sensormodule.quec_s5k3p9sx_evb:
        - sensor/quec_s5k3p9sx_evb/s5k3p9sx_sensor.xml
        - module/quec_s5k3p9sx_evb_module.xml
        - flash/back_sensor_flash.xml
        - actuator/dw9763b_actuator.xml

在 chromatix_projects 下增加效果参数信息。示例如下：

chromatix_projects:
- com.qti.tuned.lce_s5k3p9:
        tuning/kamorta_lce_S5K3P9

5.2.6.  配置镜像打包文件

新增加的驱动文件及 Chromatix 效果文件都需要添加到 src/vendor/qcom/proprietary/chi-cdk/configs/p

roduct.mk  中，否则无法打包到最后生成的镜像中。例如，S5K3P9 需要新增如下的配置：

PRODUCT_PACKAGES += com.qti.sensor.s5k3p9sx_evb
PRODUCT_PACKAGES += com.qti.sensormodule.quec_s5k3p9sx_evb.bin
PRODUCT_PACKAGES += com.qti.tuned.lce_s5k3p9.bin

备注

新 增 驱 动 文 件 也 可 添 加 至 src\vendor\qcom\proprietary\chi-cdk\core\build\linuxembedded\
CMakeLists.txt。

add_subdirectory (${CAMX_CHICDK_OEM_PATH}/qcom/sensor/quec_s5k3p9sx_evb/build
/linuxembedded ${CAMX_OUT_PATH}/sensor/quec_s5k3p9sx_evb)

上海移远通信技术股份有限公司                                                                                                                    32 / 40

                                                                      SC206E 系列摄像头驱动开发指导

6  添加对焦马达驱动

如果摄像头模块具有自动对焦功能，则需要调试 AF（Auto Focus）驱动。以下均为示例内容，介绍如

何配置 AF 功能。

6.1. 配置设备树

1.  配置设备树节

在 src\vendor\qcom\proprietary\camera-devicetree/  qrb2210-rb1-camera-sensor-idp.dtsi 中为马达节

点添加一个条目，并将 actuator-src 分配为该马达的节点，如下所示：

  actuator_rear: qcom,actuator0 {

cell-index = <0>;
compatible = "qcom,actuator";
cci-master = <0>;
cam_vaf-supply = <&cam_af_vdd2v8>;
regulator-names = "cam_vaf";
rgltr-cntrl-support;
rgltr-min-voltage = <2800000>;
rgltr-max-voltage = <2800000>;
rgltr-load-current = <100000>;
status = "ok";

};

qcom,cam-sensor0 {

cell-index = <0>;
compatible = "qcom,cam-sensor";
csiphy-sd-index = <1>;
sensor-position-roll = <270>;
sensor-position-pitch = <0>;
sensor-position-yaw = <180>;
actuator-src = < &actuator_rear>;

上海移远通信技术股份有限公司                                                                                                                    33 / 40

                                                                      SC206E 系列摄像头驱动开发指导

2.  设置对焦马达电源

对焦马达的电源随摄像头传感器一同指定，需设置每路供电的引脚、名称、电压范围和工作模式。

对焦马达既可通过模块内部 PMIC 供电，也可通过由 GPIO 控制的外部 LDO 供电。以下为 GPIO 供电

示例：

qcom,cam-sensor0 {

cell-index = <0>;
compatible = "qcom,cam-sensor";
csiphy-sd-index = <1>;
sensor-position-roll = <270>;
sensor-position-pitch = <0>;
sensor-position-yaw = <180>;
              actuator-src = < &actuator_rear>;

regulator-names = "cam_vio", "cam_vana", "cam_vdig",
"cam_clk","cam_vaf";
rgltr-min-voltage = <1800000 0 0 0 2800000>;
rgltr-max-voltage = <1800000 0 0 0 2800000>;
rgltr-load-current = <120000 0 0 0 100000>;

在摄像头传感器的上下电序列添加对焦马达的上下电控制：

<powerUpSequence>
                        <powerSetting>
                                <configType>VAF</configType>
                                <configValue>1</configValue>
                                <delayMs>0</delayMs>
                        </powerSetting>
                </powerUpSequence>
                <powerDownSequence>
                        <powerSetting>
                                <configType>VAF</configType>
                                <configValue>0</configValue>
                                <delayMs>0</delayMs>
                        </powerSetting>
        </powerDownSequence>

上海移远通信技术股份有限公司                                                                                                                    34 / 40

                                                                      SC206E 系列摄像头驱动开发指导

6.2. 添加 AF 驱动参数文件

在 src/vendor/qcom/proprietary/chi-cdk/oem/qcom/actuator/路径中添加 dw9763b_actuator.xml 文件。

6.3. 更新摄像头模块配置文件

更新 src/vendor/qcom/proprietary/chi-cdk/oem/qcom/module/quec_s5k3p9sx_evb_module.xml，添加

<actuatorName>条目，如下所示：

<moduleConfiguration description="Module configuration">
<cameraId>0</cameraId>
      <moduleName>quec</moduleName>
            <sensorName>s5k3p9sx_evb</sensorName>
                    <actuatorName>dw9763b</actuatorName>

6.4. bin 文件编译配置

将马达文件路径添加到 src/vendor/qcom/proprietary/chi-cdk/tools/buildbins/buildbins_bengal.yaml 和

buildbins.yaml 对应配置中。

- com.qti.sensormodule.quec_s5k3p9sx_evb:
        - sensor/quec_s5k3p9sx_evb/s5k3p9sx_sensor.xml
        - module/quec_s5k3p9sx_evb_module.xml

- actuator/dw9763b_actuator.xml

上海移远通信技术股份有限公司                                                                                                                    35 / 40

                                                                      SC206E 系列摄像头驱动开发指导

7  编译

7.1. 整编

可通过执行如下命令进行整编：

source build.sh
build-qti-robotics-med-image

7.2. 单独编译

在系统上进行整编或者编译镜像均比较耗时，可通过如下方式单独编译摄像头相关文件。

7.2.1.  单独编译

1.  若修改了 dtsi 文件，可执行如下命令编译 boot.img 镜像，编译完成后更新相应镜像文件即可。

source build.sh
bitbake -c do_make_bootimg qti-robotics-med-image
The generated files are
in:build-qti-distro-fullstack-noselinux-debug/tmp-glibc/work/qrbx210_rbx-oe-linux/qti-robotics-med-imag
e/1.0-r0/deploy-qti-robotics-med-image-bootimage-complete/qti-robotics-med-image/boot.img

2.  若更新了摄像头驱动文件（.xml 相关文件），则需更新 bin 文件。执行如下命令：

source build.sh
bitbake -c cleanall chicdk
bitbake -c install chicdk chi-cdk

重新生成的 bin 文件存放在 build-qti-distro-fullstack-noselinux-debug\tmp-glibc\work\qrbx210_rbx-oe-l

inux\qti-robotics-med-image\1.0-r0\rootfs\usr\lib\camera 目录下。

执行如下命令将重新生成的 bin 文件更新到 usr/lib/camera 下。

上海移远通信技术股份有限公司                                                                                                                    36 / 40

                                                                      SC206E 系列摄像头驱动开发指导

adb root
adb shell mount -o remount,rw /
adb push com.qti.sensormodule.quec_s5k3p9sx_evb.bin usr/lib/camera

上海移远通信技术股份有限公司                                                                                                                    37 / 40

                                                                      SC206E 系列摄像头驱动开发指导

8  异常排查

根据以上章节内容正确配置，摄像头传感器就可以正常工作。开机过程中，SC206E 系列模块会通过
CCI 与传感器进行通信，读取传感器中的 ID 与驱动中配置的 ID 进行匹配，若匹配成功，则传感器注册成
功，将显示类似如下日志信息：

[      13.481824]  CAM_INFO:  CAM-SENSOR:  cam_sensor_driver_cmd:  753  Probe  success,slot:1,sl
ave_addr:0x20,sensor_id:0x3109

8.1. 摄像头传感器运行失败

如果摄像头传感器无法与从设备通信，则说明 I2C 地址错误或从设备没有工作，日志信息显示如下。

[      14.968285] CAM_ERR: CAM-CCI: cam_cci_read_bytes: 1573 failed to read rc:-22
[      14.968287] CAM_ERR: CAM-SENSOR: cam_cci_i2c_read: 42 rc = -22
[      14.968290] CAM_ERR: CAM-SENSOR: cam_sensor_match_id: 661 slot:1,slave_addr:0x20,chip id
0 does not match 3109

8.2. MIPI 异常

若摄像头已经注册成功但是系统相机打开后出现黑屏后闪退，可能是因为 MIPI 信号异常。内核日志如

下：

05-14  18:16:56.055          0          0  I  CAM_INFO:  CAM-CRM:  __cam_req_mgr_process_sof_freeze:
2085 link:bb010d watchdog paused, maybe stream on/off is delayed

MIPI 信号异常可能的原因如下：

1.  摄像头传感器本身没有出帧，需要检查寄存器配置或者寄存器写入是否正确。
2.  MIPI 通道配置错误，如 MIPI CSIPHY 配置和 laneCount 配置。
3.  供电及 MCLK 不稳定或不符合传感器工作时的要求。需要参考传感器数据手册逐一检查。
4.  硬件连接问题导致 MIPI 传输过程中出现异常。

如果出现 sof freeze 异常，请参考以上可能的原因点进行排查。

上海移远通信技术股份有限公司                                                                                                                    38 / 40

                                                                      SC206E 系列摄像头驱动开发指导

9  附录 术语缩写

表 2：术语缩写

缩写

AF

英文全称

Auto Focus

中文全称

自动对焦

AF_VDD

Auto Focus Power Supply Voltage

自动对焦电路电源电压

AGND

API

AVDD

CCI

CLK

CPP

CSI

CSID

CSIPHY

DGND

Analog Ground

模拟地

Application Programming Interface

应用程序接口

Analog Circuit Power Supply Voltage

模拟电路电源电压

Camera Control Interface

相机控制接口

Clock

时钟

Camera Post Processor

摄像机后置处理器

Camera Serial Interface

摄像机串行接口

Camera Serial Interface Decoder

摄像机串行接口解码器

Camera Serial Interface Physical

相机串行接口

Digital Ground

数字地

DOVDD(IOVDD)

Digital I/O Circuit Power Supply Voltage

数字量 I / O 电路电源电压

DVDD

EVB

GPIO

HAL

I2C

IC

Digital Core Circuit Power Supply Voltage  数字核心电路电源电压

Evaluation Board

评估板

General-Purpose Input/Output

通用输入/输出口

Hardware Abstraction Layer

硬件抽象层

Inter-Integrated Circuit

两线时串行总线

Integrated Circuit

集成电路

上海移远通信技术股份有限公司                                                                                                                    39 / 40

                                                                      SC206E 系列摄像头驱动开发指导

Image Signal Processor

Liquid Crystal Display

图像处理

液晶显示屏

Low Dropout Regulator

低压差线性稳压器

ISP

LCD

LDO

LED

MCN

MCP

MDN

MDP

MIPI

NC

PMIC

PWDN

RST

SDA

SCL

MCLK

Main Clock

Light Emitting Diode

MIPI Clock Negative

MIPI Clock Positive

MIPI Data negative

MIPI Data Positive

发光二极管

主时钟

MIPI 时钟负输出

MIPI 时钟正输出

MIPI 数据负输出

MIPI 数据正输出

Mobile Industry Processor Interface

移动产业处理器接口

No-Connect

不连接引脚

Power Management IC

电源管理集成电路

Power Down

Reset

Serial Data

Serial Clock

下电

重置

串行数据信号线

串行时钟信号线

上海移远通信技术股份有限公司                                                                                                                    40 / 40

