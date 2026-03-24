**N1933 VCU-X 内部（MCU间）通讯协议**

1. **系统框架**

最新内容见链接，如有更新，也请同步至[N1933 VCU-X软件方案设计说明 > 画板](https://fjdynamics.feishu.cn/docx/S37bdm5OMof35lxK4t8cwPBEnAf?openbrd=1&doc_app_id=501&blockId=OmuYd4RL8o7d0gxDfUScqfkMnwc&blockType=whiteboard&blockToken=X6JCwBKZvhicQubDzIncZ83Hnlc#OmuYd4RL8o7d0gxDfUScqfkMnwc)

![](data:image/jpeg;base64...)

2. **概述**

主MCU与从MCU采用UART通讯，每个从MCU承载不同功能，从VCU设计为统一固件，故协议层需做统一解析处理

通讯波特率：2000000，数据位：8bit，无校验，停止位：1bit

所有指令数据采用小端模式，即低字节在前，高字节在后，1 字节对齐。

3. **协议格式**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

4. **指令集**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5. **指令消息(注意序号代表CMD值)**

5.1 **从VCU开机**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.2 **复位从VCU**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

从VCU直接复位，复位后可直上报开机指令作为回复

5.3 **设备类型设置（改用0x0F）**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.4 **设备信息查询（固件版本）**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.5 **设备状态查询 待定**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

待定

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.6 **开关量输入检测查询**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.7 **频率量输入检测查询**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

TODO

方案一：从VCU带时间戳上报

方案二：从VCU计算好频率，主VCU可以设置频率采集窗口

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.8 **模拟量输入检测查询**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.9 **设备异常状态上报 错误枚举待定**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.10 **PWM频率/对齐方式设置**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

|  |
| --- |
| 注： **H桥**/**三相电机**配置时，需要成对出现，按照第一组配置信息来生效，  协议层要求按照数据一致来填入? |

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.11 **PWM占空比设置**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

|  |
| --- |
| 注： **H桥**/**三相电机**配置时，需要成对出现，按照第一组配置信息来生效，  协议层要求按照数据一致来填入? |

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.12 **motor设置**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

MOTO1+\_U/MOTO1\_V ：表示1路Motor，MOTO1+\_U/MOTO1\_V/MOTO1\_W, 或者H桥MOTO1+\_U/MOTO1\_V。

MOTO2+\_U/MOTO2\_V ：表示1路Motor，MOTO2+\_U/MOTO2\_V/MOTO2\_W, 或者H桥MOTO2+\_U/MOTO2\_V。

MOTO1\_W : 表示由MOTO1\_W/MOTO2\_W组成的H桥。

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.13 **PWM电流检测查询**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.14 **485数据透传**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.15 **硬件接口复用设置**

可复用内容详见[N1933 VCU-X 引脚资源分配](https://fjdynamics.feishu.cn/wiki/DwBswzvmiitnCHk3TeOc9JhVnFb?sheet=sOpBA7)

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.16 **PWM输出**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.17 **建立连接**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

**5.18 心跳**

主MCU可以通过心跳报文把从上位机获取的时间戳发送给从MCU。

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.31 **OTA**

详细指令待补充，参照原有1904指令集

**启动升级**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

**发送分片和响应**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

**上报升级结果和响应**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

**发送升级文件信息和响应**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.128 **应答指令（表示不支持相关指令）**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

5.192 **从VCU NV flash读写**

用于不常写的重要配置指令。

TODO 页大小定义为256，方案待输出

![](data:image/png;base64...)

**点击图片可查看完整电子表格**

![](data:image/png;base64...)

**点击图片可查看完整电子表格**