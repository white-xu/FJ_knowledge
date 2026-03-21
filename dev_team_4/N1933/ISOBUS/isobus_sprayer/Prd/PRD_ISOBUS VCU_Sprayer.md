**N1933\_PRD\_ISOBUS VCU\_Sprayer\_1.0.8**

**修订纪要**

|  |  |  |  |
| --- | --- | --- | --- |
| **版本号** | **更新时间** | **主要变更内容** | **变更人** |
| 1.0 | 2024/03/08 | 1. 文档初作成 | @May.Yang |
| 1.1 | 2024/03/14 | 1. 细化报警掩码内容，增加报警掩码展示策略，硬件故障、无速度源、语言不匹配报警掩码。 | @May.Yang |
| 2.0 | 2024/04/30 | 1. 新增TC-BAS、TC-SC功能 2. 新增ISOBUS VCU的OTA能力 | @May.Yang |
| 3.0 | 2024/06/12 | 1. 新增第三方阀适配的功能 | @May.Yang |
| 3.1 | 2024/07/12 | 1. 修改调压比例阀调节精度 | @May.Yang |
| 3.2 | 2024/07/16 | 1. 放开LC集成阀的压力计类型选择 2. 切换目标速率1和2，更新VT窗口中的剩余可喷洒面积（通过点击加减号变更目标速率，也需要更新该值） | @May.Yang |
| 4.0 | 2024/10/11 | 1. TC-GEO和SC支持开启和关闭 2. 支持搭建工作臂为功能元素&带区段&带料箱&带一个速率控制器的DDOP 3. 支持搭建工作臂为设备元素&不带区段&不带料箱&带一个速率控制器的DDOP | @Andrew.Peng |
| 5.0 | 2024/11/5 | 1. 支持AUX-N的开启和关闭 2. AUX-N支持与VT通信并上传辅助控制功能对象池 3. AUX-N支持监控辅助输入消息 | @Andrew.Peng |
| 5.1 | 2024/11/12 | 1. ISOBUS激活专用版本需要支持2.2.0.0的DTU 2. 增加功能激活时的成功和失败提示 | @Andrew.Peng |
| 6.0 | 2025/2/8 | 1. 支持SVEA品牌 2. 软键掩码动态适配 3. 支持J1939 GPS速度源 | @Andrew.Peng |
| 6.1 | 2025/3/4 | 1. 明确ISO Name中制造商代码和身份编码内容 2. 根据SN号区分展示品牌标识 | @May.Yang |
| 6.2 | 2025/6/1 | 1. 新增主阀控制逻辑 2. 新增自动关闭主阀控制逻辑 | @Wells.Yuan |
| 6.3 | 2025/7/1 | 1. 新增Amazone阀体适配 2. 新增多款小语种 | @Wells.Yuan |
| 7.0 | 2025/8/1 | 1. 新增果园植保机适配 2. 新增模拟器模式 | @Wells.Yuan |
| 8.0 | 2025/11/27  (日本专项) | |  | | --- | | [N1933\_PRD\_ISOBUS VCU\_Sprayer\_1.0.x](https://fjdynamics.feishu.cn/docx/DPrudwuk6ohEVYxFEXScYUq0nAg#share-RBmqdKSzxou6v9xCpZ3cMbDInQf) |  1. 伸缩机具适配 2. 去除半自动模式 3. 调整区段以及总阀控制逻辑 4. 加入日语适配 5. 调整剩余工作面积为剩余工作距离 | @Wells.Yuan |
| 8.1 | 2025/12/22 | 1. 合入半自动模式的隐藏以及总阀的控制逻辑 2. 新增主阀控制延迟时间，确保主阀安全 | @Wells.Yuan |
| 8.2 | 2026/1/18 | 1. 新增一键满箱功能 2. 新增阀体电气类型设置 3. 修复推荐喷洒计算 4. 电压型压力计的量程范围改到0-10V（原来是0-5V） | @Wells.Yuan |

**评审记录**

**会议结论：**

**03.11第一次评审会后To-Do List：**

|  |  |  |
| --- | --- | --- |
| **To-Do List** | **答复** | **备注** |
|  |  |  |

1. **需求概述**

1.1 **需求背景**

为精准农业、工程设备提供一款稳定、可靠、兼容、可拓展、易用的通用控制器，扩大VCU产品市场辐射范围、简化开发成本。

参考竞品：RAVEN RCM，Trimble FieldIQ

1.2 **名词释义**

VT：[ISO 11783-6-2018.pdf](https://fjdynamics.feishu.cn/file/OR9bbIMMVopmyQx8q8Bc4r9xnWd) [GB∕T 35381.6-2020 第6部分：虚拟终端（VT）.pdf](https://fjdynamics.feishu.cn/file/boxcnhGiaxITbyiA2qmZOoaJKMf)

TC：[ISO 11783-10-2015.pdf](https://fjdynamics.feishu.cn/file/boxcnPkpEhRtJYxKCliGsOFGYMc) [GB∕T 35381.10-2020 农林拖拉机和机械 串行控制和通信数据网络 第10部分：任务控制器和管理信息系统的数据交换.pdf](https://fjdynamics.feishu.cn/file/boxcn2qtxkutp4HxRpKaScYQPRe)

|  |  |
| --- | --- |
| **术语 / 缩略词** | **说明** |
| ISOBUS | ISOBUS (ISO 11783) is a standardised communication protocol used in agriculture and forestry machinery. The main purpose is to enable plug & play integration between vehicles (e.g. tractors) and implements (e.g. sprayers) across manufacturers. |
| Universal Terminal (UT): | The UT was the first functionality focused on by the AEF. It was developed to avoid display crowding in cab as the number of ISOBUS implements in the fields has grown every year.  UT allows operation of any ISOBUS implement with just one display, no matter if the display was made by a tractor manufacturer or an implement or component manufacturer. Above the cost savings, a single display in the cab allows great visibility, as well as just one user interface for the operator to learn and keep using throughout the year. |
| Virtual Terminal  (VT) | ISOBUS virtual terminal provides the user interface for interaction with the complete system.The virtual terminal manages multiple ECUs through a common unit. The control actions (undertaken from user end) can be customized at this layer. For instance, the user can give a specific control action from the virtual terminal to the implement. |
| Task Controller Basic (TC-BAS) | TC-BAS describes the recording of the total values that are relevant to the work performed by the tractor and implement in the field. In most cases the implement provides the values. For example, it could be a baler saying how many bales have been dropped in this task, or a triple mower providing the total area of grass that was cut. The information recorded by TC-BAS is in the ISO.XML data format and so can be imported into many different farm management information systems (FMIS) for accurate record keeping. |
| Task Controller Section Control  (TC-SC) | The TC-SC refers to the automatic switching on and off, of sections on the implement, typically a planter, seeder or sprayer based on a geographic position. Typically, this would be when encountering a headland or a location in the field which has already been covered to avoid any overlap. |
| Task Controller Geo-based  (TC-GEO) | The TC-GEO function allows you to record field information based on GPS position, for example what was planted, sprayed or harvested in each part of the field.  As with TC-BAS, this information is recorded in ISO.XML and can be viewed in many different farm management information systems (FMIS) systems. What’s more is that for product application, a prescription map for seed or fertilizer created in the FMIS can be used by TC-GEO to automatically control the application rate of the ISOBUS implement. |
| Auxiliary New  (AUX-N) | An AUX-N is typically either a joystick or a switchbox connected to the ISOBUS via an in-cab connector. It should be considered as a second way of operating the ISOBUS implement.  As you may have guessed, the first way is via the UT. However, the advantage of the AUX-N is that it is a **physical button or switch** which is always there, always available. You don’t need to navigate back and forth in the display software to find the UT and then touch a soft key to activate a feature on the implement.  You might want to switch on or off fence row nozzles on a sprayer, the fan on an air cart, or raise the pickup on the forager wagon as you make a headland turn. Auxiliary controls literally and physically keep the buttons at your fingertips. |
| Basic Tractor ECU (TECU) | The tractor ECU is the tractor‘s “job calculator.” As a gateway, it provides tractor information such as forward speed, or PTO speed, or rear hitch position onto the ISOBUS. In this way, for example, an ISOBUS implement can apply fertilizer depending on the driving speed signal provided by the TECU. |
| Tractor Implement Management  (TIM) | While the communication with the TECU is uni-directional, i.e., the tractor provides certain information on the ISOBUS for the implement to use, TIM features the capability of bi-directional communication. The Tractor-Implement-Management-System (TIM) allows an implement to automatically control specific functions, such as the forward speed or the remote valves of a tractor.  For example, if you are working with a TIM combination of tractor and round baler, once TIM was engaged the baler would be telling the tractor how fast to drive, when to stop, when to operate the remote valve for the wrapping cycle and when to operate the remote valve to open the tail gate and eject the bale. At the end of this cycle, the operator would only need to move the shuttle lever to start the process again.  So, by letting the implement optimize its operation, the overall tractor/implement system can achieve higher levels of productivity with less operator fatigue. |
| ISOBUS Shortcut Button  (ISB) | ISB can be used to deactivate functions of an implement that were activated by an ISOBUS display. This can be helpful when the operator has navigated away from the UT page in the display (to monitor another tractor operation). The implement manufacturer defines which functions can be deactivated by the ISB. |

喷洒相关知识：https://sprayers101.com/

1.3 **VCU硬件配置**

|  |  |
| --- | --- |
| * 【短期方案】在精准喷洒7+7（FJTK1A1）的硬件基础上，更换MCU。此版本适用于使用FJD集成阀的产品配置。 * 【长期方案】多功能版本（参考RAVEN的硬件设计）。此版本适用于需要适配其他品牌集成阀的产品配置。 | ![](data:image/jpeg;base64...) |

|  |  |  |  |
| --- | --- | --- | --- |
| **FJD**  中文品牌：丰疆  英文品牌：FJDynamics  产品线：植保机-FJ02  项目号：N1933  产品型号：D10  成品号：  中文品名：精准喷洒控制模块  英文名称：Precision Spraying Controller  S/N编码说明：FJTK1A123100001ZC   |  | | --- | | 【FJ + TK1（型号）+ A（精准喷洒）+ 1（BOM号，每个项目可以有1-9个BOM）+ 生产年份（2 位）+ 生产月份(1位) + 产品流水号（5 位）+工厂代号ZC（2 位）】 | | **SVEA**  中文品牌：斯维垦  英文品牌：Sveaverken  产品线：植保机-FJ02  项目号：N1933  产品型号：FS100  成品号：料号待新建  中文品名：精准喷洒控制模块  英文名称：Precision Spraying Controller  S/N编码说明：SVEAFS10025200001ZC   |  | | --- | | 【SVEA + FS100（型号）+ 生产年份（2 位）+ 生产月份(1位) + 产品流水号（5 位）+ 工厂代号ZC（2 位）】 | |

1.4 **软件版本**

1.0 VT版：VCU：**1.0.0.x(09)**

2.0 TC-SC版：VCU：**1.0.1.x(09)**

2.1 阀体兼容：VCU：**1.0.2.x(09)**

1.5 **Roadmap**

[通用控制器ideation](https://fjdynamics.feishu.cn/mindnotes/G4i7bKKOcmQfkZnsx8fcawGBnfb#mindmap)

![](data:image/png;base64...)

1.6 **软件功能清单**

|  |  |  |  |  |
| --- | --- | --- | --- | --- |
| **版本** | **模块** | **功能点** | **功能细分** | **优先级** |
| 1.0 VT版 | VT | 主界面 | 数据掩码（data mask）、软键掩码（softkey mask）、告警掩码（alarm mask） | P0 |
| VT | 喷洒设置 | 区段设置、喷头设置、药箱设置、速率设置、控制设置、系统设置 | P0 |
| 2.0 TC版 | TC | 功能激活 |  | P0 |
| TC-BAS | 任务总量、生命总量 | P0 |
| TC-SC | 设备描述符对象池搭建、几何参数设置 | P0 |
| OTA | VCU OTA |  | P0 |
| 2.1 阀体适配 | VT | 多种阀体适配 | 阀体类型选择、调压比例阀设置、区段阀设置、流量计设置、压力计设置 | P0 |
| 3.0 TC-GEO版 | TC | 功能开启 | 支持GEO和SC功能的开启和关闭 | P0 |
| TC | 模型支持 | 支持搭建工作臂为功能元素&带区段&带料箱&带一个速率控制器的DDOP | P0 |
| TC | 模型支持 | 支持搭建工作臂为设备元素&不带区段&不带料箱&带一个速率控制器的DDOP | P1 |
| TC | 模型支持 | 支持搭建工作臂为设备元素&多个区段带速率控制器的DDOP | P2 |
| TC | 模型支持 | 支持搭建无速率控制器的DDOP | P2 |
| 4.0 | AUX | 功能开启 | 支持开启和关闭AUX-N功能 | P0 |
| AUX | 通信支持 | 支持向VT传输辅助控制功能对象池以及监控辅助输入的状态 | P0 |

2. **1.0.0 详细需求**

![](data:image/png;base64...)

2.1 **协议要求**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 界面比例、字体、图块、颜色等设计要素符合ISO1783-6中规定的VT设计要求[**ISO 11783-6-2018.pdf**](https://fjdynamics.feishu.cn/file/VbQIbdTE2oCVKxx9R6Kcjnl3n4g) |  |
| **层级入口** |  |  |
| **流程图** |  |  |
| **需求说明** | **版本要求**  VT版本：VT2(UT1)，VT3(UT2)  **VT界面尺寸**  data mask：**480 x 480** 像素  softkey mask：160 x 480 像素  softkey：80 x 80 像素  **VT语言**  VT对象池中需包含~~中文~~、~~英文、法语~~、~~土耳其语~~、~~俄语~~、~~西班牙语、葡萄牙语~~  接FJD终端时，需要展示中文、土耳其语、俄语界面。  \***该版本先开发英文界面。**  VT语言优先使用与终端系统相同的语言，若终端系统使用的语言VT不支持，则使用英文。 | ![](data:image/png;base64...) |
|  | **UI设计要求**  [ISOBUS VT UI界面相关协议及规则](https://fjdynamics.feishu.cn/docx/EEO9dBVljoThWcxtkRhcsPm8n3e) |  |

2.2 **主界面**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 常显的用于展示喷洒状态的主界面 |  |
| **层级入口** | 主界面左侧数据掩码 |  |
| **流程图** |  |  |
| **需求说明** | **主界面数据掩码元素**  主界面需要展示4组数据：   1. **喷洒参数区域** 2. 流量：实时流量；目标流量 3. 速率：实时速率；目标速率I、目标速率II 4. 车速：实时车速；目标车速 5. 压力：实时压力；压力区间   该组数据中实时数据如实时流量刷新频率1Hz，此部分数据需要重点展示，在作业过程中也能快速读取参数；目标数据如目标流量仅作数据参考，不需要重点展示。   1. **状态展示区域** 2. 各区段开关状态 3. 水箱信息 4. 剩余液量 5. 剩余液量百分比 6. 剩余可作业面积 7. 喷头型号、颜色 8. 机具宽度   此部分数据的概念与喷雾机实体零部件存在对应关系，可以借助喷雾机模型进行参数展示。区段状态根据VCU返回的各区段的“开”、“关”真实状态实时刷新；水箱信息实时刷新，频率1Hz。   1. **作业数据区域** 2. 喷洒体积（体积） 3. 作业效率（面积/时间） 4. 作业面积（面积） 5. 作业时间（时长）   此部分数据，在开始喷洒作业时开始累加，刷新频率为1Hz，**结束喷洒作业后清零**。  **\*VCU没有时钟硬件，计时不准。**  \*优化方向考虑连接FJD终端时，从FJD终端同步时间。   1. **基础信息区域** 2. 品牌logo/品牌名称（FJDynamics） 3. 当前时间（日期、时间） 4. 启用功能（VT3）   此部分信息为常显基本信息。当前时间的刷新频率为1Hz。   1. **其他** 2. ACK按键   ACK按键为常显清屏按键。 | ![](data:image/jpeg;base64...)  ![](data:image/jpeg;base64...) |
|  | **UI设计建议**   * 数据掩码按喷洒参数区域、状态展示区域、作业数据区域和基础信息区域分区展示。 * 数据项目尽量使用纯色大色块icon替代文字描述，数值需要加大加粗，单位可以使用较小的字号。  |  |  | | --- | --- | | * 压力区间可以不显示数值，而是通过标记当前压力处于压力区间中的位置，展示压力状态是否正常。 | ![](data:image/png;base64...) | | ![](data:image/png;base64...)  ![](data:image/png;base64...)  ![](data:image/png;base64...)   |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) | |

|  |  |  |
| --- | --- | --- |
| **功能说明** | 常显的用于控制喷洒作业的按键组 |  |
| **层级入口** | 主界面右侧软键掩码 |  |
| **流程图** |  |  |
| **需求说明** | |  |  | | --- | --- | | **开始/结束作业**  开始/结束喷洒作业按键。未开始喷洒作业时，仅展示该按键和设置按键。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **设置**  喷洒设置按键，点击进入喷洒设置界面。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **半自动/手动模式**  VCU只支持VT功能时，系统仅支持半自动和手动模式。 | ![](data:image/png;base64...) |  * 半自动：系统自动控制流量，用户手动设置区段开关状态 * 手动：用户手动控制流量和区段开关状态  |  |  | | --- | --- | | **速率切换**  速率切换按键用于在目标速率I和II中进行快速切换。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **总阀开关**  总阀开关用于开启/关闭总阀。   * 手动模式下：总阀开关仅由用户手动控制 * 半自动模式下：车速高于停喷车速时，总阀自动打开，此时若手动关闭总阀，当车速再次由低于停喷车速变化为高于停喷车速时，总阀再次自动打开；低于停喷车速5min后，系统自动关闭总阀，此时若手动关闭总阀，当车速再次由低于停喷车速变化为高于停喷车速时，总阀再次自动打开。当存在打开的区段时，系统自动打开总阀，此时若手动关闭总阀，区段阀仍保持打开。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **一键开关**  一键开关按钮用于一键打开或关闭区段。   * 一键打开：当存在未打开的区段时，此时执行一键打开策略 * 一键关闭：当所有区段均开启时，此时执行一键关闭策略 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **开启区段**  每次点击开启区段按键，系统按由左到右的顺序，依次打开未开启的区段。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **关闭区段**  每次点击关闭区段按键，系统按由右到左的顺序，依次关闭开启的区段。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **恢复目标速率**  将当前应用的目标速率I或II恢复至手动调节前的初始值。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **目标速率+**  按喷洒设置的速率设置中设定的增量，增加目标速率值。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **目标速率-**  按喷洒设置的速率设置中设定的增量，减少目标速率值。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **导航按键**  目前仅用于层级较深的界面的返回操作。 | ![](data:image/png;base64...) | | ![](data:image/jpeg;base64...) |

2.3 **设置**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 用于进行喷雾机参数设置和非常用功能的调试 |  |
| **触发入口** | 主界面设置按键 |  |
| **流程图** |  |  |
| **需求说明** | **喷洒设置**  喷洒设置分为“区段设置（几何参数设置）”、“喷头设置”、“药箱设置”、“速率设置”、“控制设置”、“系统设置”6个部分。开始喷洒作业前需要完成此部分的设置以确保系统应用正确的参数进行喷雾机控制。   * 区段中心点坐标--区段设置 * 液体消耗量--药箱设置 * 喷洒速率--速率设置 | ![](data:image/jpeg;base64...) |
|  | **区段设置（几何参数设置）**  区段设置界面用于明确喷雾机喷杆的构造。通过明确各区段的喷头数量，系统可以自动计算区段宽度并根据区段宽度明确各区段的中心点坐标。  通过右侧软键可以增加/减少区段数量，点击区段可编辑当前区段对应的喷头数量。当前版本最多支持**7个区段**。默认设定为7个区段，每个区段7个喷头。每个区段可设置的喷头数量区间为**[1，20]**。   * **喷头间距**：喷杆上安装的相邻两个喷头的统一间距。   单位：英寸（英制/美制）或厘米（公制），默认值为50.0cm/20.0inch。输入范围为：10.0~200.0cm或4.0~80.0inch。支持小数点后1位。   * **总作业宽度**：所有区段宽度总和。   单位：英尺+英寸（英制/美制）或米（公制）。支持小数点后3位。   * **总喷头数量**：所有区段喷头数量总和。 * **喷杆推荐高度**：系统根据参数关系自动计算的推荐喷头高度（=喷头间距 x cot55°），区间上下限分别为100%重叠率下喷杆最佳高度\*80%和喷杆最佳高度\*120%。   单位：英寸（英制/美制）或厘米（公制）。支持小数点后1位。 | ![](data:image/jpeg;base64...)  ![](data:image/png;base64...) |
|  | **喷头设置**  喷头设置界面用于帮助用户选择适合作业要求的喷头。  **喷头型号**  可选范围： 01，015，02，025，03，035，04，05，06，08，10，15，20  **推荐喷头**  通过输入作业参数，计算出适用的喷头型号。   1. **喷头类型**：当前版本仅可设置为传统喷头。 2. **喷头间距**：默认值与区段设置中数值相同。数值区间、精度：10.0~200.0cm（公制）或 4.0~80.0inch（英制/美制）。 3. **目标速率**：默认值与速率设置中的目标速率I相同。数值区间、精度：[0.0, 6553.5]；单位跟随系统单位。 4. **液体密度**：默认值与速率设置中的密度相同。数值区间、精度：[0.80, 1.2]；单位：kg/L。 5. **目标车速**：默认值与控制设置中的目标车速相同。数值区间、精度：[0.1-99.9]；单位跟随系统单位设置。 6. **工作压力**：默认值40psi（根据实际应用的压力单位换算）。数值区间与系统设置中的压力区间一致；单位单位跟随系统单位设置。   **\*适用喷头型号计算**：见右侧公式  **\*实际工作压力值**（可能与预设的目标工作压力有一定偏差），计算公式为：  ① 单个喷头流量 = 目标速率 X 目标车速 X 喷头间距（喷头流量最终需换算为gpm单位）  ② 单个喷头流量（gpm）= 喷头型号对应的流量值（gpm） X 根号下（工作压力/40ρ）  在②中代入①中计算出的喷头流量，计算得出以该喷头型号作业所需的实际工作压力值，单位为psi。需要根据系统设置的压力单位进行换算。 | ![](data:image/jpeg;base64...)  ![](data:image/jpeg;base64...)  ![](data:image/png;base64...) |
|  | **药箱设置**  药箱设置分为2个板块，药箱设置和喷洒作业参考信息。  **药箱设置**   1. 满桶容量 Full tank：水箱容量。默认值为500.0。输入范围为 1-6553.5。单位跟随系统单位设置。 2. 剩余液量 Balance：默认值为500.0。输入范围为 1.0-6553.5，不可大于满桶容量。单位跟随系统单位设置。 3. 余量预警 Alert：默认选择百分比方式，默认值为20%。还可选择体系模式，默认值为满桶容量的20%，单位跟随系统单位设置。   **喷洒作业参考信息**  此部分信息均为系统自动计算，单位跟随系统单位设置。   1. **最大流量**：当前应用的喷头型号可支持的最大流量。   最大流量 = 喷头型号（gpm）x 喷头数量   1. **最大目标用量** ：根据当前应用的喷头型号、目标车速、喷头间距可支持的最大目标用量，建议物料中设置的目标物料不高于该值。   最大目标用量 = 喷头流量 / （目标车速 x 喷头间距）  其中喷头流量为80psi下的流量值。   1. **最大可喷洒面积**：在药箱满桶时，应用当前目标用量可支持喷洒的最大面积。   最大可喷洒面积 = 满桶容量 / 目标速率   1. **当前可喷洒面积**：在当前药量余量下，应用当前目标用量可支持喷洒的面积。   当前可喷洒面积 = 当前剩余液量 / 目标速率 | ![](data:image/jpeg;base64...)  ![](data:image/png;base64...) |
|  | **速率设置**  速率设置界面包含当前应用的农药/肥料的信息和施用要求。  **速率单位**：以下速率相关项目的单位均根据系统选择的体积和面积单位自动生成  **目标速率I**：设置施用物料时所需的速率。默认值为100.0，输入范围为：[0.0, 6553.5]。  **目标速率II**：作业过程中快速切换的第二目标速率。默认值为200.0，输入范围为：[0.0, 6553.5]。  **速率区间**：每次手动调整速率时目标速率的步进变化。默认值为 (0.0, 300.0)，输入范围为：[0.00, 目标速率值I&II中的较小值]~[目标速率值I&II中的较大值, 6553.5]。  **速率增量**：目标速率的可调区间。   * 默认值为20.0，输入范围为：[0.00, 6553.5]。 * 默认值为10%，输入范围为：[0%, 100%]。   **液体密度**：液体密度。默认值为1.0，输入范围为：[0.8, 1.2]，单位为固定的kg/L。 | ![](data:image/jpeg;base64...) |
|  | **控制设置**  当VCU仅支持手动和半自动功能时，控制设置仅包含自动流量控制需要使用的停喷车速。  **目标车速**：用于计算目标流量和喷头型号。  默认值3.6km/h（跟随单位变化）。输入范围 [0.1, 99.9]km/h。单位跟随系统单位设置。  **最小作业车速/停喷车速**  半自动模式下，车速高于停喷车速时，总阀自动打开，此时若手动关闭总阀，当车速再次由低于停喷车速变化为高于停喷车速时，总阀再次自动打开；低于停喷车速5min后，系统自动关闭总阀，此时若手动关闭总阀，当车速再次由低于停喷车速变化为高于停喷车速时，总阀再次自动打开。  默认值1.0km/h（跟随单位变化）。输入范围[0.0, 1.0]km/h。单位跟随系统单位设置。 | ![](data:image/jpeg;base64...) |
|  | **系统设置**  系统设置分为“设备状态”、“流量计”、“压力计”、“速度源”、“水路校验”、“单位”、“版本信息”、“其他”8个部分。 | ![](data:image/jpeg;base64...) |
|  | **系统设置--设备状态**  设备状态展示了当前连接的VCU的电压、温度、接口参数（压力计、流量计）、SN、硬件版本、固件版本。  ![](data:image/png;base64...) | ![](data:image/jpeg;base64...) |
|  | **系统设置--流量计**  该界面用于设置流量K系数，数值范围 [0.0, 6553.5]。  使用力成集成阀时，初始流量计系数为 120.9，对应的流量计规格为120.9次脉冲/升。 | ![](data:image/jpeg;base64...) |
|  | **系统设置--压力计**  该界面用于设置压力的正常值区间，超出该区间时，将通过报警掩码提示用户。  压力下限可设置区间为 0.01~0.15 MPa，上限可设置区间为 0.80~1.80 MPa。 | ![](data:image/jpeg;base64...) |
|  | **系统设置--速度源**  该界面用于设置系统使用的速度信号来源。目前可以使用GPS J1939/SAE J1939中定义的两种：   1. 地轮车速（65096 Wheel-based Speed and Distance，1862 Wheel-based machine speed） 2. 地面车速（65097 Ground-based Speed and Distance，1859 Ground-based machine speed） | ![](data:image/jpeg;base64...) |
|  | **系统设置--水路校验**  水路校验用于对水路连接顺序和出水状态进行校验。  界面展示区段状态，软键掩码区域增加一个软键用于开启/关闭全局校验，和一个软键用于开启/关闭区段校验。   * 全局校验：检验时所有区段同时打开，用来检查是否因连接不当导致部分区段出水异常。 * 区段校验：检验时所有区段依次打开，用来检查是否因连接不当导致部分区段出水顺序错乱。每个区段打开5s后关闭，循环进行。 | ![](data:image/jpeg;base64...) |
|  | **系统设置--单位**  根据VT连接的操作系统的系统设置自动同步单位的公、英、美制要求。当单个单位系统内存在多个单位选项时，用户通过下拉选框自行选择最终应用的单位。**默认使用公制单位。**   |  |  | | --- | --- | | **单位公英美制** | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **距离单位**  公制：km  英制&美制：mi | ![](data:image/png;base64...) |   **速度单位**  公制：km/h  英制&美制：mph  **喷头间距单位**  公制：cm  英制&美制：in  **作业宽度几何参数&单位**  公制：m  英制&美制：ft   |  |  | | --- | --- | | **面积单位**  公制：ha  英制&美制：ac | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **重量单位**  当前版本不包含单独设置的重量单位。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **温度单位**  公制：摄氏温度  英制&美制：华氏温度 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **压力单位**  公制：mpa  英制&美制：bar | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **液体体积**  公制：L  英制：gal  美制：gal | ![](data:image/png;base64...)  注意区分英制和美制的换算系数不同 |   速度：速度源传输使用m/s，界面显示使用用户手动设定的km/h或mph。 | ![](data:image/jpeg;base64...) |
|  | **系统设置--版本信息**  该界面展示ISOBUS VCU的各项版本信息。   * 系统名称：丰疆精准喷洒系统（FJDynamics Precision Spray System） * VT/UT版本（ISOBUS AEF认证标） * ~~TC版本（TC各项子功能版本）~~ * SN号 * 硬件版本 * 软件版本 | ![](data:image/jpeg;base64...) |
|  | **系统设置--其他**  该界面用于进行其他系统设置，如调节亮度、音量。  如果启用告警音，需要继续勾选是否启用超压报警音和物料用尽报警音。 | ![](data:image/jpeg;base64...) |

2.4 **报警掩码**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 作业过程中将安全隐患或影响作业性能的错误以明确的告警展示出来 |  |
| **触发入口** | 自动弹窗 |  |
| **流程图** |  |  |
| **需求说明** | **报警掩码展示策略**  报警掩码展示层级需要结合报警掩码的优先级和触发时间。~~优先级高的报警将展示在上层；~~同优先级的报警掩码将按触发时间先后顺序展示，后触发的报警掩码将展示在上层。多层报警掩码同时存在时，每点击ACK按键一次仅可清除一层报警掩码。   * 优先级 * 硬件故障+超压警报（高） * 语言不匹配（高） * 无速度信号（中） * 物料用尽（低） * 时间 |  |
|  | **超压警报**  当系统持续处于超压状态超过10s时，进行弹窗式超压警报。该警报可以通过ACK键清除，清除后通过VT窗口中的报警⚠图标进行告警提示。解除超压状态后，再次进入长时间超压状态，再次出现警报弹窗。  当系统短暂处于超压、短暂处于欠压或持续处于欠压状态时，通过VT窗口中的报警⚠图标进行告警提示。 | ![](data:image/jpeg;base64...) |
|  | **硬件故障**  当VCU电压过高、电压过低或温度过高时，进行弹窗式警报。以上故障与超压同时存在时，使用同一报警掩码展示。 |  |
|  | **物料用尽警报**  当水箱剩余液量变为0时，进行弹窗式警报。该警报可以通过ACK键清除，清除后通过VT窗口中的报警⚠图标进行告警提示，水箱液量保持为0。  水箱液量低于余量预警值时，水箱需要有颜色变化等报警提示。 | ![](data:image/jpeg;base64...) |
|  | **无速度信号**  若无法从CAN总线上读取速度信号，则进行弹窗警告无速度源“No Speed Signal”。  再次获取速度源后，弹窗警告消失。若通过ACK键清除，清除后通过VT窗口中的报警⚠图标进行告警提示。  若进行半自动喷洒作业时无法获取速度源，以最后一次车速信息进行流量控制5s，5s之后将半自动模式切换为手动模式。 | ![](data:image/png;base64...) |
|  | **语言不匹配**  若终端系统使用的语言不在VT可用语言列表内，则进行弹窗警告语言不支持“Language not supported”。在终端系统中将语言切换为VT支持的语言后，弹窗警告消失，VT使用终端系统选中的语言进行展示。若通过ACK键清除，清除后VT使用默认语言（英语）进行展示。 | ![](data:image/png;base64...) |

3. **1.0.1 详细需求**

![](data:image/png;base64...)

3.1 **TC功能激活**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 激活ISOBUS VCU的TC-Client功能。 |  |
| **层级入口** | 设置--系统设置--功能许可（License） |  |
| **流程图** | 1. 进入功能许可界面，输入TC激活码 2. 激活码校验 3. 校验成功后，TC功能可勾选。校验失败，报警掩码提示激活码错误 |  |
| **需求说明** | 设置--系统设置增加“功能许可（License）”模块。  **TC功能激活（P1）**  TC功能需要激活才能使用。激活后，TC对应的tickbox才处于可勾选状态。  当前版本TC功能激活后，支持自动区段控制和速率控制，不支持处方图。  **激活码**  24位激活码，区分大小写。  **激活校验**  方式一：联网激活校验，需要连接FJD终端进行功能激活。[ISOBUS VCU付费激活](https://fjdynamics.feishu.cn/sheets/VMy2sn0D0hxXRvttVmncczc5nib?sheet=puNt0M)   * 优点：功能灵活，拓展性强（后期若推出多种付费功能，可以共用一套校验流程）。 * 缺点：后期服务成本较高，用户开通新付费功能时可能需要代理操作。   方式二：VCU内置激活码，一机一码。   * 优点：后期服务成本较低。 * 缺点： * （根据SN进行加密操作生成激活码）有被破解风险； * （烧录VCU固件时内置唯一激活码，并记录SN对应的激活码）前置操作较多，需要上位机维护内置激活码，维护成本由生产承担。   **激活状态**  TC功能激活后，若激活码通过飞书审批获取（存在有效期限），展示剩余可用天数。到期后界面退回未激活状态。 | |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |   ![](data:image/png;base64...)  ![](data:image/png;base64...) |
|  | **TC number（P1）**  TC Number = TC Function Instance + 1  TC Number可修改，防止总线上存在使用同一编号的TC设备。默认使用的TC number为1，可设置范围为[1, 32]。 | 相关内容见ISO11783-10 6.7 Task controller number  The TC Number shall be in the range of 1 to 32, corresponding to Function Instances 0 to 31. The TC may then be referenced as TC Number 1, TC Number 2, etc. |
|  | **TC启用icon**  TC启用后，VT主界面状态栏/标题栏出现TC启用icon。  TC启用后，License界面的TC下方出现显示为已启用的区段控制和速率控制icon。 | ![](data:image/png;base64...)  ![](data:image/jpeg;base64...) |
| **UI设计** | 该部分在设置--系统设置中增加“功能许可（License）”模块，包含：   1. TC勾选入口（包含区段控制和速率控制的启用状态） 2. TC激活码输入框 3. TC编号输入框 |  |

3.2 **TC-BAS**

|  |  |  |
| --- | --- | --- |
| **功能说明** | TC-BAS功能相关的总量上报 |  |
| **层级入口** | 设置--系统设置--任务  设置--系统设置--版本信息 |  |
| **流程图** | **TC-CORE**   1. 启用VCU的TC功能，VCU完成地址声明 2. 6s内终端下发TC任务消息 3. VCU请求终端TC版本，TC返回消息 4. VCU请求结构标签消息，TC返回消息 5. VCU请求本地标签消息，TC返回消息 6. VCU请求发送对象池 7. VCU发送TP.CM\_RTS（传输协议连接模式请求发送）消息，终端返回CTS（传输协议连接模式清除发送）消息 8. VCU根据[ISO11783-3](https://fjdynamics.feishu.cn/file/boxcn1aF8HpnqPcZbZa827xjSEf)中定义的传输协议传输DDOP（设备描述符对象池） 9. 终端发送确认结束消息   **TC-BAS**   1. VCU发送并激活设备描述符对象池DDOP 2. 完成VCU的设置，终端开始任务，一段时间后终端请求任务总量数据，VCU上报数据。 | [AEF Protocol.7z.dlpsw](https://fjdynamics.feishu.cn/file/Vtxqb70tEo1jeSx3gfwcxBFJnZb)  TC-BAS认证需要满足两个测试用例：   1. AEF CT Protocol ISO11783 Part 10 TC-CORE Client 20180412.xlsx 2. AEF CT Protocol ISO11783 Part 10 TC-BAS Client 20180712.xlsx |
| **需求说明** | **任务总量**  设置--系统设置增加“任务（Task）”模块。  Task界面目前仅展示当前执行的任务的任务总量，TC Server开启新任务后任务总量清零。关机重启后如TC Server未返回上次存储的任务总量信息，VCU的任务总量清零。  对于 Device Class：6 - Sprayers 的喷雾机，需要统计以下4个任务总量：   |  | | --- | | Required Totals：116,117,119, 80 |   **喷洒量 DDI80**   |  | | --- | | [DDI80 - Application Total Volume as [L]](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=80&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=) |   通过系统设置的流量计参数（脉冲次数/单位体积）和脉冲次数计算得出。上限为4294967295L（16进制的ffffffff）。  使用设备过程数据**DPD**描述喷洒量相关数据。该DPD的属性值为：   * A：DeviceProcessDataObjectId，单个设备内的唯一编号，开发自行定义。 * B：DeviceProcessDataDDI，指定过程数据变量的唯一编号。DDI80对应值为“0050”。 * C：DeviceProcessDataProperty，指定过程数据变量属性的位组合，1=默认设置，2=可设置，4=控制源。此处使用“C=2或开发自行定义”。 * D：DeviceProcessDataTriggerMethods，指定支持的触发方式的位组合，1=时间间隔，2=距离间隔，4=阈值限，8=变更时，16=总数。此处使用“D=16”。 * E：DeviceProcessDataDesignator，DeviceProcessData的标识符。此处使用“E=TOTAL\_VOLUME”。 * F：DeviceValuePresentation()ObjectId，DeviceValuePresentation的对象ID。用于指向引用的**DVP**的A属性。   DVP用于指示该值的偏移量、缩放比例、小数点位数和单位。该DVP的属性值为：   * A：DeviceValuePresentationObjectId，单个设备内的唯一编号。开发自行定义。 * B：Offset，示值偏移量。开发自行定义，通常为0。 * C：Scale，示值比例。开发自行定义。 * D：NumberOfDecimals，小数点位数。开发自行定义。 * E：UnitDesignator，可选单位标识符串。此处使用“E=L”。   **作业面积 DDI116**   |  | | --- | | [DDI116 - Total Area](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=116&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=) |   通过作业里程和处于开启状态的区段的总宽度计算得出。上限为4294967295ha（16进制的ffffffff）。  DPD：   * A=开发自行定义 * B=0074 * C=2或开发自行定义 * D=16 * E=TOTAL\_AREA * F=开发自行定义   DVP：   * A=开发自行定义 * B=开发自行定义 * C=开发自行定义 * D=开发自行定义 * E=ha   **行驶里程 DDI117**   |  | | --- | | [DDI117 - Effective Total Distance](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=117&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=) |   通过车速和工作时间计算得出。上限为4294967295km（16进制的ffffffff）。  DPD：   * A=开发自行定义 * B=0075 * C=2或开发自行定义 * D=16 * E=TOTAL\_DISTANCE * F=开发自行定义   DVP：   * A=开发自行定义 * B=开发自行定义 * C=开发自行定义 * D=开发自行定义 * E=km   **作业时长 DDI119**   |  | | --- | | [DDI119 - Effective Total Time](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=119&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=) |   系统自动统计。上限为4294967295h（16进制的ffffffff）。  DPD：   * A=开发自行定义 * B=0077 * C=2或开发自行定义 * D=16 * E=TOTAL\_TIME * F=开发自行定义   DVP：   * A=开发自行定义 * B=开发自行定义 * C=开发自行定义 * D=开发自行定义 * E=h | |  | | --- | | A task total is controllable by the TC, i.e. when a task is started, the TC can set the value of this total to continue counting from. |   ![](data:image/png;base64...)  ![](data:image/png;base64...)  ![](data:image/png;base64...)  ![](data:image/png;base64...) |
|  | **生命总量（P1）**   |  | | --- | | A lifetime total is not controllable by the TC and can only be requested and stored in the data transfer file set. |   Lifetime Totals部分展示VCU第一次投入使用至今的任务数据累加值，作业过程中自动累加，关机重启后生命总量不清零。   * 总喷洒量：[DDI325 - Lifetime Application Total Volume](https://www.isobus.net/isobus/dDEntity/400) * 总作业面积：[DDI271 - Lifetime Total Area](https://www.isobus.net/isobus/dDEntity/326) * 总行驶里程：[DDI272 - Lifetime Effective Total Distance](https://www.isobus.net/isobus/dDEntity/327) * 总作业时长：[DDI274 - Lifetime Effective Total Time](https://www.isobus.net/isobus/dDEntity/329)   生命总量使用与任务总量不同的DDI上报，对应的设备过程数据**DPD**和**DVP**的属性设定、数值区间与任务总量相同。 | ![](data:image/png;base64...)  ![](data:image/png;base64...)  ![](data:image/png;base64...)  ![](data:image/png;base64...)  ![](data:image/png;base64...) |
|  | **总量数据触发机制（trigger methods）**   |  | | --- | | ISO11783-10 6.8 Data exchange on the network  When the “Task totals active” bit goes from 0 to 1 or from 1 to 0, all measurements that were specified by the requesting CF that is transmitting this Task Controller Status message shall be stopped by the client. The TC may retrigger the measurements by sending specific Process Data Measurement commands or by sending the default data logging trigger. | |  |
| **UI设计** | 1. 该部分在设置--系统设置中增加“任务（Task）”模块，包含：  * 喷洒量、作业面积、行驶里程、作业时长  1. 该部分在设置--系统设置--版本信息界面增加“生命总量（Lifetime Totals）”模块，包含：  * 总喷洒量、总作业面积、总行驶里程、总作业时长 |  |

3.3 **TC-SC**

|  |  |  |
| --- | --- | --- |
| **功能说明** | TC-SC功能相关的参数设置 |  |
| **层级入口** | 设置--几何参数（二级界面） |  |
| **流程图** | 1. VCU请求终端TC版本，TC返回消息并上报可控区段数量 2. （VCU使用告警掩码提示用户修改区段数量） 3. VCU发送并激活设备描述符对象池DDOP，终端记录VCU上报的区段数量 | [AEF Protocol.7z.dlpsw](https://fjdynamics.feishu.cn/file/Vtxqb70tEo1jeSx3gfwcxBFJnZb)  TC-SC认证需要满足一个测试用例：   1. AEF CT Protocol ISO11783 Part 10 TC-SC Client 20190905.xlsx |
| **需求说明** | **设备描述符对象池DDOP构建**   |  | | --- | | [TC DDOP](https://fjdynamics.feishu.cn/docx/GdWIdK6Ifo6jmJxcApDcBLVonoe) |   ![](data:image/png;base64...)  **设备DVC**   1. A=：DeviceId，Device 的唯一标识符。此处使用“A=DVC1或开发自行定义”。 2. B：DeviceDesignator，设备标识符。此处使用“B=ISOBUS\_FJD\_Sprayer”。 3. C：DeviceSoftwareVersion，设备软件版本。此处使用“C=当前软件版本，如1.0.1”。 4. D：ClientNAME，TC client设备NAME。此处使用“D=开发自行定义”。 5. E：DeviceSerialNumber，由客户端表示的设备或机器的特定制造商序列号。此处使用“E=VCU实际SN”。 6. F：DeviceStructureLabel，设备描述符结构标签。此处使用“F=开发自行定义”。 7. G：DeviceLocalizationLabel，设备描述符本地标签。此处使用“G=开发自行定义”。   **设备元素DET**   1. A：DeviceElementId，DeviceElement 的唯一标识符。此处使用“A=DET1或开发自行定义”。 2. B：DeviceElementObjectId，设备描述符内的唯一 ObjectID。此处使用“B=开发自行定义”。 3. C：DeviceElementType，1=设备，2=功能，3=料箱，4=节段，6=连接器。此处根据设备元素实际类型使用对应的编号。 4. D：DeviceElementDesignator，设备元素标识符。此处使用“D=开发自行定义，如DEVICE”。 5. E：DeviceElementNumber，DeviceElement 唯一编号。用于区分同类的设备元素。此处使用“E=开发自行定义”。 6. F：ParentObjectId，父 DeviceElement 或 Device 对象 ID。此处使用“F=开发自行定义”。   **不同设备元素类型引用的DDI**   1. **“设备”类型的设备元素DET-0** 2. Actual Work State：VCU上报的喷雾机的工作状态，00=disabled/off, 01=enabled/on, 10=error, 11=undefined/not。开始喷洒作业后应上报01=enabled/on，结束喷洒作业后应上报00=disabled/off [DDI141 - Actual Work State](https://www.isobus.net/isobus/dDEntity/145) 3. **“连接”类型的设备元素CNN**   DDOP中存在一个CNN，代表连接器   1. Offset X：连接器相对于连接参考点在X方向上的偏移量。可编辑区间为：[-65535, 65535]mm。对应喷雾机几何参数中的**Ci**。 [DDI134 - Device Element Offset X](https://www.isobus.net/isobus/dDEntity/900)  * 【拖挂】连接器前后偏移量**Ci**：连接参考点（拖拉机挂载点）到设备参考点（机具地轮中心点）在X方向上的距离，沿车辆行驶方向为正。默认值为0，可编辑区间为：[-65535, 65535]mm。 * 【后悬挂】连接器前后偏移量**Ci**：不显示，Ci=0。 * 【前悬挂】连接器前后偏移量**Ci**（图中为**Di**）：连接参考点（拖拉机挂载点）到设备参考点（机具前悬挂载点）在X方向上的距离，沿车辆行驶方向为正。默认值为0，可编辑区间为：[-65535, 65535]mm。  1. Offset Y：连接器相对于连接参考点在Y方向上的偏移量。可编辑区间为：[-65535, 65535]mm。对应喷雾机几何参数中的**Ai**。 [DDI135 - Device Element Offset Y](https://www.isobus.net/isobus/dDEntity/137) 2. 【拖挂】连接器左右偏移量**Ai**：连接参考点（拖拉机挂载点）到机具挂载点在Y方向上的距离，沿车辆行驶方向向右为正。默认值为0，可编辑区间为：[-65535, 65535]mm。  * 【后悬】连接器左右偏移量**Ai**：机具连接参考点（机具挂载点）到拖拉机拖挂挂载点在Y方向上的距离，沿车辆行驶方向向右为正。默认值为0，可编辑区间为：[-65535, 65535]mm。 * 【前悬】连接器左右偏移量**Ai**：连接参考点（拖拉机挂载点）到机具挂载点在Y方向上的距离，沿车辆行驶方向向右为正。默认值为0，可编辑区间为：[-65535, 65535]mm。  1. Connector Type：使用设备属性DPT描述连接类型。对应喷雾机几何参数中的连接类型 Connector Type。 [DDI157 - Connector Type](https://www.isobus.net/isobus/dDEntity/767) 2. **“功能”类型的设备元素FUN**   DDOP中仅存在FUN1，代表boom1（该版本仅支持1个工作臂）   1. Actual Work State：VCU上报的工作臂的实际工作状态，由于当前版本仅支持一个工作臂，此状态与DET-0的 Actual Work State 保持一致。 2. Actual Working Width：工作臂实际宽度，为所有区段宽度总和。系统根据喷头数量和喷头间距自动计算。对应喷雾机几何参数中的**Wi**。[DDI67 - Actual Working Width](https://www.isobus.net/isobus/dDEntity/104)  * 总作业宽度**Wi**：自动计算的总作业宽度，仅展示，如图中的7.8f。  1. Section Control State：区段控制状态，分为手动（Bit 0-1: 00 = manual/off）和自动（Bit 0-1: 01 = auto/on）。[DDI160 - Section Control State](https://www.isobus.net/isobus/dDEntity/181) 2. Actual Condensed Work State：从低位到高位统一上报沿车辆行驶方向从左向右的各个区段的实际工作状态。每个区段的开关状态使用2位表示（00 = disabled/off , 01 = enabled/on）。[DDI161 - Actual Condensed Work State (1-16)](https://www.isobus.net/isobus/dDEntity/183) 3. Setpoint Condensed Work State：从低位到高位统一接收TC Server下方的沿车辆行驶方向从左向右的各个区段的设定点工作状态。每个区段的开关状态使用2位表示（00 = disabled/off , 01 = enabled/on）。[DDI290 - Setpoint Condensed Work State (1-16)](https://www.isobus.net/isobus/dDEntity/345) 4. Offset X：工作臂相对于设备参考点在X方向上的偏移量。可编辑区间为：[-65535, 65535]mm。对应喷雾机几何参数中的**Bi**。 [DDI134 - Device Element Offset X](https://www.isobus.net/isobus/dDEntity/900)  * 【拖挂】工作臂前后偏移量**Bi**：设备参考点（机具地轮中心点）到工作臂中心点在X方向上的距离，沿车辆行驶方向为正。默认值为0，可编辑区间为：[-65535, 65535]mm。 * 【后悬挂】工作臂前后偏移量**Bi**：设备参考点（机具挂载点）到工作臂中心点在X方向上的距离，沿车辆行驶方向为正。默认值为0，可编辑区间为：[-65535, 65535]mm。 * 【前悬挂】工作臂前后偏移量**Bi**：设备参考点（机具前悬挂载点）到工作臂中心点在X方向上的距离，沿车辆行驶方向为正。默认值为0，可编辑区间为：[-65535, 65535]mm。  1. ~~Offset Y：工作臂相对于设备参考点在Y方向上的偏移量。可编辑区间为：[-65535, 65535]mm。对应喷雾机几何参数中的Di（仅当连接类型为拖挂时需要用户进行设置，其他连接类型的该参数为0）。~~ [~~DDI135 - Device Element Offset Y~~](https://www.isobus.net/isobus/dDEntity/137) 2. SC Turn On Time：区段打开使用的时间。默认值为700ms。可编辑区间为：[0, 65535]ms。对应喷雾机几何参数中的**T1**。 [DDI205 - SC Setpoint Turn On Time](https://www.isobus.net/isobus/dDEntity/926)  * 区段打开时间**T1**：区段打开使用的时间。默认值为700ms。可编辑区间为：[0, 65535]ms。  1. SC Turn Off Time：区段关闭使用的时间。默认值为700ms。可编辑区间为：[0, 65535]ms。对应喷雾机几何参数中的**T2**。 [DDI206 - SC Setpoint Turn Off Time](https://www.isobus.net/isobus/dDEntity/927)  * 区段关闭时间**T2**：区段关闭使用的时间。默认值为700ms。可编辑区间为：[0, 65535]ms。  1. **“节段”类型的设备元素SCT**   DDOP中存在多个SCT，代表多个区段（该版本最多支持7个区段）   1. Actual Working Width：每个区段的区段宽度。系统根据各区段配置的喷头数量和喷头间距自动计算。对应喷雾机几何参数中的区段宽度。[DDI67 - Actual Working Width](https://www.isobus.net/isobus/dDEntity/104) 2. Offset Y：各区段中心点相对于设备参考点在Y方向上的偏移量。系统根据各区段的宽度自动计算。 [DDI135 - Device Element Offset Y](https://www.isobus.net/isobus/dDEntity/137) 3. **“料箱”类型的设备元素BIN**   DDOP中存在一个BIN，代表一种速率控制器   1. Setpoint Rate：VCU接收TC Server下发的设定点速率值。外部输入的速率值上下限为[0.0, 6553.5]，当外部输入值超出该区间，则使用区间极限值。如无外部输入的速率值，则使用速率设置中的目标速率。[DDI1 - Setpoint Volume Per Area Application Rate as [mm³/m²]](https://www.isobus.net/isobus/dDEntity/14) 2. Actual Rate：实际速率。VCU上报的实际速率值，系统根据实时流量、实时车速和喷头间距自动计算。[DDI2 - Actual Volume Per Area Application Rate as [mm³/m²]](https://www.isobus.net/isobus/dDEntity/109) 3. ~~(Prescription Control State)：处方控制状态，在TC-GEO功能中补充。~~[~~DDI158 - Prescription Control State~~](https://www.isobus.net/isobus/dDEntity/203) 4. Actual Cultural Practice (1)：实际农艺类型。喷雾机使用农艺类型为 3=Crop Protection 作物保护。[DDI179 - Actual Cultural Practice](https://www.isobus.net/isobus/dDEntity/205) | |  | | --- | | A DDOP consists of exactly-one device (DVC) object, at least one device element (DET) object and any number of device process data variable (DPD), device property (DPT) and data value presentation (DVP) objects. The DVC object acts as the root object of the DDOP and provides general attributes of the modelled device such as its NAME. The DET objects have different device element types, such as connector, bin, section and so on, and form a tree hierarchy of the modelled device's components and subsystems. The DPD and DPT objects expose process data variables and properties related to a DET object that are referenced using device object reference (DOR) objects. DVP objects allow defining unit conversions for values of DPD and DPT objects that are presented with 32-bit signed integers. |   ![](data:image/png;base64...)  蓝色部分为可写入的参数，即可接收终端的控制信号  ![](data:image/jpeg;base64...)   |  |  | | --- | --- | | ![](data:image/png;base64...)  拖挂几何参数参考 | ![](data:image/png;base64...)  后悬挂几何参数参考 |   ![](data:image/png;base64...)  前悬挂几何参数参考   |  |  | | --- | --- | | ![](data:image/png;base64...)  拖挂几何参数参考 | ![](data:image/png;base64...)  后悬挂几何参数参考 |   ![](data:image/png;base64...)  前悬挂几何参数参考   |  |  | | --- | --- | | ![](data:image/png;base64...)  拖挂几何参数参考 | ![](data:image/png;base64...)  后悬挂几何参数参考 |   ![](data:image/png;base64...)  前悬挂几何参数参考   |  |  | | --- | --- | | ![](data:image/png;base64...)  拖挂几何参数参考 | ![](data:image/png;base64...)  后悬挂几何参数参考 |   ![](data:image/png;base64...)  前悬挂几何参数参考  ![](data:image/png;base64...)  矫正时间参考 |
|  | **几何参数设置**   |  | | --- | | X方向（箭头1）：车辆中轴线方向，向前为正  Y方向（箭头2）：X轴的垂直方向，向右为正 |  1. 连接类型 Connector Type，可选范围： 2. 拖挂（1 = ISO 6489-3 Tractor drawbar） 3. 后悬挂（3 = ISO 730 Three-point-hitch mounted） 4. 前悬挂（3 = ISO 730 Three-point-hitch mounted）   **拖挂（见图拖挂几何参数参考）**   * 连接器前后偏移量**Ci**：连接参考点（拖拉机挂载点）到设备参考点（机具地轮中心点）在X方向上的距离，沿车辆行驶方向为正。可编辑区间为：[-65535, 65535]mm。 * 连接器左右偏移量**Ai**：连接参考点（拖拉机挂载点）到机具挂载点在Y方向上的距离，沿车辆行驶方向向右为正。可编辑区间为：[-65535, 65535]mm。 * 工作臂前后偏移量**Bi**：设备参考点（机具地轮中心点）到工作臂中心点在X方向上的距离，沿车辆行驶方向为正。可编辑区间为：[-65535, 65535]mm。 * ~~工作臂左右偏移量~~**~~Di~~**~~：设备参考点（机具地轮中心点）到工作臂中心点在Y方向上的距离，沿车辆行驶方向向右为正。可编辑区间为：[-65535, 65535]mm。~~ * 总作业宽度**Wi**：自动计算的总作业宽度，仅展示，如图中的7.8f。   **后悬挂（见图后悬挂几何参数参考）**   * 连接器前后偏移量**Ci**：不显示，Ci=0。 * 连接器左右偏移量**Ai**：机具连接参考点（机具挂载点）到拖拉机拖挂挂载点在Y方向上的距离，沿车辆行驶方向向右为正。可编辑区间为：[-65535, 65535]mm。 * 工作臂前后偏移量**Bi**：设备参考点（机具挂载点）到工作臂中心点在X方向上的距离，沿车辆行驶方向为正。可编辑区间为：[-65535, 65535]mm。 * ~~工作臂左右偏移量~~**~~Di~~**~~：不显示，Di=0。~~ * 总作业宽度**Wi**：自动计算的总作业宽度，仅展示，如图中的7.8f。   **前悬挂（见图前悬挂几何参数参考）**   * 连接器前后偏移量**Ci**（图中为Di）：连接参考点（拖拉机挂载点）到设备参考点（机具前悬挂载点）在X方向上的距离，沿车辆行驶方向为正。可编辑区间为：[-65535, 65535]mm。 * 连接器左右偏移量**Ai**：连接参考点（拖拉机挂载点）到机具挂载点在Y方向上的距离，沿车辆行驶方向向右为正。可编辑区间为：[-65535, 65535]mm。 * 工作臂前后偏移量**Bi**：设备参考点（机具前悬挂载点）到工作臂中心点在X方向上的距离，沿车辆行驶方向为正。可编辑区间为：[-65535, 65535]mm。 * ~~工作臂左右偏移量~~**~~Di~~**~~：设备参考点（机具前悬挂点）到工作臂中心点在Y方向上的距离，沿车辆行驶方向向右为正。可编辑区间为：[-65535, 65535]mm。~~ * 总作业宽度**Wi**：自动计算的总作业宽度，仅展示，如图中的7.8f。   **矫正时间（见图矫正时间参考）**   * 区段打开时间**T1**：区段打开使用的时间。默认值为700ms。可编辑区间为：[0, 65535]ms。 * 区段关闭时间**T2**：区段关闭使用的时间。默认值为700ms。可编辑区间为：[0, 65535]ms。 | ![](data:image/png;base64...)  ![](data:image/png;base64...)  拖挂几何参数参考  ![](data:image/png;base64...)  后悬挂几何参数参考  ![](data:image/png;base64...)  前悬挂几何参数参考  ![](data:image/png;base64...)  矫正时间参考 |
|  | **TC对象池更新**  当VCU的TC对象池中以下参数发生变化时，需要更新TC对象池。通过告警掩码提示客户对象池正在更新。重传结束后自动消失。   1. 悬挂类型 DDI157 Connector Type 2. 连接器偏移量 DDI134 Device Element Offset X，DDI135 Device Element Offset Y 3. 工作臂偏移量 DDI134 Device Element Offset X，DDI135 Device Element Offset Y 4. 区段数量 5. 区段宽度 DDI67 Actual Working Width 6. 区段偏移量 DDI134 Device Element Offset X，DDI135 Device Element Offset Y 7. 区段打开/关闭时间 DDI205 SC Setpoint Turn On Time，DDI206 SC Setpoint Turn Off Time |  |
| **UI设计** | 1. 该部分在设置--几何参数模块中增加二级界面（当TC功能启用后出现向下翻页按钮），包含：  * 悬挂方式选择 * 偏移量设置（根据悬挂方式不同，需要输入的参数也不同） * 延迟补偿设置  1. TC对象池更新的告警掩码界面 | ![](data:image/png;base64...) |

3.4 **VCU OTA**

|  |  |  |
| --- | --- | --- |
| **功能说明** | VCU通过连接导航套件直接进行OTA升级。 |  |
| **层级入口** | 终端APP--通用列表--系统升级 |  |
| **流程图** |  |  |
| **需求说明** | 连接精准喷洒商用版本，进行VCU的OTA升级。  ISOBUS版本的VCU和精准喷洒的VCU使用的MCU不同，该版本VCU进行OTA升级需要与精准喷洒VCU做区分。 |  |
|  | VCU专项APP，包含TC功能激活（ISOBUS功能使用VT界面操作）和VCU的OTA功能（复用版本升级功能）。 |  |

4. **1.0.2 详细需求**

4.1 **多种阀体适配**

![](data:image/png;base64...)

|  |  |  |
| --- | --- | --- |
| **功能说明** | 用于适配多种不同配置的集成阀。  不同阀体的控制参数汇总见 [精准喷洒阀体适配清单表](https://fjdynamics.feishu.cn/sheets/GgRXsyzfihsOlwtQnmqcZSzxnoe) |  |
| **层级入口** | 设置--阀体设置 |  |
| **流程图** | 1. 阀体类型选择 2. 调压比例阀设置 3. 区段阀设置 4. 流量计设置 5. 压力计设置 |  |
| **需求说明** | **功能入口**  阀体配置的入口放在设置的第一项，优先设置。  阀体设置界面需要上下翻页，第一页设置阀体类型、调压比例阀和区段阀，第二页设置流量计和压力计。  阀体设置中修改参数后，需要“确认”后生效。  喷洒作业过程中/流量计校准中/水路校验中时，该入口置灰，不可进入。 | ![](data:image/png;base64...) |
|  | **阀体类型选择**  阀门类型默认选中“LC”，选项及含义如下：  【LC】力成集成阀  【ARAG】ARAG集成阀  【Other】其它集成阀  变更阀体类型后，硬件参数的默认值自动更新，区段设置中的区段数量和喷头数量恢复默认值。 | ![](data:image/png;base64...)  LC阀 默认配置  ![](data:image/png;base64...)  ARAG阀 默认配置  ![](data:image/png;base64...)  其他阀 默认配置  ![](data:image/png;base64...) |
|  | **调压比例阀设置**  **开阀时间**  调压比例阀从全关变为全开需要的时间，该参数由调压比例阀的硬件决定。  【LC】13.0s。阀门类型选择为LC时，开阀时间为13.0s，不可修改。  【ARAG】7.0s / 14.0s。阀门类型选择为ARAG时，开阀时间可下拉选框选择7.0或14.0s。  【其他】阀门类型选择为其他时，默认选择为7.0s，可修改范围为[0.1, 30.0]s。  **调节幅度**  调压比例阀调节幅度为手动模式下，每次点击速率增减按键对应的调压比例阀转动幅度。若调压比例阀的开阀时间为7.0s调压比例阀调节幅度为适中（每次转动开阀时间的1/10），则每次点击速率增减按键，调压比例阀转动700ms。  无论阀门类型选择，默认选项均为“适中”。   * 快速 fast--~~1/5~~ 1/10 * 适中 moderate--~~1/10~~ 1/20 * 精确 precise--~~1/20~~ 1/30 |
|  | **区段阀设置**  **2线/3线**  区段阀可以选择2线或3线连接，其硬件接口不同，VCU可控制的区段阀数量也不同。   * 2-wire，当区段阀是2线接线方式时，一个VCU可以控制7个区段。区段设置中最多可设置7个区段。 * 3-wire，当区段阀是3线接线方式时，一个VCU可以控制15个区段。区段设置中最多可设置15个区段（区段设置和主界面的UI可能需要更新@Bilei.Zheng）。   【LC】2-wire。阀门类型选择为LC时，接线方式为2线，不可修改。  【ARAG】阀门类型选择为ARAG时，默认接线方式为3线，下拉选框选择2线或3线。  【其他】阀门类型选择为其他时，默认接线方式为2线，下拉选框选择2线或3线。  **bypass**   * 2-way：不具备bypass阀的区段阀，控制逻辑不变。 * 3-way (bypass)：对于具备bypass阀门的区段阀，流量计读数仍为向所有区段输送的总流量，但由于存在by-pass，当存在关闭的区段时，部分液体将回流至药箱，因此应按比例将此部分流量剔除后计算喷雾系统的实时流量和液体消耗量。   **区段阀开闭时间**  【LC】区段打开、关闭使用的时间后增加提示“LC--0.70s”  【ARAG】区段打开、关闭使用的时间后增加提示“ARAG--0.60s”  【其他】不做提示。 |
|  | **流量计设置**  将系统设置中的流量计设置入口移到阀体设置中。用户可直接设置流量计参数，范围为[0.1, 999.9]，单位为pulse/L。  【LC】默认值为120.9，可手动修改。  【ARAG】默认值为250.0，可手动修改。  ~~【其他】默认为空，未设置流量计参数时，使用告警掩码进行提示，即使ACK清除后也无法开始喷洒作业。~~ | ![](data:image/png;base64...)  LC阀 默认配置  ![](data:image/png;base64...)  ARAG阀 默认配置  ![](data:image/png;base64...)  其他阀 默认配置  ![](data:image/png;base64...)  压力表 |
|  | **压力计设置**  **压力计类型**  将系统设置中的压力计设置入口移到阀体设置中。压力计为模拟量输入，模拟量输入与量程范围为线性关系。   * 电压型 * 量程输入范围为0-5.0V * 压力范围为0-3.00Mpa * 电流型 * 量程输入范围为0-20.0mA * 压力范围为0-3.00Mpa * 压力表 * 不读取压力计数值，不触发超压警报   【LC】电流型，4.0-20.0mA，0-2.50MPa，不可修改  【ARAG】电流型，默认4.0-20.0mA，0-2.0MPa  ~~【其他】默认为空，未设置压力计参数时，使用告警掩码进行提示，即使ACK清除后也无法开始喷洒作业。~~  **压力限制**  压力计类型为电压型或电流型时，压力限制为压力正常值区间，超出该区间时，将通过报警掩码提示用户。  压力下限可设置区间为 0.01~0.15 MPa，上限可设置区间为 0.80~1.80 MPa。默认值为 0.10~1.20MPa。 |

5. **1.0.3详细需求**

5.1 **TC-GEO需求**

5.1.1 **GEO激活和开启相关需求**

![](data:image/jpeg;base64...)

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】GEO和SC激活相关**   1. BAS功能随SC或者GEO功能激活自动默认开启 2. GEO功能和SC功能激活后，可以选择是否关闭 3. GEO功能激活需要激活码，和SC激活共用一个激活码输入框。 4. 用户可以点击已有激活码的输入框，并且输入新的激活码 5. 输入框显示最后输入的一个生效的激活码。 6. GEO和SC作为独立的功能，剩余激活时间需要分开显示；若永久激活，则不显示激活时间。 7. GEO单独开启时的通信策略 8. ~~不考虑单独开启的业务场景（竞品除了框选的只有GEO，其他的都是支持GEO+SC的）~~ 9. 采用现有的DDOP，终端在GEO单独开启时，机具端忽略终端的精简节段控制状态DDI，根据VT上用户操控节段相关的按键来控制节段的开启和关闭。 10. ~~采用新的DDOP（参考5.1.2.2里的第二个模型），VCU上传没有节段的DDOP给终端，终端根据DDOP来下发对应的速率控制指令（需要终端支持这种DDOP的解析，理解这个应该比较规范）~~ 11. 激活码审批流程创建相关信息：[ISOBUS VCU付费激活](https://fjdynamics.feishu.cn/sheets/VMy2sn0D0hxXRvttVmncczc5nib?sheet=puNt0M) | |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |   ![](data:image/png;base64...)  ![](data:image/png;base64...) |
| **【需求点】GEO和SC都不开启时的主页显示需求**   1. 区段控制相关的软键全部显示（区段+，区段-，区段全部开启/关闭） 2. 速率控制相关的软键全部显示（速率1，速率切换，速率+，速率-，自动/手动模式，总阀开启/关闭） 3. 作业开始/结束和设置软键显示 4. 用户可以点击VT上的区段图标开启/关闭区段 5. 状态栏需要展示VT的图标 | ![](data:image/png;base64...) |
| **【需求点】GEO开启&SC不开启时的主页显示需求**   1. 区段控制相关的软键全部显示（区段+，区段-，区段全部开启/关闭） 2. 速率控制相关的软键全部隐藏（速率1，速率切换，速率+，速率-，自动/手动模式，总阀开启/关闭） 3. 作业开始/结束和设置按键显示 4. 用户可以点击VT上的区段图标开启/关闭区段 5. VT上速率信息中的预设速率二信息隐藏 6. 状态栏需要展示GEO和VT的图标 | ![](data:image/png;base64...) |
| **【需求点】SC开启&GEO不开启的主页显示需求**   1. 区段控制相关的软键全部隐藏（区段+，区段-，区段全部开启/关闭） 2. 速率控制相关的软键全部显示（速率1，速率切换，速率+，速率-，自动/手动模式，总阀开启/关闭） 3. 作业开始/结束和设置按键显示 4. 用户无法点击VT上的区段图标开启/关闭区段 5. 状态栏需要展示SC和VT的图标 | ![](data:image/png;base64...) |
| **【需求点】SC开启&GEO开启的主页显示需求**   1. 区段控制相关的软键全部隐藏（区段+，区段-，区段全部开启/关闭） 2. 速率控制相关的软键全部隐藏（速率1，速率切换，速率+，速率-，自动/手动模式，总阀开启/关闭） 3. 作业开始/结束和设置按键显示 4. 用户无法点击VT上的区段图标开启/关闭区段 5. VT上速率信息中的预设速率二信息隐藏 6. 状态栏需要展示GEO，SC和VT的图标 | ![](data:image/png;base64...) |

5.1.2 **一个速率控制器的设备**

5.1.2.1 **版本消息需求**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】版本消息需求**   1. 版本消息字节4的位3应该置1，字节8的值应为1。 2. 详细见附录B 5.3 | ![](data:image/png;base64...) |

5.1.2.2 **DDOP搭建需求**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】支持搭建工作臂为功能设备元素&带区段&带料箱的DDOP**   1. **DDOP说明：**该设备对象由一个设备类型设备元素对象、一个功能类型设备元素对象、一个连接类型设备元素对象、一个料箱类型设备元素对象、多个区段类型设备元素对象组成。工作臂为功能类型设备元素对象。 2. **设备对象定义**：与TC-SC中相同 3. **设备元素对象定义：**与TC-SC中相同 4. **设备类型设备元素对象** 5. 可读机具的实际工作状态（DDI=141）的过程数据，由于该模型只有一个功能元素作为工作臂，该值与功能元素中的实际工作状态相等。 6. 状态枚举：00=disabled/off, 01=enabled/on, 10=error, 11=undefined/not。 7. 机具由关闭到开启和由开启到关闭时，需要上报当前工作状态 8. 机具支持定时上报一次该过程数据(速率类1HZ，功能类0.5Hz，十分不常用的0.2Hz。**具体由开发根据总线上的通信带宽确定，以下除指定频率的DDI，其余定时上报的DDI使用相同规则**) 9. **连接类型设备元素对象** 10. 可读X偏移（[DDI 134](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=134&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=&yt0=Search) ）和Y偏移（[DDI 135](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=135&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=&yt0=Search)）的过程数据 11. 连接器的位置数据变更时需要上报该过程数据 12. 需要有连接器类型的属性（[DDI 157](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=157&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=&yt0=Search)） 13. 具体规则与TC-SC中相同 14. **功能类型设备元素对象** 15. **可读**X偏移（[DDI 134](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=134&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=&yt0=Search) ）和Y偏移（[DDI 135](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=135&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=&yt0=Search)）的过程数据 16. 工作臂的位置数据变更时需要上报该过程数据 17. 具体规则与TC-SC中相同 18. **可读**工作臂的实际工作状态（[DDI 141](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=141&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=&yt0=SearchDDI=141)）的过程数据 19. 状态枚举：00=disabled/off, 01=enabled/on, 10=error, 11=undefined/not。 20. 工作臂由关闭到开启和由开启到关闭时，需要上报当前工作状态 21. 工作臂支持定时上报一次该过程数据(速率类1HZ，功能类0.5Hz，十分不常用的0.2Hz) 22. **可读**实际工作宽度（[DDI 67](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=67&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=)）、最大工作宽度（[DDI 70](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=70&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=&yt0=Search)）的过程数据 23. 实际工作宽度为激活区段宽度之和，最大工作宽度为工作臂的最大作业宽度 24. 工作臂的该过程数据发生变化时，需要上报过程数据 25. 工作臂支持定时上报一次该过程数据 26. **可读**实际精简工作状态（[DDI 161](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=161&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=&yt0=Search)）的过程数据 27. 实际精简工作状态是为了减小区段工作状态上报通信量而使用的过程数据，占用32位，最大能表示16个区段状态。（大于16个区段时需要用到162、163等，每个DDI代表16个区段） 28. 从低位到高位统一上报沿车辆行驶方向从左向右的各个区段的实际工作状态。 29. 每个区段的开关状态使用2位表示（00 = disabled/off , 01 = enabled/on , 10 = error indicator, 11 = undefined/not installed）。未使用到的区段值为11。 30. 工作臂的该过程数据发生变化时，需要上报该过程数据 31. 工作臂支持定时上报一次当前工作状态 32. **可设定**区段控制状态（[DDI 160](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=160&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=)）的过程数据 33. 状态枚举：00 = manual/off, 01 = auto/on, 10 = error indicator, 11 = undefined/not installed. 34. 工作臂的该过程数据发生变化时，需要上报过程数据 35. **可设定**设定点精简工作状态（[DDI 290](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=290&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=&yt0=Search)） 36. 设定点精简工作状态与实际精简工作状态类型，是为了减少通信量而使用的，占用32位，最大设定16个阶段状态 37. 从低位到高位统一设定沿车辆行驶方向从左向右的各个区段的实际工作状态。 38. 设定枚举值：00 = disable/off, 01 = enable/on, 10 = error indicator, 11 = no change 39. 工作臂的该过程数据发生变化时，需要上报该过程数据 40. **可设定**SC开启时间（[DDI 205](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=205&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=)）和SC关闭时间（[DDI 206](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=206&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=&yt0=Search)） 41. 同TC-SC 42. 工作臂的该过程数据发生变化时，需要上报该过程数据 43. **区段类型设备元素对象** 44. **可读**实际工作宽度（[DDI 67](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=67&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=)）和Y偏移（[DDI 135](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=135&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=)）的过程数据 45. 同TC-SC 46. 区段的该过程数据发生变化时，需要上报该数据 47. **料箱类型设备元素对象（速率控制器抽象到料箱上）** 48. **可读**实际速率的过程数据 49. 当前仅支持喷洒设备的DDI=2（[DDI 2](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=2&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=)） ~~/7~~，2代表速率以体积/面积表示 ~~，7代表速率以质量/面积表示~~ 50. 料箱上的该过程数据需要定时上报（1Hz） 51. 可读元素类型实例（[DDI 178](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=178&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=)）的过程数据 52. 代表同一个工作臂下的料箱序号，由于该模型只有一个料箱，默认为0 53. 料箱上的该过程数据变更时需要上报 54. 可读实际农艺实践（[DDI 179](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=179&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=)）的过程数据 55. 当前仅支持喷洒设备，对应的实际农艺类型值为3。后续支持其他设备时需要扩展该值。 56. 料箱上的该过程数据变更时需要上报 57. 可读物理设定点延时（[DDI 142](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=142&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=)）的过程数据 58. 物理设定点延时是指TC服务器发送设定点速率命令到比率控制器实际变更到设定速率值的时间 59. 设定点延时只能为正值，单位为毫秒，数值范围为0-2147483647 60. 料箱上的该过程数据变更时需要上报 61. 需要在VT上加物理设定点延时修改的选项，数值单位为ms，数值范围为0-60000。 62. 可写设定点速率的过程数据 63. 当前仅支持喷洒设备的DDI=1 ~~/6~~，1代表速率以体积/面积表示  ~~，6代表速率以质量/面积表示~~ 64. 设定点速率与实际速率一一对应 65. 料箱上的该过程数据变更时需要上报 66. 可写处方控制状态（[DDI 158](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=158&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=)）的过程数据 67. 用来同步处方系统的控制状态 68. 过程数据的最低两位有效，其余位置0 69. 状态枚举：00 =manual/off, 01 = auto/on, 10 = error indicator, 11 = undefined/notinstalled 70. 料箱上的该过程数据变更时需要上报 71. 处方控制开启时，需要在状态栏中加上处方控制的图标 | ![](data:image/png;base64...)  ![](data:image/png;base64...)  ![](data:image/png;base64...)  ![](data:image/png;base64...) |
| **【需求点】支持不带区段控制的DDOP（此模型是否能够常开喷洒设备的所有区段来测试？等到具体订单需求）**   1. DDOP说明：该设备对象由一个设备类型设备元素对象和一个连接类型设备元素对象组成。工作臂为设备类型设备元素对象。 2. 设备对象定义与TC-SC中相同 3. 设备元素对象定义与TC-SC中相同 4. **若用户不开启TC-SC，则使用该模型** 5. 设备类型设备元素对象 6. 需要有X偏移（DDI=134）和Y偏移（DDI=135）的属性数据 7. 可读工作臂的实际工作状态（DDI=141）的过程数据 8. 状态枚举：00=disabled/off, 01=enabled/on, 10=error, 11=undefined/not。 9. 工作臂由关闭到开启和由开启到关闭时，需要上报当前工作状态 10. 工作臂支持定时上报一次该过程数据(开发根据通信带宽确定具体上报频率) 11. 可读实际工作宽度（DDI=67）、最大工作宽度（DDI=70）的过程数据 12. 实际工作宽度为激活区段宽度之和，最大工作宽度为工作臂的最大作业宽度 13. 工作臂的该过程数据发生变化时，需要上报过程数据 14. 工作臂支持定时上报该过程数据(开发根据通信带宽确定具体上报频率) 15. 可读实际速率的过程数据 16. 当前仅支持喷洒设备的DDI=2  ~~/7~~，2代表速率以体积/面积表示  ~~，7代表速率以质量/面积表示~~ 17. 工作臂支持定时上报一次该过程数据(开发根据通信带宽确定具体上报频率) 18. 可写设定点速率的过程数据 19. 当前仅支持喷洒设备的DDI=1  ~~/6~~，1代表速率以体积/面积表示~~，6代表速率以质量/面积表示~~ 20. 设定点速率与实际速率一一对应 21. 工作臂上的该过程数据变更时需要上报 22. 可写处方控制状态（DDI=158）的过程数据 23. 用来同步处方系统的控制状态 24. 过程数据的最低两位有效，其余位置0 25. 状态枚举：00 =manual/off, 01 = auto/on, 10 = error indicator, 11 = undefined/notinstalled 26. 工作臂上的该过程数据变更时需要上报 27. 处方控制状态开启时，需要在状态栏加上处方控制的icon 28. 连接类型设备元素对象 29. 需要有X偏移属性（DDI=134）、Y偏移（DDI=135）属性和连接器类型的属性（DDI=157） 30. 具体规则与TC-SC中相同 | ![](data:image/png;base64...) |
| **~~【需求点】支持带区段&工作臂为功能设备元素&不带料箱的设备类型~~**   1. ~~设备可写设定点比率、处方控制状态(DDI 158)、区段控制状态(DDI 160)和设定点精简工作状态(DDI 290)。~~ | ![](data:image/png;base64...) |
| **~~【需求点】支持带区段&工作臂为根设备&不带料箱的设备类型~~**   1. ~~设备可写设定点比率、处方控制状态(DDI 158)、区段控制状态(DDI 160)和设定点精简工作状态(DDI 290)~~ | ![](data:image/png;base64...) |
| **~~【需求点】支持带区段&工作臂为根设备&带料箱的设备类型~~**   1. ~~工作臂可写区段控制状态(DDI 160)、设定点精简工作状态(DDI 290)、SC开启时间、SC关闭时间；料箱可写设定点比率和处方控制状态(DDI 158)。~~ | ![](data:image/png;base64...) |

5.1.3 **无速率控制器的设备（有订单需求再做）**

**无控制通道的设备：**提供实际过程应用数据，例如播种机的传感器数据、收割机的传感器数据。

5.1.3.1 **版本消息需求**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】版本消息需求**   1. 版本消息字节4的位2应该置1 | ![](data:image/png;base64...) |

5.1.3.2 **DDOP搭建需求**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】支持无控制通道的DDOP**   1. DDOP说明：该设备对象由一个设备类型设备元素对象和一个连接类型设备元素对象组成。工作臂为设备类型设备元素对象，无速率控制器。 2. 设备对象定义与TC-SC中相同 3. 设备元素对象定义与TC-SC中相同 4. 设备类型元素对象 5. 需要有X偏移（DDI=134）和Y偏移（DDI=135）的属性数据 6. 可读工作臂的实际工作状态（DDI=141）的过程数据 7. 状态枚举：00=disabled/off, 01=enabled/on, 10=error, 11=undefined/not。 8. 工作臂由关闭到开启和由开启到关闭时，需要上报当前工作状态 9. 工作臂每隔XXs上传一次当前工作状态 10. 可读实际工作宽度（DDI=67）、最大工作宽度（DDI=70）的过程数据 11. 实际工作宽度为激活区段宽度之和，最大工作宽度为工作臂的最大作业宽度 12. 工作臂的该过程数据发生变化时，需要上报过程数据 13. 工作臂每隔XXs上传该过程数据 14. 可读实际速率的过程数据 15. 支持XX设备的DDI=XX 16. 工作臂上支持定时上报一次该过程数据(速率类1HZ，功能类0.5Hz，十分不常用的0.2Hz) 17. 连接类型设备元素对象 18. 需要有X偏移属性（DDI=134）、Y偏移（DDI=135）属性和连接器类型的属性（DDI=157） 19. 具体规则与TC-SC中相同 | ![](data:image/png;base64...) |

5.1.4 **多速率控制器的设备（暂时不做，等PWM喷头验收通过，估计下个版本）**

5.1.4.1 **版本消息需求**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】版本消息需求**   1. 版本消息字节4的位3应该置1，字节8的值应为？？ | ![](data:image/png;base64...) |

5.1.4.2 **DDOP搭建需求**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】支持搭建区段设备元素可控速率的DDOP**   1. DDOP说明：该设备对象由一个设备类型设备元素对象、一个连接类型设备元素对象和多个区段类型设备元素对象组成。工作臂为设备类型设备元素对象，区段类型设备元素对象可以控制速率。 2. 设备对象定义与TC-SC中相同 3. 设备元素对象定义与TC-SC中相同 4. 设备类型设备元素对象 5. 可读机具的实际工作状态（DDI=141）的过程数据 6. 状态枚举：00=disabled/off, 01=enabled/on, 10=error, 11=undefined/not。 7. 机具由关闭到开启和由开启到关闭时，需要上报当前工作状态 8. 机具每隔XXs上传一次当前工作状态 9. 可读X偏移（DDI=134）和Y偏移（DDI=135）的过程数据 10. 工作臂的位置数据变更时需要上报该过程数据 11. 具体规则与TC-SC中相同 12. 可读实际工作宽度（DDI=67）、最大工作宽度（DDI=70）的过程数据 13. 实际工作宽度为激活区段宽度之和，最大工作宽度为工作臂的最大作业宽度 14. 工作臂的该过程数据发生变化时，需要上报过程数据 15. 工作臂每隔XXs上传该过程数据 16. 可读实际精简工作状态（DDI=161）的过程数据 17. 实际精简工作状态是为了减小区段工作状态上报通信量而使用的过程数据，占用32位，最大能表示16个区段状态。 18. 从低位到高位统一上报沿车辆行驶方向从左向右的各个区段的实际工作状态。 19. 每个区段的开关状态使用2位表示（00 = disabled/off , 01 = enabled/on , 10 = error indicator, 11 = undefined/not installed）。未使用到的区段值为11。 20. 工作臂的该过程数据发生变化时，需要上报该过程数据 21. 工作臂每隔XXs上传该过程数据 22. 可读实际速率的过程数据 23. 当前仅支持喷洒设备的DDI=2/7，2代表速率以体积/面积表示，7代表速率以质量/面积表示 24. 工作臂支持定时上报一次该过程数据(速率类1HZ，功能类0.5Hz，十分不常用的0.2Hz) 25. 可写设定点速率的过程数据 26. 当前仅支持喷洒设备的DDI=1/6，1代表速率以体积/面积表示，6代表速率以质量/面积表示 27. 设定点速率与实际速率一一对应 28. 工作臂上的该过程数据变更时需要上报 29. 可设定设定点精简工作状态（DDI=290） 30. 设定点精简工作状态与实际精简工作状态类型，是为了减少通信量而使用的，占用32位，最大设定16个阶段状态 31. 从低位到高位统一设定沿车辆行驶方向从左向右的各个区段的实际工作状态。 32. 设定枚举值：00 = disable/off, 01 = enable/on, 10 = error indicator, 11 = no change 33. 工作臂的该过程数据发生变化时，需要上报该过程数据 34. 可设定区段控制状态（DDI=160）的过程数据 35. 状态枚举：00 = manual/off, 01 = auto/on, 10 = error indicator, 11 = undefined/not installed. 36. 工作臂的该过程数据发生变化时，需要上报过程数据 37. 可写处方控制状态（DDI=158）的过程数据 38. 用来同步处方系统的控制状态 39. 过程数据的最低两位有效，其余位置0 40. 状态枚举：00 =manual/off, 01 = auto/on, 10 = error indicator, 11 = undefined/notinstalled 41. 工作臂上的该过程数据变更时需要上报 42. 连接类型设备元素对象 43. 可读X偏移（DDI=134）和Y偏移（DDI=135）的过程数据 44. 连接器的位置数据变更时需要上报该过程数据 45. 需要有连接器类型的属性（DDI=157） 46. 具体规则与TC-SC中相同 47. 区段类型设备元素对象 48. 可读X偏移DDI=134）和Y偏移（DDI=135）的过程数据 49. 同TC-SC 50. 区段的该过程数据发生变化时，需要上报该数据 51. 可读实际速率的过程数据 52. 当前仅支持喷洒设备的DDI=2/7，2代表速率以体积/面积表示，7代表速率以质量/面积表示 53. 区段上的该过程数据需要每隔1s上报一次 54. 可写设定点速率的过程数据 55. 当前仅支持喷洒设备的DDI=1/6，1代表速率以体积/面积表示，6代表速率以质量/面积表示 56. 设定点速率与实际速率一一对应 57. 区段上的该过程数据变更时需要上报 | ![](data:image/png;base64...) |
| **【需求点】支持~~多比率控制器作为子工作臂的单作业设备类型~~**   1. ~~多比例控制器可写区段控制状态(DDI 160)、设定点精简工作状态(DDI 290)、SC打开时间、SC关闭时间、处方控制状态(DDI 158)、设定点比率。子工作臂可写设定点比率。~~ | ![](data:image/png;base64...) |
| **【需求点】支持~~具有独立的料箱设备元素且工作臂由功能设备元素表示的双作业设备类型~~**   1. ~~工作臂可写区段控制状态(DDI 160)、设定点精简工作状态(DDI 290)、SC开启时间、SC关闭时间；料箱可写设定点比率和处方控制状态(DDI 158)。~~ | ![](data:image/png;base64...) |
| **【需求点】支持~~带有单工作臂和多料箱设备元素的多作业设备类型~~**   1. ~~工作臂可写区段控制状态(DDI 160)、设定点精简工作状态(DDI 290)、SC开启时间、SC关闭时间；料箱可写设定点比率和处方控制状态(DDI 158)。~~ | ![](data:image/png;base64...) |

5.2 **TC-SC补充需求**

|  |  |  |
| --- | --- | --- |
| **认证标签**  在版本信息界面增加ISOBUS认证标签(UT2.0，TC-BAS，TC-SC) | ![](data:image/jpeg;base64...) | ![](data:image/png;base64...) |

|  |  |
| --- | --- |
| **模拟车速**  没有外部速度源输入时，可以在控制设置界面启用“模拟车速”。默认模拟车速为3.6km/h，可设置区间为[0.1, 36.0]km/h。  启用模拟车速后，将根据恒定的模拟车速进行速率控制。  启用模拟车速后，若系统未接收到（正确的）速度源，不触发告警掩码。  主界面车速板块增加特殊icon标注，区分从速度源获取的真实车速和模拟车速。@Bilei.Zheng | ![](data:image/png;base64...)  ![](data:image/png;base64...) |

**开始任务联动**

按照标准协议设计任务总量开始和结束记录的节点。

1. TC功能启用后：

|  |
| --- |
| [ISOBUS TC问题及需求点梳理](https://fjdynamics.feishu.cn/docx/CMXgdTSAjoiAQtxFdM0cuHB8nAh?from=from_copylink)  任务状态控制：  a) 任务启动：（任务状态由0->1）  客户端将其任务总计重置为零。  b) 任务暂停：（任务状态不变，保持为1，记录下此时的总量信息）  TC从所有客户端收集任务总计，所有任务总计保留其值。  c) 任务恢复：（任务状态不变，保持为1，将所有**任务暂停时刻**的任务总量重新下发设置至TC客户端）  d) 任务停止：（任务状态由1->0，**任务总量数据不清0？**，只有在设备重启后，默认值填0）  对客户端的启动事件进行类似处理。任务重新启动后，TC将所有任务总计设置为先前存储的任务总计值，并将这些值作为过程数据变量值发送给所有适当的客户端，客户端从这些值开始计数。（TC负责跟踪先前收集的任务总计。） |

1. TC功能未启用：根据喷洒开始/结束按钮控制任务总量开始和结束记录的节点。任务结束后不继续记录作业数据，但任务总量数据不清零，下次开始喷洒任务时清零。VCU重启后任务总量清零。
2. 单位按照协议来
3. TC开启时间和关闭时间的信息项放到控制设置里

5.3 **10/30补充**

1. 根据项目组的商业策略，GEO单独激活的功能先不做，接口可以先预留。SC和GEO通过一个激活码同时激活就行。
2. 会在飞书审批上做限制，只提供SC&GEO的选择项，给用户的激活码是包含SC和GEO的功能的。
3. 根据目前大多数的业务场景，GEO单独开启的情况暂不考虑。即用户开启GEO的前提是需要开启SC。
4. 用户开启SC，则GEO可以选择开启和关闭。
5. 用户关闭SC，则GEO无法选择开启或者关闭，即选择框置灰。
6. VT和TC中的系统名称改为FJD ATS-C Precision Sprayer

![](data:image/png;base64...)

6. **1.0.4详细需求**

6.1 **通信及版本需求**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】版本需求**   1. 支持AUX-N功能 2. 支持与VT3通信，需要满足控制类型2对象的通信（AEF规范） | ![](data:image/png;base64...) |
| **【需求点】通信需求**   1. 支持向VT传输辅助控制功能对象池，具体控制对象定义见6.2 2. 支持传输首选配置项 3. 首次使用时，首选配置项控制功能指向的控制输入都为空发送给终端 4. 用户在VT更改配置后，VCU需要存储更改后的首选配置项 5. 支持接收辅助配置类型3命令并响应 6. 可以解析辅助输入到辅助功能的分配消息 7. 可以解析辅助输入到辅助功能的删除消息 8. 支持监控辅助输入类型2状态消息和保持消息 | |  |  | | --- | --- | | ![](data:image/png;base64...)  辅助控制通信时序图 | ![](data:image/png;base64...)  辅助功能数据流 | |

6.2 **辅助控制功能对象需求**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】支持按照协议构建辅助功能对象**   1. 辅助功能对象的关键属性描述，具体见右表 2. 对象ID：对象标识符 3. 类型：值为32，表示为辅助功能类型2 4. 功能属性：代表辅助功能的属性，一个字节大小。0-4位代表辅助功能类型，位5代表紧急控制，位6代表配置锁定，位7代表单一配置。 5. 辅助功能对象关键类型ID、类型及描述 6. 0：布尔-自锁开关类型（改变开关状态后保持该状态），可以识别输入状态消息的值1，0为关，1为开。 7. 1：模拟类型，有输入值的范围。 8. 2：布尔-非自锁增量类型（改变开关状态后回到关的位置），可以识别输入状态消息的值1，0为关，1为开，2为保持。 | ![](data:image/png;base64...)  辅助功能类型2对象属性 |
| **【需求点】VCU需要传输的辅助功能对象**   1. **开始/结束**辅助控制对象：功能类型ID为2，紧急控制位为0，配置锁定位为0，单一配置位为1。接收到对应辅助输入状态消息的值1为1或者2时，**该辅助控制对象切换为相反的状态（开始->结束|结束->开始）。** 2. **手动/自动**辅助控制对象：类型ID为2，紧急控制位为0，配置锁定位为0，单一配置位为1。接收到对应辅助输入状态消息的值1为1或者2时，**该辅助控制对象切换为相反的状态（手动->自动|自动->手动）。** 3. **总阀开/关**辅助控制对象：类型ID为2，紧急控制位为0，配置锁定位为0，单一配置位为1。接收到对应辅助输入状态消息的值1为1或者2时，**该辅助控制对象切换为相反的状态（总阀开->总阀关|总阀关->总阀开）。** 4. **区段全开/关**辅助控制对象：类型ID为2，紧急控制位为0，配置锁定位为0，单一配置位为1。接收到对应辅助输入状态消息的值1为1或者2时，**该辅助控制对象切换为相反的状态（存在关闭的区段->开启全部全段|区段全开->区段全关）。** 5. **区段+**辅助控制对象：类型ID为2，紧急控制位为0，配置锁定位为0，单一配置位为1。接收到对应辅助输入状态消息的值1为1或者2时，**该辅助控制对象从左往后依次开关闭的区段。** 6. **区段-**辅助控制对象：类型ID为2，紧急控制位为0，配置锁定位为0，单一配置位为1。接收到对应辅助输入状态消息的值1为1或者2时，**该辅助控制对象从右往左依次关开启的区段。** 7. **速率1/2切换**辅助控制对象：类型ID为2，紧急控制位为0，配置锁定位为0，单一配置位为1。接收到对应辅助输入状态消息的值1为1或者2时，**该辅助控制对象切换为相反的状态（速率1->速率2|速率2->速率1）。** 8. **速率+**辅助控制对象：类型ID为2，紧急控制位为0，配置锁定位为0，单一配置位为1。接收到对应辅助输入状态消息的值1为1或者2时，**该辅助控制对象按速率设置中步进值增加当前选定速率的速率值，到达上限后不再加。** 9. **速率-**辅助控制对象：类型ID为2，紧急控制位为0，配置锁定位为0，单一配置位为1。接收到对应辅助输入状态消息的值1为1或者2时，**该辅助控制对象按速率设置中的步进值减小当前选定速率的速率值，到达下限后不再减。** 10. **速率恢复**辅助控制对象：类型ID为2，紧急控制位为0，配置锁定位为0，单一配置位为1。接收到对应辅助输入状态消息的值1为1或者2时**，该辅助控制对象切换为速率1和速率2的值恢复到初始速率。** | ![](data:image/png;base64...)  竞品的辅助控制对象设计   |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |  |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |   ![](data:image/png;base64...)  https://www.youtube.com/watch?v=gPUPger-cnc |

6.3 **AUX开启和显示需求**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】AUX-N激活需求（当前阶段默认激活）**   1. AUX-N需要激活之后才能开启 2. 激活AUX-N之后默认开启AUX | ![](data:image/png;base64...) |
| **【需求点】AUX-N开启需求**   1. 用户可以选择是否开启AUX-N控制 2. 开启AUX-N控制后，需要在状态栏显示AUX的图标 | |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |  |  |  | | --- | --- | | ![](data:image/png;base64...)  ![](data:image/png;base64...) | ![](data:image/png;base64...) | |

6.4 **VCU功能激活专用版本更新和交互需求**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】基于最新的ISOBUS专项版本开发一个用于VCU功能激活的专用版本**   1. 基于ISOBUS专项最新版本**V24.103.0.130(TI00)**开发 2. 支持通过DTU V2.2.0.0与VCU传输数据 3. 将现有激活专用版本的激活功能和OTA功能移植到新版本中 4. 激活时不区分用户输入激活码的大小写，校验时全部转为大写给到后台 5. 版本号为[24.103.0.130](http://24.103.0.130)(ISOBUS\_VCU\_0) |  |
| **【需求点】添加TC功能激活时的失败和成功提示**   1. 弱网环境下有弱网提示 2. 请求3分钟没有响应时判定为弱网环境 3. 提示语“请求超时，请检查网络环境后再重试” 4. 激活码错误时有错误提示 5. 提示语“激活码错误!” 6. 激活码已被使用时有“已使用”提示 7. 提示语“激活码已使用!” 8. 激活码查询成功时需要有二次确认框，用户确认后激活 | |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |  |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |   ![](data:image/png;base64...) |

7. **1.0.5详细需求（兼容SVEA品牌）**

7.1 **ISO Name**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| 【制造商代码 Manufacturer code】   |  | | --- | | FJD：1390  SVEA：1466 |   【制造商名称 Manufacturer Name】   |  | | --- | | FJD：FJ Dynamics International Limited  SVEA：Sveaverken Svea Agri AB | | ![](data:image/png;base64...)  ![](data:image/png;base64...) |
| 【身份编码 Identity number】  通过SN年月+流水号转换为21bit身份编码（年-4bit，月-4bit，流水号-14bit）。   |  | | --- | | FJD VCU SN：FJTK1A1**23100001**ZC  SVEA VCU SN：SVEAFS100**25200001**ZC | | ![](data:image/png;base64...) |
| 【零件编号 Part Number】   |  | | --- | | FJD VCU SN：FJTK1**A1**23100001ZC  SVEA VCU SN：SVEAFS**100**25200001ZC |   【序列号 Serial Number】   |  | | --- | | FJD VCU SN：FJTK1A1231**00001ZC**  SVEA VCU SN：SVEAFS100252**00001ZC** |   【产品标识码 Product Identification Code】流水号+工厂代码   |  | | --- | | FJD VCU SN：FJTK1A1231**00001ZC**  SVEA VCU SN：SVEAFS100252**00001ZC** |   【产品标识品牌 Product Identification Brand】   |  | | --- | | FJD：FJ Dynamics  SVEA：Sveaverken |   【产品标识型号 Product Identification Model】   |  | | --- | | FJD：D10  SVEA：FS100 | |  |
| 其他组成部分的具体内容见开发定义：  [N1933 VCU-X 上位机（CAN2.0 私有）通讯协议](https://fjdynamics.feishu.cn/docx/Xx4SdOb9PotWYXxuxhkcjW7PnTb#share-Ep6ldPfkQo3evTxawhMcOF92nC2) | ![](data:image/png;base64...) |

7.2 **兼容FJD和SVEA的品牌标识（Logo及文字）**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】根据SN区分展示品牌信息**  根据VCU硬件SN号（可以取其中具有明显品牌定义号段，如FJ或SVEA），展示不同品牌的品牌标识。   |  | | --- | | FJD VCU SN：**FJ**TK1A123100001ZC  SVEA VCU SN：**SVEA**FS10025200001ZC | |  |
| **【需求点】SVEA Logo替换**   1. 使用SVEA VCU时，将系统展示的品牌logo换成SVEA的Logo。 | ![](data:image/png;base64...) |
| **【需求点】系统名称替换**   1. 使用SVEA VCU时，将系统名称更换为SVEA Precision Spraying。 2. 使用FJD VCU时，系统名称为FJD ATS-C Precision Spraying。 | ![](data:image/png;base64...) |

7.3 **支持多速度源**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】支持J1939 GPS 速度源(PGN65256)**  [PGN65256 Vehicle Direction/Speed](https://www.isobus.net/isobus/pGNAndSPN/16067?type=PGN)  165 Compass Bearing （方向）  517 Navigation-Based Vehicle Speed（速度）  583 Pitch（俯仰角）  580 Altitude（高度） | ![](data:image/png;base64...) |

7.4 **支持虚拟软键掩码动态适配**

7.4.1 **术语说明**

|  |  |  |
| --- | --- | --- |
| 术语 | 定义 | 备注 |
| 软键掩码区 | 为软键标签预留显示的区域 | 专门的按钮区 |
| 物理软键 | VT给激活的工作组永久专用的按键 | 按钮区能够显示几个按钮 |
| 虚拟软键 | VT支持的每个激活工作组数据掩码的软键 | 功能按钮 |
| 导航软键 | VT分配在软键中用于导航的物理软键 | 翻页按钮 |

7.4.2 **需求详细**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】根据终端支持虚拟软键数量动态裁剪机具的虚拟软键**   1. 终端支持10个以上的虚拟软键 2. 不裁剪 3. 终端支持10个虚拟软键 4. 裁剪速率重置的按钮 5. 终端支持[8,10)个虚拟软键 6. 裁剪速率重置、区段+、区段-按钮 7. 终端支持[6,8)个虚拟软键 8. 裁剪速率重置、区段+、区段-、速率+、速率-按钮 | |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |  |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) | |
| **~~【需求点】支持根据终端返回的物理软键数量动态展示虚拟软键和导航软键~~**   1. ~~已知和假设条件~~ 2. ~~垂直排列的物理软键键号：从右到左，从上到下依次递增，序号从1开始~~ 3. ~~水平排列的物理软键键号：从上到下，从左到右依次递增，序号从1开始~~ 4. ~~物理软键行列数不可知，排列方向不可知，物理软键数量可知设定为n~~ 5. ~~三代及之前的物理软键数量没有规定，四代及之后的物理软键最少6个~~ 6. ~~FJD VCU D10 各界面虚拟软键数量~~ 7. ~~主页：根据功能配置有区别，不超过10~~ 8. ~~设置：各层级页面不一，不超过5~~ 9. ~~情况1：n >= 10~~ 10. ~~无需导航软键~~ 11. ~~如右图情况1，分别给物理软键编号[1...5]和[n/2+1...n/2+5]处指向我们VCU当前5\*2布局下的虚拟软键，其中n/2向下取整~~ 12. ~~情况2：n < 10 && 页面虚拟软键数 > n~~ 13. ~~物理软键的最后一个作为导航软键~~ 14. ~~如右图情况2，按照从右到左，从上到下的顺序分别给虚拟软键编号，按照n-1一组按顺序分别将虚拟软键指向对应的导航组~~ 15. ~~情况3：n < 10 && 页面虚拟软键数 <= n~~ 16. ~~无需导航软键~~ 17. ~~按照从右到左，从上到下的顺序分别给虚拟软键编号，在物理软键编号处指向对应的虚拟软键~~ | ![](data:image/png;base64...)  ![](data:image/png;base64...)  ![](data:image/png;base64...) |

7.5 **新增自动关闭总阀控制策略**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【背景】目前采取的区段关闭、总阀保持开启的控制方式，会导致系统压力过高，报警频繁并且影响硬件健康度；区段保持开启、总阀关闭的控制方式，存在较高的硬件延迟，因此设计两种控制策略，供用户在不同的场景使用。** |  |
| **【需求点】在控制设置中增加控制策略选择：自动关闭总阀（Auto Close Main Valve）**   1. **默认开启，**用户可以点击帮助按钮查看该模式细节。 2. **普通喷头开启该模式控制策略** 3. **VT手动模式：** 4. 用户自由控制总阀和区段。无控制逻辑。 5. **VT手动切VT半自动：** 6. 如果区段全关，则总阀关闭。 7. 如果有区段打开，高于停喷车速打开总阀，低于停喷车速关闭总阀。 8. **VT半自动模式：** 9. 车速低于停喷车速时VCU只关总阀，不关区段阀；变得高于停喷车速时有区段开启则打开总阀。 10. **一键全关按键：**用户一键全关，将所有区段和总阀同时关闭；用户一键全开，无论低于停喷车速还是高于停喷车速都只开区段。 11. **总阀按键：**用户可以随意关闭总阀；只有当高于停喷车速并且存在打开区段时用户才可以手动开启总阀。 12. **单个区段开关：**用户可以手动关闭单个区段，直到所有区段被关闭后关闭总阀；用户手动打开部分区段时，不会影响到总阀状态。  |  | | --- | | 手动打开部分区段的情况下如果总阀处于关闭状态，用户可以手动打开总阀，或者由低车速变得高于停喷车速后打开总阀。 |  1. **TC-SC模式：** 2. 车速低于停喷车速时VCU只关总阀，不关区段阀；变得高于停喷车速时有区段开启则打开总阀。 3. 区段处于工作区域并且大于停喷车速时，将对应区段和总阀打开；区段处于工作区域但是低于停喷车速时，控制对应区段开关，但是不会打开总阀，如果此时变得大于停喷车速，将总阀打开。 4. **TC-SC模式驶出边界：**最后退出工作区域的区段（一个或者多个），保持当前状态，关闭总阀（会出现少数区段保持开启的情况）。 5. 控制策略不会影响水路校检。 6. **PWM喷头开启该模式控制策略** 7. 全自动模式： 8. 车速低于停喷车速时VCU关闭总阀和喷头；变得高于停喷车速时根据TC控制开启总阀和对应喷头。 9. 驶出工作区域时，依次关闭喷头，所有喷头关闭时，关闭总阀。 10. 控制策略不会影响水路校检。 11. 移除“调压比例阀的维持在0.3MPA"的控制策略 12. **关闭该模式控制策略** 13. VT模式下，区段全关->区段打开的控制过程中，不再是将区段全部打开，而是将区段恢复全关前的状态。例如, 用户从低于停喷车速变得高于停喷车速后，全关的区段不全部打开，而是恢复至关闭前的状态。保存的区段状态不会留到下次任务中。 14. 其余控制策略维持不变   \*控制策略在VT、TC模式中都生效。  [喷洒VCU控制逻辑明细](https://fjdynamics.feishu.cn/wiki/TNbwwqyiViXSvgkXPljckKsMnL3)  [ISOBUS VCU控制逻辑](https://fjdynamics.feishu.cn/wiki/Oaqkw8jrei4Jsxk9MCRcOA6Wnud?sheet=pK7jZJ)  **【需求点】在VT页面中为区段开启+总阀关闭的区段状态增加新的UI显示**   |  |  | | --- | --- | | 1. 区段关闭 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | 1. 区段开启、主阀关闭 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | 1. 区段开启、主阀开启 | ![](data:image/png;base64...) |   \*终端TC界面上区段仍然只有禁用、开启、关闭三个状态。 | ![](data:image/png;base64...)  ![](data:image/png;base64...)  ![](data:image/png;base64...)  区段关闭  ![](data:image/png;base64...)  区段开启、主阀关闭  ![](data:image/png;base64...)  区段开启、主阀开启 |
| \*UI建议：不同状态的区分可以明显一点。 | ![](data:image/png;base64...)  UI参考 |
| **【需求点】两种不同的控制逻辑导致SC延迟不一样，TC—SC下的延迟补偿需要分别设置和保存。**   1. 用户设置的SC延迟补偿值（SC on time/SC off time）和当前的控制策略关联；不同的SC延迟补偿值按控制策略分别保存。切换控制策略，使用该策略下的延迟补偿值。 2. 如果用户没有手动设置过，那么在”自动关闭主阀“模式下SC on time/SC off time使用默认的3.50s延迟。关闭该模式，SC on time/SC off time使用默认的0.70s延迟。 3. 如果用户手动设置过，则使用用户自己设置的值。 4. 开启该控制策略时，SC延迟补偿建议（SC on time/SC off time）也一同更新。该模式下的SC推荐补偿值为3.50s，对于所有的喷头都一样。关闭该模式时，根据喷头类型，使用之前的SC延迟补偿值建议。 5. 物理延迟值（Setpoint time latency）不受影响，无论是推荐值还是实际值都不会随着控制模式改变而改变。 | ![](data:image/png;base64...) |

8. **1.0.6详细需求**

8.1 **Amazone类型阀体适配**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 适配Amazone品牌阀体 |  |
| **触发入口** | 主界面-设置-阀体设置 |  |
| **需求说明** | **在阀体类型中增加Amazone类型阀体，选择该阀体时有以下变动。**   |  | | --- | | Amzone阀体总阀线束连接的是By-pass阀 |  1. 隐藏所有模式下VT中的总阀开关 2. 区段和by-pass控制逻辑: 3. 任意区段阀打开时，By-pass阀关 4. 所有区段阀关，By-pass阀开。 5. ”自动关闭主阀“功能关闭并且置灰不可开启 6. 流量计算： 7. 当全部区段关闭时，实时流量为0，并且不减少剩余药量 8. 有区段开启时，正常展示实时流量以及减少剩余药量 9. 区段全部关闭时，调压比例阀控制压力维持在0.3MPA。 10. 默认2线，可以设置2线/3线 11. 默认不支持By pass，可设置2 way/3 way。 12. 其余默认设置参考：[精准喷洒阀体适配清单表](https://fjdynamics.feishu.cn/sheets/GgRXsyzfihsOlwtQnmqcZSzxnoe) | ![](data:image/png;base64...)  Amazone阀体 |
| **注意** | 1. 该功能合入1.0.6版本中 2. 该版本合入OTA功能，注意测试覆盖 |  |

8.2 **\*国际化**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 增加国际化语言 |  |
| **详细需求** | 新增德语、法语、乌克兰、土耳其、波兰、西语、保加利亚语[ISOBUS VCU VT language](https://fjdynamics.feishu.cn/wiki/K5f1wSRxEieGEgkC7DXcoST0nye) |  |

8.3 **水箱最大容量扩大（需求变更）**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 客户的水箱容量为14000L，目前的6553.5L容量上限不满足使用需求 |  |
| **详细需求** | 水箱的额定容量最大值扩大为99999.9L |  |

8.4 **支持使用质量/面积作为目标速率（需求变更）**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 无水氨通常每英亩施用一磅 |  |
| **触发入口** | 主界面-设置-速率设置 |  |
| **需求说明** | **设置-速率设置**  速度设置界面中增加速率切换，分别以**体积/面积**为单位以及**重量/面积**为单位。默认为**体积/面积为单位。**KG/Ha作为公制单位  当用户切换为**重量/面积**为单位，根据液体密度换算为目标体积量再正常进行控制，同时其他字段的单位也要发生对应的变化，包含：   * 目标速率单位 * 速率增量 * 料箱页面的速率 * 喷嘴页面的速率   流量计的系数以及主界面剩余物料的单位暂不作更改。 | ![](data:image/png;base64...) |

9. **1.0.7详细需求**

9.1 **\*补充与优化**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 有些用户没有安装流量计，没有办法通过流量控制速率； |  |
| **触发入口** | 主界面-设置-传感器设置 |  |
| **需求说明** | **设置-传感器设置**  新增传感器设置页面，包含流量计、压力计、超声波传感器的设置。超声波传感器相关内容，只有机具类型为“Orchard Sprayer”才会出现。  用户可以选择是否有流量计，选项包含“已安装”和“未安装”。默认为已安装。   1. 如果用户既有流量计也有压力计，则正常根据流量计的值调整比例阀，根据压力计读数显示压力值。 2. 如果用户没有流量计 3. 当用户进入到VT半自动模式、TC-SC模式后，通过速率增减按钮手动控制调压比例阀。   【注意】   1. 如果用户没有流量计，则没有办法启用TC-GEO功能（全自动模式），在用户尝试启用时，给予提示。如果用户已经开启了全自动模式，则将其关闭。 2. 如果用户选择没有流量计，则隐藏速率切换和速率重置软键。 | 流量计设置   |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |   无法开启TC-GEO提示  ![](data:image/png;base64...) |
|  | **流量计校准**  **流量计系数**  改为保留三位小数  **校准**  当用户拥有流量计时，增加校准功能。  Consumption  默认为空，取值范围为【5.000，999.0000L】，其余单位自动换算。  校准流程   1. 点击开始按键，将总阀和区段全部打开，同时统计打开时间。 2. 用户点击暂停，将区段全部关闭。点击停止，将区段和总阀全部关闭。 3. 结束后，用户输入消耗的液体体积。出现确认和取消按键。点击确认后，根据读取到的脉冲数计算出新的K coef值。   脉冲值展示  开始校准后额外展示当前的脉冲值。  提示  如果新的K coef值和原来的相差10%以上，进行弹窗提示，并需要二次确认。  **注意：**   1. 作业过程中不允许进入传感器设置等操作页面 2. 退出页面后自动停止流量计标定 | |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |   ![](data:image/png;base64...) |
|  | **压力计设置**  压力计量程  压力计的压力范围由3.00Mpa调整为5.00Pa。   * 电压型 * 量程输入范围为0-5.0V * 压力范围为0-5.00Mpa * 电流型 * 量程输入范围为0-20.0mA * 压力范围为0-5.00Mpa   压力限制  放宽压力下限、上限的输入限制。  压力下限、上限可设置区间为 0.01~5.00 MPa，默认值为 0.10~1.20MPa。 |  |
|  | **控制设置**  **切换主阀控制模式时，更新SC延迟**  用户设置的SC延迟补偿值（SC on time/SC off time）和当前的控制策略关联；不同的SC延迟补偿值按控制策略分别保存。切换控制策略，使用该策略下的延迟补偿值。 | ![](data:image/png;base64...) |
|  | **自动上传任务总量到总线**  任务总量会自动上传，而不是在终端请求时再上报。   |  | | --- | | **Required Totals：116,117,119, 80**  **喷洒量 DDI80**  [DDI80 - Application Total Volume as [L]](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=80&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=)  **作业面积 DDI116**  [DDI116 - Total Area](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=116&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=)  **行驶里程 DDI117**  [DDI117 - Effective Total Distance](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=117&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=)  **作业时长 DDI119**  [DDI119 - Effective Total Time](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=119&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=) | |  |

9.2 **\*Orchard Sprayer和Multi-row Sprayer适配**

9.2.1 **喷洒机具类型介绍**

从左到右依次为Boom Sprayer、Orchard Sprayer、Multi-row Sprayer

![](data:image/jpeg;base64...)

|  |  |
| --- | --- |
| Orchard Sprayer:  ![](data:image/jpeg;base64...) | Multi-row Sprayer:  ![](data:image/jpeg;base64...) |

9.2.2 **果园喷洒机硬件链路图**

![](data:image/jpeg;base64...)

9.2.3 **主界面**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 不同的机具种类有着不同的区段排布，在主界面采用不同的外观显示 |  |
| **触发入口** | 主界面 |  |
| **需求说明** | **Orchard sprayer 果园喷洒机**  将从左到右开启区段和从左到右关闭区段的按钮替换为：   1. 开启/关闭左侧全部区段   点击后将左侧区段全部关闭/开启   1. 开启/关闭右侧全部区段   点击后将右侧区段全部开启/关闭  **Multi-row Sprayer 多行喷洒机**  调整主界面UI，软键功能不变。  **UI建议：** 注意兼容目前的三种区段状态：   1. 主阀开启，区段开启 2. 主阀关闭，区段关闭 3. 主阀关闭，区段开启   **交互建议：**  可以通过点击区段实现开启、关闭 | **果园喷洒机：**  ![](data:image/png;base64...)  **多行喷洒机：**  ![](data:image/png;base64...) |

9.2.4 **设置**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 为新的喷洒机具添加额外的设置内容 |  |
| **触发入口** | 主界面-设置 |  |
| **需求说明** | **区段设置（几何参数设置）**  **Orchard Sprayer**  区段设置界面用于明确果园喷雾机的区段数、各个区段的喷头数量，以及（行宽）工作宽度，系统**不会**自动计算工作宽度。  点击区段可编辑当前区段对应的喷头数量。最多支持6个区段。区段数采用下拉选择，只可选择2，4，6。默认设定为2个区段，每个区段4个喷头。每个区段可设置的喷头数量区间为[1，20]。   * **工作宽度**：默认6.0m。作业行的宽度，取值范围【0.1，99.0m】。   单位：英尺+英寸（英制/美制）或米（公制）。支持小数点后一位。   * **总喷头数量**：所有区段喷头数量总和。当用户手动编辑这个值时，会自动计算每个区段的平均喷头数。多余的喷头数算到最后一个区段上。   **Multi-row Sprayer**  区段设置界面用于明确果园喷雾机的区段数、各个区段的喷头数量，以及工作宽度。  多行喷洒机具的一个条形喷组只能覆盖一行植株的一面，因此称为半行喷组。  **第一页**   * **Row width**：行宽，相邻两行植株之间的距离。默认4.0m，取值范围为【0.1，20.0m】。   单位：英尺+英寸（英制/美制）或米（公制）。支持小数点后1位。   * **Work width：**工作宽度，系统自动计算，不可手动输入。计算公式为：半行喷组数量\*行宽/2，单位为英尺（英制/美制）或米（公制），保留一位小数。 * **Number of half-rows**：半行喷组的数量，默认值为6，下拉选择，选择范围为【2，14】之间的所有偶数。每个半行喷组下方会显示所属的区段编号。 * **Number of secions**：区段/区段阀的数量，默认值为2，取值范围为【1，max(7,半行喷组数)】。每个半行喷组下方会显示所属的区段编号。 * **Nozzles per half-row**：每一个半行喷组装备的喷头的数量，默认3个，取值范围为【1，20】。 * **Number of nozzles**:所有喷头数量总和。取值范围为1~999，系统自动计算，不可手动输入，计算公式为：半行数\*每个半行喷组装备的喷头数量。   **第二页**  在第二页配置半行喷组和区段的对应关系。需要通过下拉选择，为每个半行喷组配置他所属的区段，配置完成之后，将通过区段阀来控制所有属于他的半行喷组。  保存时增加校验，不通过校检则弹窗提示并自动分配：Section where half-row belongs is illegal, and has been reallocated.   1. 不允许不连续的区段映射，例如1-3-2-4， 2. 不允许未包含所有的区段数，例如设置了5个区段，这里只用了2-3-4，1/5没有用到   默认情况下的分配情况由系统自动计算，让每个区段包含的半行数尽可能平均。例如：   * 6个半行喷组、3个区段，则每个区段控制俩个喷组。 * 8个半行喷组、3个区段，则前2个区段控制2个喷组，最后一个区段控制4个喷组。 | **Orchard Sprayer**  ![](data:image/png;base64...)  **Multi-row Sprayer**  ![](data:image/png;base64...)  第一页   |  |  | | --- | --- | | 上方数字表示半行喷组编号，下方表示其所属的区段，不可手动编辑。 | ![](data:image/png;base64...) |   ![](data:image/png;base64...)   |  |  | | --- | --- | | 每个区段阀控制1个半行喷组：  ![](data:image/png;base64...) | 每个区段阀控制2个半行喷组：  ![](data:image/png;base64...) |   ![](data:image/png;base64...)  ![](data:image/png;base64...)  区段配置页面 |
|  | **传感器设置**  传感器设置包含压力计设置、流量计设置、以及选择Orchard Sprayer后出现的超声波传感器。  **Orchard Sprayer**  在设备设置中，电压计配置页之后，出现额外的配置页面，用于配置果园喷雾机的超声波传感器。默认开启。  该功能可以关闭，关闭后后不展示任何配置项。  **配置项**   1. **自动物体检测**：超声波传感器安装于机具两侧。开启该功能后，将根据超声波传感器的检测结果，自动开启/关闭对应侧的区段。默认开启。 2. **超声波传感器类型**   超声波传感器有四种类型，分别是PNP、NPN、电压型和电流型。通过下拉选择。  电压、电流类型为模拟量输入，模拟量输入与量程范围为线性关系。PNP类型输出开关量，高电平为真。  **\*本次只开发PNP类型**   * ~~电压型~~ * ~~量程输入范围为0-5.0V~~ * ~~测距范围为0.0-6.0m~~ * ~~电流型~~ * ~~量程输入范围为0-20.0mA~~ * ~~测距范围为0.0-6.0m~~ * PNP * 低电平为伪，高电平为真  1. **传感器数量：**用户可以通过下拉来选择安装的超声波传感器数量，默认为2个，支持的选项为2，4，6个。可支持传感器的数量与区段数量存在以下关系： 2. 2个区段，可选2，4，6个传感器 3. 4个区段，只可选2，4个传感器 4. 6个区段，只可选2，6个传感器   当设置的传感器数量大于检测到的传感器数量时，触发告警掩码。   1. **有效检测距离（开关量传感器无此功能）:**有效检测距离决定了超声波传感器有效的读数区间，只有检测到的物体距离小于等于有效检测距离时，才会触发区段的开启。   有效检测距离可设置区间为 0.1~6.0 m,默认值为2.5m。   1. **提前开启距离**：让区段提前开启的提前量。默认0cm，取值范围为0-300cm。   单位：英寸（英制/美制）或厘米（公制）。保留整数。   1. **延迟关闭距离**：让区段延迟关闭的延迟量，确保植株被充分覆盖。默认0cm，取值范围为0-300cm。   单位：英寸（英制/美制）或厘米（公制）。保留整数。   1. **传感器-喷杆距离：**传感器和喷杆的距离，默认值为2.50m,取值范围为0.01-30.00m。   单位：英尺（英制/美制）或米（公制）。保留2位小数。  \*开关量类型无需配置量程范围、测距范围以及有效检测距离  **区段开/关时机**  只有开启了TC-SC功能后，以下控制逻辑才会生效。   1. 传感器检测到植株后，在拖拉机驶出（传感器喷杆距离-提前开启距离）后，根据传感器与区段的匹配关系，将对应的区段打开。  |  | | --- | | 如果该距离为负，则传感器检测到植株后立即打开对应侧的区段； |  1. 传感器失去植株位置信息后，在拖拉机接着驶出（传感器喷杆距离+延迟关闭距离）时，关闭区段。   **Multi-row Sprayer**  没有特殊的控制设置，和Boom Sprayer保持一致。 | **超声波传感器控制设置与硬件接口**   |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |  |  |  | | --- | --- | | PNP型  ![](data:image/png;base64...) | ~~模拟量型（本次不开发）~~  ![](data:image/png;base64...) |   **雷达传感器与区段对应关系**  ![](data:image/png;base64...)   |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |   **有效检测距离**  ![](data:image/png;base64...)  **超声波传感器检测示意图**  ![](data:image/png;base64...) |
|  | **喷头设置**  两种新的喷洒机具类型采用的单个喷头流量的计算方式有所不同，导致推荐喷头的计算结果也会不同。但是之前的喷头型号公式仍然适用。  多行喷洒机具和果园喷洒机具的推荐喷洒计算参数，不再使用**“喷头间距”**，而是使用**“工作宽度”**。  **\*目标流量值的计算也要更改** | **Orchard Sprayer**  **Multi-row Sprayer**  **喷头型号**  ![](data:image/png;base64...)  喷头设置   |  |  | | --- | --- | | 果园植保喷头设置  ![](data:image/png;base64...) | 多行植保喷头设置  ![](data:image/png;base64...) | |
|  | **水路检验**  水路校验页面根据机具类型做对应的适配。  **Orchard Sprayer/Multi-row Sprayer**  同样的通过右侧软键进行全局校验和区段校验。   * 全局校验：检验时所有区段同时打开，用来检查是否因连接不当导致部分区段出水异常。 * 区段校验：检验时所有区段依次打开，用来检查是否因连接不当导致部分区段出水顺序错乱。每个区段打开5s后关闭，循环进行。 | 普通喷头水路校验界面   |  |  | | --- | --- | | Orchar Sprayer  ![](data:image/png;base64...) | Multi-row Sprayer  ![](data:image/png;base64...) | |

9.3 **\*多机具配置流程及管理**

9.3.1 **喷洒多机具配置流程图**

![](data:image/jpeg;base64...)

9.3.2 **机具初始化配置**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 为多机具喷洒VCU添加完善的设置流程，并生成配置文件。 |  |
| **触发入口** | 当VCU缺乏机具记录时，自动进入配置流程 |  |
| **需求说明** | 用户从旧版升级到新版时不需要从头走配置流程，系统根据用户当前的配置信息自动生成一个机具文件并应用，取名为“Profile 1”。  **配置文件命名**   1. **机具名**   必填，最大长度为15个字符，允许0-9，a-Z，"-"以及下划线“\_”。   1. **机具种类**   必选，可以选择Boom sprayer, Multi-row sprayer, Orchard sprayer这三个种类。   1. **Firmware**   展示当前的软件版本。   1. **Hardware**   展示当前的硬件版本。  **UI建议**  机具种类最好用图片进行区分 | **机具配置文件命名**  ![](data:image/png;base64...) |
|  | 接下来进入具体的配置页面，一共7个配置步骤，在主界面右上角展示当前所在步骤以及总步骤。 |  |
|  | **STEP1/7阀体配置**  进入阀体配置设置界面，载入默认配置，用户也可以手动输入阀体信息，包含阀体类型、开阀时间、调节幅度，2线3线以及bypass。 | **阀体设置**  ![](data:image/png;base64...) |
|  | **STEP2/7区段设置**  进入区段设置界面  **Boom Sprayer**  加载默认值，用户也可以自行编辑。  **Orchard Sprayer**  加载默认值，用户也可以自行编辑。  **Multi-row Sprayer**  **第一页**  加载默认值，用户也可以自行编辑。  **第二页**  加载默认值，用户也可以自行编辑。 | **区段配置**  Boom Sprayer  ![](data:image/png;base64...)  Orchard Sprayer  ![](data:image/png;base64...)  Multi-row Sprayer   |  |  | | --- | --- | | ![](data:image/png;base64...)  第一页 | ![](data:image/png;base64...)  第二页 | |
|  | **STEP3/7几何设置**  进入几何设置界面，载入默认值，用户也可以手动设置机具连接方式和物理参数。 | **几何设置**  ![](data:image/png;base64...) |
|  | **STEP4/7速率设置**  进入速率设置界面，载入默认值，用户也可以手动设置。 | **速率设置**  ![](data:image/png;base64...) |
|  | **STEP5/7控制设置**  进入控制设置界面，根据阀体类型加载默认值。 | **控制设置**  ![](data:image/png;base64...) |
|  | **STEP6/7水箱设置**  进入水箱设置界面，载入默认值，用户可以手动设置水箱的额定容量、剩余容量以及预警阈值。 | **水箱设置**  ![](data:image/png;base64...) |
|  | **STEP7/7传感器配置**  ![](data:image/jpeg;base64...)  **Boom Sprayer & Multi-row Sprayer**  **流量计**   1. 是否有流量计：默认为无，如果选择无，则不会出现其他的配置项。选择有，则会出现进一步的配置内容。 2. K系数：根据阀体类型自动加载默认值   **压力计**   1. 是否有压力计：默认为无，如果选择无，则不会出现其他配置项。选择有，则会出现进一步的配置。 2. 压力计配置参数:根据阀体类型以及压力计类型，自动加载默认值，包含类型、电流范围、电压范围以及限制。   \*如果用户返回之前的页面并且改变阀体类型，则需要同步调整这边的参数。  **Orchard Sprayer**  **流量计**   1. 是否有流量计：默认为无，如果选择无，则不会出现其他的配置项。选择有，则会出现进一步的配置内容。 2. K系数：根据阀体类型自动加载默认值   **压力计**   1. 是否有压力计：默认为无，如果选择无，则不会出现其他配置项。选择有，则会出现进一步的配置。 2. 压力计配置参数:根据阀体类型以及压力计类型，自动加载默认值，包含类型、电流范围、电压范围以及限制。   \*如果用户返回之前的页面并且改变阀体类型，则需要同步调整这边的参数  **超声波传感器**   1. 是否开启物体检测：默认为无，选择有，则会出现进一步的配置内容。 2. 传感器输入类型：超声波传感器为模拟量输入，模拟量输入与量程范围为线性关系。用户需要配置对应关系。 3. 有效检测距离:有效检测距离决定了超声波传感器有效的读数区间，只有检测到的物体距离小于等于有效检测距离时，才会触发区段的开启。   有效检测距离可设置区间为 0.1~6.0 m,默认值为2.5m。   1. 自动物体检测：超声波传感器安装于机具两侧。开启该功能后，将根据超声波传感器的检测结果，自动开启/关闭对应侧的区段。默认关闭。 2. 提前开启距离：让区段提前开启的提前量。默认0cm，取值范围为0-200m。 3. 延迟关闭距离：让区段延迟关闭的延迟量，确保植株被充分覆盖。默认0cm，取值范围为0-200m。 4. 传感器-喷杆距离：传感器和喷杆的距离，默认值为2.50m,取值范围为0.01-30.00m。 | **传感器配置**  流量计   |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |   压力计   |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |   超声波传感器   |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) | |
|  | **总结**  展示核心配置项的总结信息，包含：  机具名  机具类型  区段数  工作宽度  2线/3线阀  喷头类型  目标速率1  目标速率2  是否安装流量计  是否安装压力计  是否开启目标自动检测（只有果园喷洒机显示） | **总结**  ![](data:image/png;base64...) |
|  | **对象池重载**  采用之前的对象池更新提示  **注意**  用户点击下一步、上一步后自动保存当前的页面。 |  |

9.3.3 **配置文件管理**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 为喷洒VCU增加不同类型的机具管理 |  |
| **触发入口** | 主界面-设置-系统设置-机具库（Library） |  |
| **流程图** | ![](data:image/jpeg;base64...) |  |
|  | 该界面可以看到系统中所有的机具。每个配置文件栏展示机具名、应用状态，机具类型、工作宽度、区段数量这些信息。  **机具应用**  右上角的选框表明配置文件的应用状态，点击选框后，再点击确认按钮出现确认弹窗，用户再次确认后应用新的配置文件并根据需要重载对象池。   |  |  | | --- | --- | | **机具新增** | ![](data:image/png;base64...) |   用户可以通过新建软键增加新的配置文件，点击后进入配置文件编辑流程。配置中途可以随时退出，退出时出现弹窗确认。不会保存草稿。   |  | | --- | | 达到四个配置文件时直接隐藏机具新增按钮。 |   进入该页面后，默认选中第一个配置文件，点击配置文件后选中，右侧会出现编辑以及删除软键进行管理。   |  |  | | --- | --- | | **机具配置查看/编辑@Bilei.Zheng** | ![](data:image/png;base64...) |   点击编辑按钮即可进入文件配置流程，用户不仅可以通过点击前进后退查看每一项配置，也可以编辑。  点击确认按键保存，点击取消按键返回之前的设定，点击返回按键时，如果有未保存内容，出现提醒的弹窗；退出后，如果新的设定需要重载对象池，出现对象池重载提示，用户确认后重载对象池。前进后退时有未保存的内容自动保存。  ~~\*编辑配置文件时，不可以再更改机具类型。~~   |  |  | | --- | --- | | **机具删除** | ![](data:image/png;base64...) |   点击删除按钮后出现二次确认弹窗，再次点击确认后将对应的机具文件删除。  【注意】  目前应用的机具文件不可以被删除。选中目前应用的机具文件时，将删除按键隐藏  **注意**   1. 最多支持同时存在4个机具 2. ~~不同机具文件的任务总量分别保存~~ 3. 在设置菜单进行的修改也会保存到机具文件里 | 机具文件主页面与应用提示   |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |   新增机具文件  ![](data:image/png;base64...)  **机具文件选中**  ![](data:image/png;base64...)  ![](data:image/png;base64...)  机具文件删除  ![](data:image/png;base64...)  编辑时退出提示 |

9.4 **\*模拟器**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 为喷洒VCU增加模拟器/演示模式 |  |
| **触发入口** | 主界面-设置-系统设置-演示模式 |  |
| **流程图** |  |  |
|  | 在系统设置-页面中，增加演示模式选项。  **演示模式**  默认关闭，开启后进行以下计算：  **喷洒参数区域**  实时速率：等于当前采用的目标速率  实时流量：等于目标流量  实时压力：根据喷头流量去计算系统压力值。  **作业数据区域**   1. 喷洒体积（体积） 2. 作业效率（面积/时间） 3. 作业面积（面积） 4. 作业时间（时长）   按照模拟的实际喷洒参数计算。模拟器模式下工作量不计入生命总量。  **水箱信息**  根据模拟量计算剩余液量、剩余液量百分比和剩余可作业面积。  \*模拟器模式下自动解锁并启用所有的ISOBUS功能 | 演示模式  ![](data:image/png;base64...)  ![](data:image/png;base64...)  计算公式：  ![](data:image/png;base64...) |

9.5 **控制逻辑变更（需求变更）**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 将日本专项版本种所做的变更合入1.0.7（主线），同时引用主阀控制延迟，用于主阀保护 |  |
| **触发入口** | 主界面-设置-控制设置 |  |
|  | **功能合入**   1. 去除半自动模式 2. 调整全自动模式主阀控制逻辑（合入日本专项变更）   **主阀保护**   |  | | --- | | 在所有控制模式下均生效。 |   新增主阀保护期。主阀执行动作（开/关）后的 **1.0s（默认）** 内，进入“闭锁状态”。取值范围为0.0-5.0s。保留一位小数。   1. **手动触控**：在闭锁状态下，若用户点击主阀开关，**屏蔽该指令**并告警提示“请勿屏频繁点击”，“Please don't operate frequntly”。 2. **自动控制**：在闭锁状态下，若自动算法请求改变主阀状态，该指令会被挂起。 3. 系统始终只记录**最新**的目标状态。 4. 当保护时间结束（闭锁解除）的瞬间，立即检查“最新目标状态”是否与“当前物理状态”一致。 5. 如果不一致，则立即执行动作；如果一致，则保持不动。 | |  |  | | --- | --- | | ![](data:image/png;base64...)  控制第一页 | ![](data:image/png;base64...)  控制第二页 | |

10. **1.0.8详细需求**

10.1 **水箱快捷填充**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 增加水箱快捷填充功能 |  |
| **触发入口** | 主界面-软键区域 |  |
| **需求说明** | 在开始或者结束作业时，点击水箱后跳转到Tank页面。再点击后退按钮，回到主界面而不是设置界面。 |  |

10.2 **阀门电气类型设置**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 阀门电机存在**标准 (Standard)** 与 **反向 (Reversed)** 两种驱动逻辑。 |  |
| **触发入口** | 主界面-设置-阀体设置 |  |
| **需求说明** | **设置-阀体设置**  在“阀体设置”区域新增 “阀门控制方向” 配置。主阀以及区段需要分别配置。类型有:   1. **标准Standard**：绝大多数标准阀体。执行开启指令时电机正转，执行关闭指令时电机反转。 2. **反向Revered**： 部分特殊阀体（如LC总阀配置）。执行开启指令时电机反转，执行关闭指令时电机正转。   **默认阀门转向**  默认开关状态与控制逻辑与阀体类型关联。用户修改之后需要保存   1. 【LC】: 不可修改。总阀为反向类型，区段为标准类型。 2. 【ARAG】: 默认全部为标准类型。 3. 【Amazone】: 默认全部为标准类型。 4. 【Other】: 默认全部为标准类型。 | ![](data:image/png;base64...)  阀体设置第一页 |
| **注意** | 1. VCU上报状态始终为阀体的实际物理状态 |  |

10.3 **高级控制参数设置**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 阀体设置界面新增各项控制参数 |  |
| **触发入口** | 主界面-设置-阀体设置 |  |
| **需求说明** | **设置-阀体设置**  在阀体设置下的控制阀类目下新增高级控制设置.  **流量平滑显示 (Rate Smoothing)**   * **数值范围：** 默认5%，取值范围为0%-10%, 整数。 * **实现逻辑：**如果 ABS(目标流量 - 实际流量) < 设定百分比，则 UI **强制显示**为目标流量。   **注意：** 仅 UI 层造假，底层控制逻辑依然依据真实流量计算。  **自动步长(Auto step)**   |  | | --- | | 原来的步长改为手动步长,以作区分. |  * **数值范围：**下拉选择，可以选择三个挡位：精准、中等、快。默认中等。 * **实现逻辑：**不同的程度对应不同的调压比例阀转动时间。具体的数值，由研发确认。   **控制死区 (Deadband)**   * **数值范围：** 1% - 5% (默认 2%)。 * **实现逻辑：**如果 ABS(目标 - 实际) < 2%，则不调整调压比例阀。   **最小响应 (Minimum step)**   * **数值范围：** 10-20ms (默认 10ms)。 * **实现逻辑：**比例阀转动的时间不能低于这个值。 | ![](data:image/png;base64...)  阀体设置第一页  ![](data:image/png;base64...)  阀体设置第二页 |

10.4 **硬件故障打印**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 新增更详细的硬件诊断 |  |
| **触发入口** | 设置-系统设置-硬件状态-硬件状态第二页 |  |
| **需求说明** | **设置-硬件诊断**   |  | | --- | | [VCU软件设计](https://fjdynamics.feishu.cn/docx/XfrndA8uEo9kMGxXKoDcKR0AnDd#share-CKcwdKs1JosLPPx47DocAsQxnYg)  [硬件故障代码](https://fjdynamics.feishu.cn/wiki/FaF0w3ATTiIHoFkyM34cUv81nKb) |   当VCU检测到的硬件异常时，以**【时间+故障码+异常内容】**的格式打印出来。同时进行硬件异常**告警**。  当故障消失时，消除告警和打印出来的日志。异常包含：   1. 5V输出硬件监测故障 2. 5V输出电压过低 3. 12V输出电压过低 4. H bridge 0-7 硬件监测故障 5. PWM 0-9 过流 6. PWM 0-9 短路 7. DO 0-2 硬件监测故障 8. Input 电压过低   **注意：**硬件异常要消除抖动。 | ![](data:image/png;base64...)  无硬件异常  ![](data:image/png;base64...)  硬件异常打印 |

10.5 **增加地轮传感器作为速度源**

11. **1.0.9详细需求**

11.1 **\*PWM喷头**

11.1.1 **PWM喷头设置**

11.1.1.1 **多VCU连接**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 为了成功驱动多个PWM喷头，需要使用额外的9PWM型VCU，系统将同时连接多个VCU。最多支持10个VCU的连接。 |  |
| **触发入口** | 完成多VCU的硬件连接。 |  |
| **流程图** | ![](data:image/jpeg;base64...) |  |
| **需求说明** | **多VCU硬件状态**  所有已连接的VCU均出现在设置-系统设置-硬件状态。  **未配置**  仅展示控制器状态栏，不展示接口状态  **集成阀主控制器（自动识别）**  展示控制器状态，压力计和流量计的接口状态  **配置为区段阀从控制器**  仅展示控制器状态栏，不展示接口状态  **配置为喷头控制器**  展示控制器状态，~~PWM接口状态~~。  UI建议：  多VCU硬件状态页面翻页软件展示当前页和总页数。  **PWM接口状态**  PWM喷头电流值正常范围为[0，3000]mA  -【黄】(3000, +∞)  -【绿】[0，3000] | **主控制器**  ![](data:image/png;base64...)  **从控制器**  ![](data:image/png;base64...)  **喷头控制器**  ![](data:image/png;base64...) |
|  | **开始作业校验--VCU断联**  开始喷洒作业时，若已配置的VCU与终端失去连接，则弹窗提示无法开始作业。  Diagnose：  跳转至“设置--系统设置--硬件状态”查看当前连接的VCU。 | ![](data:image/png;base64...) |
|  | **开始作业校验--VCU异常状态**  开始喷洒作业时，若已配置的VCU存在异常状态（连接状态中存在标红），则弹窗提示无法开始作业。  Diagnose：跳转至“设置--系统设置--硬件状态”查看VCU异常情况。 | ![](data:image/png;base64...) |
|  | **开始作业校验--Driver未配置**  开始喷洒作业时，若存在PWM喷头组未配置VCU，则弹窗提示无法开始作业。  点击“配置”跳转到设置喷头配置-PWM喷头配置 | ![](data:image/png;base64...) |
|  | **开始作业校验--多VCU固件版本诊断**  开始喷洒作业时，若连接的多个VCU不全为同一固件版本，则弹窗提示无法开始作业。 | ![](data:image/png;base64...) |

11.1.1.2 **控制器/驱动器设置**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 为了按正确的顺序控制PWM喷头，需要按顺序将VCU与PWM喷头组进行绑定。 |  |
| **触发入口** | 喷洒设置--喷头设置 |  |
| **需求说明** | **配置喷头控制VCU**  **Nozzle type**  喷头类型，可选PWM或Traditional。   |  | | --- | | 只有用户同时开启TC-SC功能后才可以选择PWM喷头，如果没有开启，则将PWM选项置灰。选择PWM喷头后，TC-SC功能将不可关闭。 |   用户在没有开启TC-SC功能的情况下尝试使用PWM喷头时以及在使用PWM喷头时尝试关闭PWM喷头时出现弹窗  选择PWM时，需要进一步设置PWM频率，设置范围为 [10, 30]Hz，默认20Hz。用户可以通过翻页软键进行PWM喷头的进一步配置。不选择PWM喷头不会出现该配置页面。  **Nozzle tip**  喷头型号，可选 01，015，02，025，03，035，04，05，06，08，10，15，20  **Driver**  当选择的喷头类型为PWM时，出现喷头驱动VCU的配置项。   * 初始状态根据几何构造中的喷头数量展示喷头组，根据系统识别的VCU SN按照从小到大的顺序自动匹配喷头组，每个喷头组的喷头数量根据配置的VCU类型进行自适应 * 每个非集成阀控制的VCU可以控制16个PWM喷头，为白色。 * 当已配置为喷头控制器的VCU被配置为集成阀从控制器 / 已被配置为集成阀从控制器的VCU被解除控制时，其对应的喷头组喷头数量自动调整，后续喷头组与VCU的配对关系同步更新 * 若系统中存在的VCU提供的PWM接口少于喷头数量，则最后一组或几组PWM喷头的配置显示为“None”（未配置VCU的喷头组的喷头数量为16）。   **注意：**   * 喷头组配置的VCU可在下拉选框中手动修改。下拉选框中只显示当前未配置的VCU SN，若要配置已被配置的VCU SN，则需要先将其解除和其他喷头组的绑定关系。 | PWM喷头配置界面  ![](data:image/png;base64...)  ![](data:image/png;base64...)  弹窗提示  ![](data:image/png;base64...) |

11.1.1.3 **PWM喷头型号推荐&选择**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 进行PWM喷头型号选择时，需要考虑PWM喷头正常工作的占空比为70%。 |  |
| **触发入口** | 菜单--应用列表--精准喷洒--喷洒设置--喷头设置 |  |
| **需求说明** | **PWM喷头型号推荐**  当喷头类型为PWM喷头时，当计算出最终的喷头流量值时，需要将其扩大1.5倍后再对应到喷头型号。  **PWM喷头型号选择**  PWM喷头型号与普通喷头型号对应的流量值相同。  ![](data:image/jpeg;base64...) | 喷头设置  ![](data:image/png;base64...) |

11.1.2 **PWM喷头控制**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 使用PWM喷头时控制方式有所不同 |  |
| **触发入口** | 设置--喷头设置 |  |
| **需求说明** | **PWM喷头流量&开关控制**  **开关控制**  PWM喷头的位置计算、开关控制策略与区段相似（进边界打开、出边界关闭；进已作业区域关闭，出已作业区域打开）。延迟补偿、重叠率的参数设定同样适用于喷头的开关控制策略。  若PWM喷头和区段同时使用，区段阀的开关状态与总阀保持一致。  **流量控制**  使用PWM喷头时，开始作业后通过调节调压比例阀将系统压力稳定在40psi，通过调节喷头占空比实现流量调节。   * 若占空比为30%时实际流量仍超出目标流量，可以适当降低系统压力实现更小的流量要求。 * 若占空比为100%时实际流量仍未达目标流量，可以适当增加系统压力实现更大的流量要求。  |  | | --- | | 总目标流量 = 目标速率 x 所有喷头线速度之和 x 喷头间距 |   **转向时喷头独立控制**  转向时，根据各个喷头的线速度，为每个喷头分别设置占空比。需要读取机具的航向165 Compass Bearing：   |  | | --- | | 占空比＝（目标速率 x 喷头线速度 x 喷头间距）/ 喷头型号对应的流量值，上下限为30%~100%。 | | 参考资料：  [【YouTube】DynaJet® Dynamic Spraying System](https://www.youtube.com/watch?v=nWcConDAooc&list=PLhLfvmK8M-rx7Igk54tPWh6ZEgbHoFFDQ)  [【YouTube】Introducing DynaJet® Smart Droplet Management System](https://www.youtube.com/watch?v=7UW72mASpwU)  [DYNAJET®IC7140 INSTALLATION / SETUP / USER MANUAL](https://www.teejet.com/-/media/dam/agricultural/usa/technical-documentation/technical-manual/98-05347-en-r1_a4lt-dynajetic7140-um.pdf)  [Main Setup - TeeJet DYNAJET FLEX 7140 Installation, Setup And User Manual](https://www.manualslib.com/manual/1768152/Teejet-Dynajet-Flex-7140.html?page=24#manual)  [DYNAJET® FLEX 7140](https://www.teejet.com/-/media/dam/agricultural/usa/sales-material/product-market-bulletin/b140_dynajet_flex_7140.pdf) |

11.1.2.1 **PWM喷头水路校验**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 校验PWM喷头的被以正确的顺序控制。 |  |
| **触发入口** | 设置--系统设置--水路校验 |  |
| **需求说明** | **喷头控制校验**  用于检查所有区段的喷头连接顺序是否正确，开关控制是否生效。  用户手动开始、暂停、结束。手动翻页查看区段、喷头信息。  **全喷头循环检验：**用户点击开始按键后，所有喷头依次进行（区段1喷头1，区段1喷头2...区段2喷头1，区段2喷头2...），进行到下一页喷头时自动翻页。  **单区段循环检验：**用户可以通过点击手动选中某个区段后，再点击开始按钮，进行单区段循环（区段1喷头1，区段1喷头2...区段1喷头1，区段1喷头2...）  再次点击该区段取消单区段循环；  点击其他区段切换到其他区段进行单区段循环。  **全部喷头检验：**点击区段全开按钮，打开所有的区段。点击区段全关按钮，关闭所有的区段。  每个喷头打开1s后关闭，循环进行。  注意   * 喷头类型为PWM喷头时，点击开始按钮默认是所有喷头循环。 * 喷头类型为普通喷头时，点击开始按钮默认是所有区段循环 * 退出该页面时，自动停止水路校验。 * 水路校检只展示已经配置好的VCU。 | |  |  | | --- | --- | | 单区段循环检验  ![](data:image/png;base64...) | 全喷头循环检验  ![](data:image/png;base64...) | |

11.1.2.2 **PWM主阀控制逻辑**

|  |  |  |
| --- | --- | --- |
| **功能说明** | PWM喷头的状态展示&控制 |  |
| **触发入口** |  |  |
| **需求说明** |  |  |
|  | **PWM喷头+优先关闭主阀控制逻辑**   1. 车速低于停喷车速时VCU关闭总阀和喷头；变得高于停喷车速时根据TC控制开启总阀和对应喷头。 2. 驶出工作区域时，依次关闭喷头，所有喷头关闭时，关闭总阀。 3. 控制策略不会影响水路校检。 4. 移除“调压比例阀的维持在0.3MPA"的控制策略 |  |

11.1.3 **PWM喷头显示**

|  |  |  |
| --- | --- | --- |
| **功能说明** | PWM喷头的状态展示&控制 |  |
| **触发入口** | 主菜单 |  |
| **需求说明** |  |  |
|  | **主界面展示效果**  **VT窗口**  以类似进度条的方式或者柱状图的方式展示喷头的开关状态。  **UI设计**   1. 展示每个PWM喷头的开关状态、用柱状图表示当前占空比、用水平线表示70%占空比。 2. 如果喷头数量过多，需要优化界面显示。 | 主界面显示-普通情形  ![](data:image/png;base64...)  多喷头情形  ![](data:image/png;base64...)  界面参考  ![](data:image/png;base64...) |

11.2 **任务总量文件**

11.3 **告警码**

12. **专项版本**

12.1 **1.0.6.x版本需求（日本专项）**

|  |
| --- |
| 基于1.0.6.14版本进行开发 |

12.1.1 **伸缩机具适配**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 高桥农机使用的喷洒机具带有伸缩功能。其一共有5个区段，工作时可以将第2个第4个区段部分、或者完全收缩进去。 |  |
| **触发入口** | 主界面-设置-区段设置  主界面 |  |
| **需求说明** | **设置-区段设置**  该版本默认有5个区段，当区段数为5时，区段编辑界面以及主界面额外出现“伸缩按钮”。区段数不为5时，隐藏该按钮。  点击后进入机具伸缩状态管理页面。 包含了一个主状态以及最多7个子状态，主状态代表了机具完全展开时的几何参数，每个子状态代表一种机具收缩后的状态。  停止作业时，可以点击切换按钮切换至不同的状态文件。切换后重载对象池。  **文件概览**  展示文件名、激活的区段编号、工作宽度。  **文件管理**   1. 选择主配置文件时，不可以删除以及编辑 2. 点击未被应用的子文件可以进行编辑、删除应用操作 3. 点击空白文件栏可以新建一个状态文件。新状态文件的初始参数和主参数文件保持相同。 4. 默认包含4个文件，分别是完全展开（主文件），左收缩、右收缩以及全收缩。   **配置与编辑**   1. 文件名**：**默认为“Config 1,2...”，最大长度为15个字符，允许0-9，a-Z，"-"以及下划线“\_”。 2. 子文件只展示文件名、工作宽度以及喷洒数，不可以编辑喷头间隔以及区段数量 3. 子文件可以编辑第2以及第4区段的喷头数，如果设置为0，则认为该区段被停用。最大不超过主配置文件里的喷头数量。   **控制与显示**   1. 被停用的区段不在主界面展示 2. 接口和区段的映射关系以主文件为主。禁用区段不影响映射关系。 3. 收缩区段会导致机具产生大量的Y轴方向偏移，系统需要根据区段长度的变化，自动调整偏移值。 4. 当区段2发生收缩时，产生一个额外的正向的偏移量，长度为收缩宽度的一半。 5. 当区段4发生收缩时，产生一个负的偏移量，长度为收缩宽度的一半。 | |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |  |  |  | | --- | --- | | ![](data:image/png;base64...) | ![](data:image/png;base64...) |   ![](data:image/png;base64...)  子文件配置  ![](data:image/jpeg;base64...) |

12.1.2 **控制逻辑修改（后续合入1.0.7版本）**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 调整控制逻辑 |  |
| **需求说明** | 1. 隐藏半自动模式/手动模式切换按钮，未开TC功能默认使用手动模式。  |  | | --- | | 注意按键位置调整 |  1. Auto close of main valve模式下。 2. 离开边界以及驶入已作业区域，**所有区段都关闭后，关闭总阀。** 3. 低于停喷车速时，关闭总阀。区段正常由TC或者手动控制。  |  | | --- | | [喷洒VCU控制逻辑明细](https://fjdynamics.feishu.cn/wiki/TNbwwqyiViXSvgkXPljckKsMnL3)  [ISOBUS-喷洒vcu测试用例](https://fjdynamics.feishu.cn/sheets/UwlqsoUgnhLUhRtQbC4c7Xeanzc?sheet=hZ89e1) | | ![](data:image/png;base64...) |

12.1.3 **其他**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 其他优化项和功能合入 |  |
| **需求说明** | 1. 增加日语，出一个只有日语的版本 2. 合入流量计校准功能 3. 修改主页的剩余工作面积为剩余工作距离，保留一位小数 | ![](data:image/png;base64...) |

**其他设备**

**ISOBUS VCU 升级上位机**

|  |  |  |
| --- | --- | --- |
| **功能说明** | IOBUS VCU 升级上位机 |  |
| **触发入口** | Windows脚本程序 |  |
| **需求说明** | **升级上位机**  ISOBUS VCU海外升级，使用终端OTA效率太慢、需前置条件太多，不利于客户升级、适配、使用；  考虑到海外服务同事大多具备基本硬件连接能力，并人手拥有一套CAN分析仪；  现预备以 “广成CAN分析仪” 为升级工具，开发一套上位机升级软件，测试完成后用于海外服务较方便的直接对ISOBUS VCU进行单独升级；同时提供**“CAN分析仪升级SOP”。** | ![](data:image/jpeg;base64...) |

**需求池**

1. **控制逻辑**

1.1 **PID算法，更多的可设置参数**

**[该类型的内容暂不支持下载]**

1.2 **关闭总阀时同时也关闭区段**

![](data:image/jpeg;base64...)

2. **国际化**

|  |  |
| --- | --- |
| 目前已支持：中文、英语、德语、法语、乌克兰、土耳其、波兰、西语、保加利亚  荷兰语适配、俄语适配  加越南语 | ![](data:image/png;base64...) |

启用外部速率时，不允许在VT内设置速率

3. **故障码**

|  |  |
| --- | --- |
| 1. VCU故障码，参考AMAZONE 2. 软件检测硬件故障（红灯），展示额外的故障状态 | 操作手册-Precea ISOBUS 软件-MG7486-ZH-2022.pdf |

4. **压力单位选择和自动化吊臂高度调节**

|  |  |  |
| --- | --- | --- |
| 1. 客户希望能够选择展示bar或者是PSI（提到了别的需求） 2. 可以自动化吊臂高度调节 3. 控制液压设备展开和收起 | ![](data:image/png;base64...) | ![](data:image/jpeg;base64...) |

5. **任务总量分时间保存**

1. 用户每次开始计亩或者是停止计亩都会将任务总量清空

6. **VT界面太小了--终端进行优化**

7. **P0增加地轮传感器**

8. **速率保留俩位**

9. **主阀是2线阀以及区段阀从三线改制到两线**

需求来自@Colin.Zhou德国。客户使用的2线的主阀而不是主流的三线主阀。另外客户虽然使用的三线的区段阀，但是会改制成2pin的，其中一pin是signal，另外一pin是负极（正极被干掉了）。

10. **带有前后偏移量的区段**

![](data:image/jpeg;base64...)

11. **未整理需求**

|  |  |
| --- | --- |
| ![](data:image/x-ms-bmp;base64...) | ![](data:image/png;base64...) |

**Reference**

【功能框架】[通用控制器ideation](https://fjdynamics.feishu.cn/mindnotes/G4i7bKKOcmQfkZnsx8fcawGBnfb#mindmap)

【ISO11783协议】[ISOBUS knowledge pool](https://fjdynamics.feishu.cn/mindnotes/bmncn6FPgpzgnjzdscKE9Cfz34f#mindmap)

【开发】[ISOBUS VCU 软件协议](https://fjdynamics.feishu.cn/docx/FPl1dZHsxoTms3xdvdBcQTQ1nsb)

【开发】[N1933 VCU-X 上位机（CAN2.0 私有）通讯协议](https://fjdynamics.feishu.cn/docx/Xx4SdOb9PotWYXxuxhkcjW7PnTb)

【开发】[TC任务状态转换解析（基于TB终端+Sprayer模拟器）](https://fjdynamics.feishu.cn/docx/FatFda5PjofPUtxqWXHcOA3Hnld)

【开发】[VCU ISOBUS OTA软件设计](https://fjdynamics.feishu.cn/wiki/AzHFwstlniwNLJkNYMQcEIJcnJf)

【开发】[ISOBUS VCU自测及页面相关](https://fjdynamics.feishu.cn/sheets/ZWvgsb8DFhECgltHbKFcDQaqnFr)

【参考设计】[RAVEN RCM.pptx](https://fjdynamics.feishu.cn/file/JGyGbXg1Xov9TwxMGubcwuagndO) [sprayer.pdf](https://fjdynamics.feishu.cn/file/boxcncC8JPg9bYTjs4xMhP272Qp) [seeding.pdf](https://fjdynamics.feishu.cn/file/boxcnzTyhtvHGo2R632POYvQBob) [spreader.pdf](https://fjdynamics.feishu.cn/file/boxcnALyBoyypCPFIXAQBXMh6ub)

【UI】https://www.figma.com/file/IevzKWYoYNqcprn2MeZFsE/ISOBUS-VCU%E8%BD%AF%E4%BB%B6%E9%9C%80%E6%B1%82?type=design&node-id=0-1&mode=design&t=bMPTwesjPMzJIhtH-0