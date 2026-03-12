SC206E 系列
I2C 开发指导

  智能模块系列

  版本：1.0.0

  日期：2023-02-28

  状态：临时文件

                                                                                                  SC206E 系列 I2C 开发指导

上海移远通信技术股份有限公司（以下简称“移远通信”）始终以为客户提供最及时、最全面的服务为宗
旨。如需任何帮助，请随时联系我司上海总部，联系方式如下：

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
您理解本文档可能涉及一个或多个属于第三方的硬软件和文档（“第三方材料”）。您对此类第三方材料
的使用应受本文档的所有限制和义务约束。

上海移远通信技术股份有限公司                                                                                                                    1  / 14

                                                                                                  SC206E 系列 I2C 开发指导

移远通信针对第三方材料不做任何明示或暗示的保证或陈述，包括但不限于任何暗示或法定的适销性或特
定用途的适用性、平静受益权、系统集成、信息准确性以及与许可技术或被许可人使用许可技术相关的不
侵犯任何第三方知识产权的保证。本协议中的任何内容都不构成移远通信对任何移远通信产品或任何其他
硬软件、设备、工具、信息或产品的开发、增强、修改、分销、营销、销售、提供销售或以其他方式维持
生产的陈述或保证。此外，移远通信免除因交易过程、使用或贸易而产生的任何和所有保证。

隐私声明

为实现移远通信产品功能，特定设备数据将会上传至移远通信或第三方服务器（包括运营商、芯片供应商
或您指定的服务器）。移远通信严格遵守相关法律法规，仅为实现产品功能之目的或在适用法律允许的情
况下保留、使用、披露或以其他方式处理相关数据。当您与第三方进行数据交互前，请自行了解其隐私保
护和数据安全政策。

免责声明

1)  移远通信不承担任何因未能遵守有关操作或设计规范而造成损害的责任。
2)  移远通信不承担因本文档中的任何因不准确、遗漏、或使用本文档中的信息而产生的任何责任。
3)  移远通信尽力确保开发中功能的完整性、准确性、及时性，但不排除上述功能错误或遗漏的可能。除
非另有协议规定，否则移远通信对开发中功能的使用不做任何暗示或法定的保证。在适用法律允许的
最大范围内，移远通信不对任何因使用开发中功能而遭受的损害承担责任，无论此类损害是否可以预
见。

4)  移远通信对第三方网站及第三方资源的信息、内容、广告、商业报价、产品、服务和材料的可访问性、

安全性、准确性、可用性、合法性和完整性不承担任何法律责任。

版权所有  ©上海移远通信技术股份有限公司  2023，保留一切权利。
Copyright © Quectel Wireless Solutions Co., Ltd. 2023.

上海移远通信技术股份有限公司                                                                                                                    2  / 14

                                                                                                  SC206E 系列 I2C 开发指导

文档历史

修订记录

版本

-

日期

作者

2023-02-28

Tucker ZHANG

1.0.0

2023-02-28

Tucker ZHANG

变更描述

文档创建

临时版本

上海移远通信技术股份有限公司                                                                                                                    3  / 14

                                                                                                  SC206E 系列 I2C 开发指导

目录

文档历史 ..................................................................................................................................................... 3
目录 ............................................................................................................................................................ 4
表格索引 ..................................................................................................................................................... 5

1  引言 ..................................................................................................................................................... 6

2

I2C 配置 .............................................................................................................................................. 7

3  内核中 I2C7 配置 ................................................................................................................................. 8
3.1.  配置 I2C .................................................................................................................................... 8
3.2.  验证 I2C7 配置结果 ................................................................................................................. 10

4  用户空间中操作 I2C 示例 .................................................................................................................. 11

5  附录  术语缩写 ................................................................................................................................... 14

上海移远通信技术股份有限公司                                                                                                                    4  / 14

                                                                                                  SC206E 系列 I2C 开发指导

表格索引

表 1：支持的 I2C ....................................................................................................................................... 7
表 2：术语缩写 ........................................................................................................................................ 14

上海移远通信技术股份有限公司                                                                                                                    5  / 14

                                                                                                  SC206E 系列 I2C 开发指导

1  引言

本文档介绍了如何在 SC206E 系列模块上配置 I2C，包括内核中设备树配置以及用户空间中的操作。

上海移远通信技术股份有限公司                                                                                                                    6  / 14

                                                                                                  SC206E 系列 I2C 开发指导

2  I2C 配置

SC206E 系列模块功支持 6 组 I2C，下表列出了 SC206E 系列模块的 I2C 配置信息。

表 1：支持的 I2C

QUP v3 硬件 ID

QUP 核

物理地址

IRQ#

QUPV3_0

QUPV3_0

QUPV3_0

QUPV3_0

QUPV3_0

QUPV3_0

QUPV3_0_SE0

0x04A80000

QUPV3_0_SE1

0x04A84000

QUPV3_0_SE2

0x04A88000

QUPV3_0_SE3

0x04A8C000

QUPV3_0_SE4

0x04A90000

QUPV3_0_SE5

0x04A94000

327

328

329

330

331

332

上海移远通信技术股份有限公司                                                                                                                    7  / 14

                                                                                                  SC206E 系列 I2C 开发指导

3  内核中 I2C7 配置

3.1. 配置 I2C

路径：src/vendor/qcom/proprietary/devicetree/qcom/scuba-qupv3.dtsi。

qupv3_se2_i2c: i2c@4a88000 {

compatible = "qcom,i2c-geni";
reg = <0x4a88000 0x4000>;
#address-cells = <1>;
#size-cells = <0>;
interrupts = <GIC_SPI 329 IRQ_TYPE_LEVEL_HIGH>;
clock-names = "se-clk", "m-ahb", "s-ahb";
clocks = <&gcc GCC_QUPV3_WRAP0_S2_CLK>,

<&gcc GCC_QUPV3_WRAP_0_M_AHB_CLK>,
<&gcc GCC_QUPV3_WRAP_0_S_AHB_CLK>;

pinctrl-names = "default", "sleep";
pinctrl-0 = <&qupv3_se2_i2c_active>;
pinctrl-1 = <&qupv3_se2_i2c_sleep>;
dmas = <&gpi_dma0 0 2 3 64 0>,
<&gpi_dma0 1 2 3 64 0>;

dma-names = "tx", "rx";
qcom,wrapper-core = <&qupv3_0>;
status = "disabled";

};

路径：src/vendor/qcom/proprietary/devicetree/qcom/scuba-pinctrl.dtsi。

qupv3_se2_i2c_pins: qupv3_se2_i2c_pins {

qupv3_se2_i2c_active: qupv3_se2_i2c_active {

mux {

pins = "gpio6", "gpio7";
function = "qup2";

};

config {

pins = "gpio6", "gpio7";

上海移远通信技术股份有限公司                                                                                                                    8  / 14

                                                                                                  SC206E 系列 I2C 开发指导

drive-strength = <2>;
bias-pull-up;

};

};

qupv3_se2_i2c_sleep: qupv3_se2_i2c_sleep {

mux {

pins = "gpio6", "gpio7";
function = "gpio";

};

config {

pins = "gpio6", "gpio7";
drive-strength = <2>;
bias-disable;

};

};

};

路径：src/vendor/qcom/proprietary/devicetree/qcom/scuba-qrd.dtsi。

增加以下代码：

&qupv3_se2_i2c {
status = "ok";

goodix_ts@14 {

compatible = "goodix,gt1x";
reg = <0x14>;
interrupt-parent = <&tlmm>;
interrupts = <22 0x2008>;
goodix,rst-gpio    = <&tlmm 71 0x0>;
goodix,irq-gpio = <&tlmm 80 0x2008>;
vdd_ana-supply = <&L17A>;
vcc_GPIO-supply    = <&L15A>;
pinctrl-names = "pmx_ts_active","pmx_ts_suspend","pmx_ts_release";
pinctrl-0 = <&ts_int_active &ts_reset_active>;
pinctrl-1 = <&ts_int_suspend &ts_reset_suspend>;
pinctrl-2 = <&ts_release>;
panel = <&dsi_hx8394f_720p_video>;

};

};

上海移远通信技术股份有限公司                                                                                                                    9  / 14

                                                                                                  SC206E 系列 I2C 开发指导

3.2. 验证 I2C7 配置结果

I2C7 配置完成后，执行 ls/dev/i2c*查看响应中是否显示 dev/i2c-2。若显示 dev/i2c-2，则表示配置 I2C7
配置成功；执行 ls /sys/bus/i2c/devices 查看是否显示 2-0014，若显示 2-0014，则表示 goodix_ts 设备节
点挂载成功。

备注

如果需要开启或关闭其他 I2C，请执行以上操作。在配置 I2C 前，请联系移远通信技术支持获取 tz 镜像
文件。

上海移远通信技术股份有限公司                                                                                                                    10 / 14

                                                                                                  SC206E 系列 I2C 开发指导

4  用户空间中操作 I2C 示例

1.  用户空间使用 I2C 读写数据：

#include <stdio.h>
#include <sys/ioctl.h>
#include <fcntl.h>
#include <linux/i2c-dev.h>
#include <linux/i2c.h>

#define CHIP_ADDR 0x50
int main(void)
{
int fd = open("/dev/i2c-0", O_RDWR);
if (fd < 0) {

printf("open /dev/i2c-0 failed\n");
return -1;

}

if (ioctl(fd, I2C_SLAVE_FORCE, CHIP_ADDR) < 0) {

printf("ioctl: set slave address failed\n");
return -1;

}

struct    i2c_msg msg;
unsigned char    rddata;
unsigned char    rdaddr[1] = {0x10};
unsigned char    wrbuf[2] = {0x10, 0x3c};

write(fd, wrbuf, 2);
sleep(1);
write(fd, rdaddr, 1);
read(fd, &rddata, 1));
printf("rddata: %02x\n", rddata);

close(fd);
return0;
}

上海移远通信技术股份有限公司                                                                                                                    11  / 14

                                                                                                  SC206E 系列 I2C 开发指导

2.  使用 I2C_RDWR 方法：

#include <stdio.h>
#include <sys/ioctl.h>
#include <fcntl.h>
#include <linux/i2c-dev.h>
#include <linux/i2c.h>

#define CHIP_ADDR 0x50

int main(void)
{

int fd =open("/dev/i2c-0", O_RDWR);
if (fd < 0) {

printf("open /dev/i2c-0 failed\n");
return -1;

}

struct i2c_msg msg;
unsigned char rddata;
unsigned char rdaddr[1] = {0x10};
unsigned char wrbuf[2] = {0x10, 0x3c};

struct i2c_rdwr_ioctl_data ioctl_data;
struct i2c_msg msgs[2];
msgs[0].addr= CHIP_ADDR;
msgs[0].len = 2;
msgs[0].buf = wrbuf;
ioctl_data.nmsgs = 1;
ioctl_data.msgs = &msgs[0];
ioctl(fd, I2C_RDWR, &ioctl_data);
usleep(100);
msgs[0].addr= CHIP_ADDR;
msgs[0].len = 1;
msgs[0].buf = rdaddr;
msgs[1].addr = CHIP_ADDR;
msgs[1].flags |= I2C_M_RD;
msgs[1].len = 1;
msgs[1].buf = &rddata;
ioctl_data.nmsgs = 2;
ioctl_data.msgs = msgs;

ioctl(fd, I2C_RDWR, &ioctl_data));
printf("rddata: %02x/n", rddata);

上海移远通信技术股份有限公司                                                                                                                    12 / 14

                                                                                                  SC206E 系列 I2C 开发指导

close(fd);
return0;

}

上海移远通信技术股份有限公司                                                                                                                    13 / 14

                                                                                                  SC206E 系列 I2C 开发指导

5  附录 术语缩写

表 2：术语缩写

缩写

ID

IRQ

英文全称

Identifier

Interrupt Request

中文全称

标识符

中断请求

上海移远通信技术股份有限公司                                                                                                                    14 / 14

