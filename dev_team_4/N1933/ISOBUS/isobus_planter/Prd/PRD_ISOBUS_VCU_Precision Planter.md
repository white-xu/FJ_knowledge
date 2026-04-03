**PRD\_ISOBUS\_VCU\_Precision Planter**

**修订纪要 Revisions**

|  |  |  |  |  |
| --- | --- | --- | --- | --- |
| **修订版本** | **更新时间** | **主要变更内容** | **对应章节** | **变更人** |
| 1.0.0 | 2025/06/08 | 1. 本次撰写了精量播种机的基本功能。 | 全文 | @Wells.Yuan |
| 1.0.1 | 2026/01/27 | 1. 将电机设置从种子、肥料设置中独立出来；增加电机试转以及转向设置页面 2. 在未开始作业时，增加预填种按键 3. UI改动：UT上为播种机增加独特的logo、播种距离增加可编辑提视觉提示 | 1. [3.1.3.4电机设置](https://fjdynamics.feishu.cn/wiki/Rn1twrIkXiosT9k5kMbcH28anCd#share-AvE0dcWjyoOpdlxU1W4coZVBnbg) 2. [3.1.2主界面](https://fjdynamics.feishu.cn/wiki/Rn1twrIkXiosT9k5kMbcH28anCd#share-P0BEdSp5Ioz5UGxUWMPcQi73nxg) | @Wells.Yuan |

**评审记录 Review Records**

|  |  |  |  |  |
| --- | --- | --- | --- | --- |
| **修订版本** | **评审时间** | **评审内容** | 评审结论 | **需求方** |
| 1.0 | 2025/11/30 | 1. 初步软件需求 | 1. 确定VCU版本号 | @Wells.Yuan |

1. **需求概述**

1.1 **需求背景**

精量播种系统（Precision Seeding System）作为精准农业的关键环节之一，通过高精度测控技术、智能感知技术与行间控制算法，实现种子在田间的精量投放和位置控制，从而提高播种质量、提升作物产量，同时减少种子浪费与作业成本。

但是很多主机厂商缺乏电控方面的经验，对IOSBUS协议和技术更是所知甚少，但是面对ISOBUS机具在全球范围内的推广，有迫切的使用ISOBUS方案的需求。因此本需求旨在设计一套能够控制大部分的精量播种机的软件控制系统（多通道）。计划海外经销商（1/23）大会上参展，以吸引主机厂商，达成合作关系。

1.2 **硬件相关**

1.2.1 **硬件链路图**

![](data:image/jpeg;base64...)

1.2.2 **接口定义图**

![](data:image/jpeg;base64...)

![](data:image/png;base64...)

1.3 **软件功能框架**

![](data:image/jpeg;base64...)

1.4 **流程图（待更新）**

![](data:image/jpeg;base64...)

2. **软件功能清单**

2.1 **Version 1.0.0**

|  |  |  |  |  |
| --- | --- | --- | --- | --- |
| **版本** | **模块** | **功能点** | **功能细分** | **优先级** |
| 1.0 | VT | 主界面 | 1. 包含作业数据区域、 | P0 |
| 设置 | 1. 区段设置用来配置播种和施肥区段数量以及间隔 2. 种子设置用来管理种子文件，包含速率以及一些硬件结构信息。 3. 肥料设置用来管理肥料文件，包含速率设置以及校准 4. 料箱设置用来管理机具的剩余物料，另外可以进行填充以及排空等操作 5. 几何设置规定了不同的通道的物理参数以及延迟参数 6. 系统设置包含：版本信息、速度源、许可证、总量、单位、设备状态以及演示模式 | P0 |
| 告警 | 1. 规定了播种机相关的告警以及告警的优先级 | P0 |
| 作业控制 | 作业控制 | 1. 列举了手动模式和自动模式下的区段控制策略 2. 规定了播种和施肥电机的转速控制算法 | P0 |
| TC-SC | TC-Basic | 1. 规定了上传的任务数据的细节 | P0 |
| TC-SC | 1. 规定了DDOP的结构 | P0 |
| OTA | OTA | 1. 支持终端进行OTA | P0 |

**需求变更-2026/1/27**

|  |  |  |  |  |
| --- | --- | --- | --- | --- |
| **版本** | **模块** | **功能点** | **功能细分** | **优先级** |
| 1.0.0 | VT | 软键掩码 | 1. 在开始作业前也增加预填种按键 | P0 |
| 设置 | 1. 增加电机设置，增加电机转向设置以及预转功能 | P0 |
| 1.0.0 | VT | 数据掩码 | 1. UI改动：UT上为播种机增加独特的logo、播种距离增加可编辑的提视觉提示 |  |

3. **详细需求**

3.1 **UT**

3.1.1 **协议要求 Protocol needs**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 界面比例、字体、图块、颜色等设计要素符合ISO1783-6中规定的VT设计要求[**ISO 11783-6-2018.pdf**](https://fjdynamics.feishu.cn/file/VbQIbdTE2oCVKxx9R6Kcjnl3n4g) |  |
| **需求说明** | **版本要求**  VT版本：VT2(UT1)，VT3(UT2)  **VT界面尺寸**  data mask：**480 x 480** 像素  softkey mask：160 x 480 像素  softkey：80 x 80 像素  **VT语言**  VT对象池中需包含英文、俄语。  接FJD/SVEA终端时，需要支持展示英文、俄语界面。  VT语言优先使用与终端系统相同的语言，若终端系统使用的语言VT不支持，则使用英文。  [播种机翻译表](https://fjdynamics.feishu.cn/wiki/DD5QwZ8hqi8vI9kIPETcwMrAnyf?from=from_copylink) | ![](data:image/png;base64...) |
|  | **UI设计要求**  [ISOBUS 机具 VT UI及产品设计规范](https://fjdynamics.feishu.cn/docx/EEO9dBVljoThWcxtkRhcsPm8n3e) |  |

3.1.2 **主界面 Main Screen**

3.1.2.1 **数据掩码 Data Mask**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 常显的用于展示播种、施肥状态的主界面 |  |
| **层级入口** | 主界面左侧数据掩码 |  |
| **需求说明** | **主界面数据掩码元素**  主界面需要展示5组内容：  **作业过程数据区域**   1. 行驶速度：实时车速，保留一位小数； 2. 株距：种子的间距，单位是厘米/英寸，保留一位小数。 3. 与每亩种子施用量相对应，可以编辑， 4. 用户输入新的间距后，同时算出新的播种数量； 5. 用户切换播种数量时，同时展示新的间距。 6. 实时施肥速率：根据电机转速和车速计算当前实时的施肥速率。单位为重量/面积，保留1位小数。有多个施肥电机时展示平均结果。 7. 机具状态：升起/放下。机具抬起后填充为红色。 8. 料箱状态：展示一个或者两个施肥料箱的剩余物料重量以及剩余工作面积。用不同的颜色来表示剩余重量。优先使用余料计算的逻辑。 9. 绿色表示充足 10. 黄色表示低于提醒阈值， 11. 但如果余料传感器提示无料，则剩余种量立即显示为0。料箱变为红色，增加红色感叹号提示并告警。   此部分数据实时刷新，频率1Hz。  **管道监视区域**  展示各个播种区段的**控制**状态   1. 区段开启：展示为绿色柱状 2. 区段关闭：展示为灰色柱状 3. 区段堵种：展示为红色柱状（堵种传感器给信号） 4. 电机断联：展示为红色柱状   **速率控制区域**   1. 种子速率 2. 切换种子的目标速率：在速率一和速率二之间切换。开启了区段独立速率后不可再切换为速率一和速率二。 3. 目标速率：当前物料施用的速率，与物料设置中的一致。单位为s/ha（每公顷种子数）。用户可以通过点击进行编辑。编辑后的结果同步到物料设置中，同时计算出新的播种间距。  |  | | --- | | 如果用户选择为每一行应用不同的速率（速率3），则编辑框置灰，不可编辑。数量为各区段数量的平均值。 |  1. 目标速率+：按种子设置的中设定的增量，增加目标速率值。最多增加至150.0%。 2. 目标速率-：按种子设置中设定的增量，减少目标速率值。最多增加至50%。 3. 恢复目标速率：将当前应用的目标速率恢复至手动调节前的初始值。 4. 肥料速率 5. 切换种子的目标速率：在速率一和速率二之间切换。默认使用上次使用的速率，切换种子后默认使用速率一。 6. 目标速率：当前物料施用的速率，与物料设置中的一致。单位为kg/ha。用户可以通过点击进行编辑。编辑后的结果同步到物料设置中。 7. 目标速率+：按肥料设置的中设定的增量，增加目标速率值。最多增加至150.0%。 8. 目标速率-：按肥料设置中设定的增量，减少目标速率值。最多增加至50%。 9. 恢复目标速率：将当前应用的目标速率恢复至手动调节前的初始值。   **作业数据区域**   1. 作业时间（时长min），整数 2. 播种作业面积（ha），保留一位小数 3. 播种量（K），保留一位小数   此部分数据，在开始播种、施肥作业时开始累加，刷新频率为1Hz，**结束作业后清零**。  **基础信息区域**   1. 品牌logo/品牌名称（FJDynamics） 2. 启用功能（VT3） 3. 是否开启了DEMO模式   此部分信息为常显基本信息。当前时间的刷新频率为1Hz。\*UI建议：可以使用喷洒VCU的ICON。 | ![](data:image/png;base64...)  主界面-作业过程数据区域  ![](data:image/png;base64...)  2个施肥电机  ![](data:image/png;base64...)  没有施肥电机  ![](data:image/png;base64...) |
|  | **UI设计建议**   * 各区域分区展示。 * 数据项目尽量使用纯色大色块icon替代文字描述，数值需要加大加粗，单位可以使用较小的字号。 |  |

3.1.2.2 **按键掩码 Softkey Mask**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 常见的用于控制精量播种机作业的按键组 |  |
| **层级入口** | 主界面右侧软键掩码 |  |
| **需求说明** | **开始/结束工作**   |  |  | | --- | --- | | 开启后，进入工作状态，显示工作操作软件。 | ![](data:image/png;base64...) |   **设置**   |  |  | | --- | --- | | 精准播种机设置按键，点击进入播种机设置界面。开始工作后，该按键置灰，不可进入。 | ![](data:image/png;base64...) |  |  |  |  | | --- | --- | --- | | **种盘预填充**  所有的播种电机旋转，使种盘旋转一周。用于提前将种盘填满种子，降低刚开始工作时的延迟。   |  | | --- | | 实际开始作业后（存在打开的播种区段），该按键隐藏。 | | ![](data:image/png;base64...) |   \*开启作业后，展示如下按钮   |  |  | | --- | --- | | **手动/自动模式切换**  用来开启/关闭自动区段控制。默认是“手动模式”。   * 未开启TC-SC功能默认手动并无法切换为自动模式。 * 开启TC-SC功能后默认为自动 * 进入自动模式隐藏所有手动控制区段的开关 | ![](data:image/png;base64...)  ![](data:image/png;base64...) |   **一键全关/全开**   |  |  | | --- | --- | | **自动模式下隐藏，未开始作业不可控制**  如果区段全部打开，则将全部区段关闭。如果存在关闭区段，则将所有的区段打开。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **开启/关闭左侧/右侧区段**  **自动模式下隐藏，未开始作业不可控制**  左侧按键负责左侧区段，右侧按键负责右侧区段。点击后依次从外侧向中间关闭区段、以及从中间向外侧开启区段。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **导航按键**  返回上一级菜单。 | ![](data:image/png;base64...) |   **翻页按键**   |  |  | | --- | --- | | 用于软键功能导航操作。  暂时不需要。 | ![](data:image/png;base64...) |   \*设备状态发生变化时，对应的软键图标应该也随之变化 | ![](data:image/png;base64...)  开始作业前按键掩码区域  ![](data:image/png;base64...)  开始作业后软件掩码区域 |

3.1.3 **设置 Settings**

3.1.3.1 **区段设置 Section settings**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 用于进行精量播种机参数设置和非常用功能的调试 |  |
| **触发入口** | 主界面设置按键 |  |
| **需求说明** | **精量播种机设置**  精量播种机设置分为“区段设置”、“种子设置”、“肥料设置”，“料箱设置”、“几何设置”、“电机设置”、“系统设置”7个部分。  开始播种机作业前需要完成此部分的设置以确保系统应用正确的参数进行播种机的控制。 | ![](data:image/png;base64...)  设置 |
|  | **区段设置**  开始作业后无法进入。区段设置界面用于明确播种机的构造。通过明确区段数量，系统可以自动计算工作宽度。当前版本最多支持**16个区段，最少可以设置2个区段**。默认设定为8个。   1. **区段间距**：相邻俩个工作区段/单元的统一间距。 2. 单位：英寸（英制/美制）或厘米（公制），默认值为20.0cm/8.0inch。 3. 输入范围为：1.0~6553.5cm或0.4~2580.0inch。支持小数点后1位。 4. 除了统设置一间距外，用户也可以单独修改每个区段的宽度。方式是在区段编号下方输入该区段的宽度。 5. **总作业宽度**：所有区段宽度总和。不可编辑，自动计算。单位：英尺+英寸（英制/美制）或米（公制）。支持小数点后3位。 6. **施肥区段数量:** 播种和施肥采用双通道控制。施肥区段的数量等于施肥电机数。默认为2个（本版本只支持两个）。施肥区段的宽度为总宽度的一半。 | ![](data:image/png;base64...)  区段设置 |

3.1.3.2 **种子设置 Seed**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 配置种子 |  |
| **触发入口** | 设置 |  |
| **功能说明** | **种子设置**  种子设置相当于一个种子物料库，用来存储种子配置。  **种子文件管理**  复用喷洒机具文件管理。最多同时存储4种物料。概览信息展示物料名、物料的速率1和速率2。支持编辑、新增以及选中应用。  **种子参数**  点击编辑按钮配置种子参数。   1. 种子名：默认为Seed+编号。最大长度为15个字符，允许0-9，a-Z，"-"以及下划线“\_”。不可重名。 2. 默认步长：播种量一次增加或者减少的百分比,默认2.5%，取值范围0.1%~50.0%。 3. 速率一/速率二：显示速率单位为数量以及距离，数量单位为s/ha,整数，默认为60000和100000,取值范围为【10，000，500，000】。距离的默认值根据播种数量以及区段间距自动计算。距离的单位为cm，保留一位小数，取值范围为【1.0cm,999.0cm】，其余单位自动换算。  |  | | --- | | 用户输入数量时，自动计算距离。输入距离时，自动计算数量。计算公式为： |  1. 种盘种子数：种盘转一圈能排除的种子数量，默认为12，整数，可编辑范围为【1，99】。   **区段独立速率**  精量播种机需要支持配置每一行的速率，以实现疏密行等精细化作业场景。  该功能有一个开关和配置按钮。   * 打开开关表示启用区段独立速率，不再使用速率一和速率二，而是替换为Rm，表示多重速率，同时速率切换按钮置灰。使用Rm速率时： * 主界面无法手动编辑速率（包括间距以及数量） * 点击增减按钮后为所有的区段进行百分比变化 * 主界面播种速率和播种间距展示为平均值。 * 点击配置按钮进入区段速率独立配置界面。默认所有区段填充为速率1的值，直到手动更改。取值范围为【10，000，500，000】。   **提示场景**   1. 种子物料名称重复时弹窗提示：Name already exists. | ![](data:image/png;base64...)  ![](data:image/png;base64...)  种子文件管理  ![](data:image/png;base64...)  种子参数页面  ![](data:image/png;base64...)  区段独立速率配置 |

3.1.3.3 **肥料设置 Fertilizer**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 配置肥料 |  |
| **触发入口** | 设置 |  |
| **功能说明** | **肥料设置**  肥料设置相当于一个肥料物料库，用来存储肥料名、速率以及校准值。  **肥料文件管理**  复用喷洒机具文件管理。最多同时存储4种物料。概览信息展示物料名、物料的速率1和速率2。  **肥料参数**   1. 肥料名：默认为Fertilizer+编号，不可重名。 2. 默认步长：排肥量一次增加或者减少的百分比,默认2.5%，取值范围0.1%~50.0%。 3. 速率一+/速率二：显示速率单位为重量/面积，重量保留一位小数，默认为10.0kg/ha和20.0kg/ha，取值范围为0.1~6553.5kg，其余单位自动换算。 4. 校准重量：对应的是每一转得到的肥料重量。保留三位小数，单位是g，默认为10.000g，其余单位自动换算。   **肥料校准**  校准的作用是得到施肥电机转速传感器每一转倒出的肥料的重量。点击按键后进入校准流程。**只有停止作业时才可以开始校准！否则告警提示。**   1. 第一页   用户输入校准过程中涉及到的一些参数。   1. 测试速度：假定的车辆行驶速度，单位为km/h，保留一位小数，默认为2.6km/h，可输入范围为[0.1,26.0km/h] 2. 测试速率：假定的物料施用速率。默认使用该物料速率1的值，取值范围同施肥速率的取值范围。 3. 测试时间:测试持续的时间，时间越长结果越准确。单位为min，整数，默认为1.0min，取值范围为【0.5，10.0min】。 4. 估计重量：根据以上参数和默认校准重量自动计算，单位为kg，保留三位小数。 5. 预给料：点击后，让所有电机旋转一周，消除空转对校准结果带来的误差。预给料结束后，关闭电机。该按钮变为绿色。再次点击后会重新触发一次效果。   ![](data:image/png;base64...)   1. 第二页   开始、结束校准，以及填写称重   1. 开始/停止：点击开始将会启动施肥电机，以进度条的方式展示已校准时间和总时间，同时展示当前电机的转速和预测重量。再次点击该按钮或者满足测试时间后，关闭电机，重置进度条并且展示收集重量字段，让用户手动填写。 2. 称重重量：用户在此处输入刚才排出的物料重量，单位为kg，默认为空，保留三位小数。可输入范围为【0.001,999.000kg】。默认为0.001。 3. 第三页   根据收集到的种量计算新的校准值。   1. 新校准值：根据电机转数以及称重量计算。单位为g，保留三位小数。 2. 百分比偏移量：|（估计重量-收集重量）/估计种量\*100%|。保留两位小数。 | ![](data:image/png;base64...)  肥料文件管理  ![](data:image/png;base64...)  肥料参数  ![](data:image/jpeg;base64...)  ![](data:image/png;base64...)  校准页面一  ![](data:image/png;base64...)  校准页面2  ![](data:image/png;base64...)  校准页面3 |

3.1.3.4 **电机设置 Motor**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 配置播种电机以及施肥电机的相关参数 |  |
| **触发入口** | 设置-电机设置 |  |
| **功能说明** | **电机设置**  在此处配置播种电机以及施肥电机的物理参数。  **播种电机**   1. 传动比：可以输入电机和执行各自的齿数，整数，默认都为24。输入范围为：【1，99】。传动比计算公式为：执行齿轮齿数/电机齿轮齿数。 2. 额定转速：可以输入电机的额定转速，范围为【1-66535】rpm，默认为200rmp。 3. 转速传感器系数RPM：配置电机转一圈转速传感器传出的读数。整数，默认为6,取值范围为【1，99】。   **施肥电机**   1. 传动比：可以输入电机和执行各自的齿数，整数，默认都为24。输入范围为：【1，99】。传动比计算公式为：执行齿轮齿数/电机齿轮齿数。 2. 额定转速：可以输入电机的额定转速，范围为【1-66535】rpm，默认为200rmp。 3. 转速传感器系数RPM：配置电机转一圈转速传感器传出的读数。整数，默认为6,取值范围为【1，99】。   **电机调试页面**  播种电机和施肥电机增加电机调试按键，点击后进入电机调试页面。展示所有处于预设的播种电机ID区间/施肥电机ID区间的电机。  ![](data:image/png;base64...)  入口   * 电机ID增加偏移，始终从1开始，与其控制的区段一一对应。展示顺序从小到大。 * 同时，如果电机断联（没有检测到该电机ID），则将其ID置红（或者其它方式进行标记）。   同时每个电机ID都有一个旋转方向设置按钮，以及一个试转按钮。   1. 旋转方向按钮：默认为forward，也就是顺时针转向，点击后切换为逆时针旋转。 2. 试转按钮：点击后，该电机以额定转速进行旋转，直到再次点击该按键，或者是退出该页面时。电机静置、以及旋转时，ICON有不同状态进行区分。 | ![](data:image/png;base64...)  电机设置首页  ![](data:image/png;base64...)  播种/施肥电机设置  ![](data:image/png;base64...)  调试界面 |

3.1.3.5 **料箱设置 Hopper**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 配置肥料箱 |  |
| **触发入口** | 设置 |  |
| **功能说明** | **料箱设置**  料箱设置可以配置肥料的重量,以便进行余料计算。精量播种机种子按粒排出，且种箱独立，不用进行种箱设置。  默认有2个肥料箱，分别是肥料箱1和肥料箱2。点击后进入对应的肥料箱设置界面。  **肥料箱设置**：   1. 剩余种量 Balance：不可编辑，初始值为500.00kg。不超过65535.00kg。 2. 余料置0：剩余重量右侧放置置0按钮，点击后将余料置为0.00。 3. 补充量 Supplement：默认为0.00kg，取值范围为0.00~65535.00kg, 用户可以自行输入料斗中补充的重量，点击Add后将补充量增加到余量中，生成新的余量，同时将补充量置为0.00。  |  | | --- | | 补充余料后重置剩余百分比为100% |  1. 余量预警 Alert：单位有%以及kg。默认选择百分比方式。当余料低于设定值时，对应料箱可以通过变成黄色进行预警。  * 只有料箱一有此设置项，所有料箱共用告警阈值 * 单位为%时：整数。默认值为20%。 * 单位为重量时，保留一位小数。默认值为10.0kg。   **料箱排空**   |  |  | | --- | --- | | 点击右侧排空软键后，出现二次确定界面，点击继续后，所有施肥电机以额定转速自转，余料排出，排空后再次点击结束余料排空模式，并将余料置为0。 | ![](data:image/png;base64...) |   **注意**   1. 只有停止作业时才可以进行排空操作。否则告警提示。 2. 排空模式时电机启动不受机具位置的限制，也不会触发报警掩码。 3. 退出该页面自动结束排空操作。 | ![](data:image/png;base64...)  肥料箱概览  ![](data:image/png;base64...)  肥料箱参数  ![](data:image/png;base64...) |

3.1.3.6 **几何设置 Geometry**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 配置机具的几何参数 |  |
| **触发入口** | 设置 |  |
| **功能说明** | **几何参数设置 (Geometry)**  需要分别配置FUN-1和FUN-2的几何关系。通过翻页按键切换  **播种几何 (Seeding Geometry) —— *对应 FUN-1***   1. 悬挂方式：拖挂/三点悬挂/前悬挂。 2. 参数A：连接器相对于连接参考点在Y方向上的偏移量。可编辑区间为：[-65535, 65535]mm。默认0m。 3. 参数B: 工作臂相对于设备参考点在X方向上的偏移量。可编辑区间为：[-65535, 65535]mm。默认2.00m 4. 参数C（拖挂特有）:连接器相对于连接参考点在X方向上的偏移量。可编辑区间为：[-65535, 65535]mm。默认3.50m。 5. SC on time(开启延迟): 种子从排种器落到地面的时间。单位为s，保留2位小数，默认为2.00s，取值范围为【0.00，6553.50】 6. SC off time(关闭延迟): 停止指令发出到不再落种的时间。单位为s，保留2位小数，默认为2.00s，取值范围为【0.00，6553.50】   **施肥几何 (Fertilizer Geometry) —— *对应 FUN-2***   1. 悬挂方式、A、C参数同播种几何，不可编辑。 2. 参数B:工作臂相对于设备参考点在X方向上的偏移量。可编辑区间为：[-65535, 65535]mm。默认1.90m。 3. SC on time(开启延迟): 肥料从管道到达地面的时间。单位为s，保留2位小数，默认为1.00s，取值范围为【0.00，6553.50】 4. SC off time(关闭延迟): 停止指令发出到不再落肥的时间。单位为s，保留2位小数，默认为1.00s，取值范围为【0.00，6553.50】   **注意：**  延迟补偿展示系统推荐值。 | |  |  | | --- | --- | | ![](data:image/png;base64...)  ![](data:image/png;base64...)  ![](data:image/png;base64...) | ![](data:image/png;base64...)  ![](data:image/png;base64...)  ![](data:image/png;base64...) | |

3.1.3.7 **系统设置 System Settings**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 用于进行精量播种机参数设置和非常用功能的调试 |  |
| **触发入口** | 主界面设置按键 |  |
| **功能说明** | **系统设置**  系统设置分为“设备状态”、“总量”、“速度设置”、“单位”、“版本信息”、“功能许可”、“演示模式”7个部分。 | ![](data:image/png;base64...) |
|  | **系统设置--设备状态**  设备状态展示了当前连接的所有VCU的电压、温度、硬件ID、Board ID、SN。  可以通过翻页按键在不同的VCU之间切换。 | ![](data:image/png;base64...) |
|  | **系统设置--总量**  总量包含生命总量以及任务总量，用于统计机具不同时间范围的总工作量。点击后默认展示生命总量，可以通过右侧软键在生命总量和任务总量中切换。  **生命总量**  记录机具在全时间段的总工作量。  工作时间：按下开始按键后即开始统计，按下停止按键后停止统计，单位为小时/h，保留一位小数。  作业面积：单位为ha，跟随系统变化，保留一位小数。  作业距离：单位为km，跟随系统变化，保留一位小数。  播种量：种子计量传感器统计得到的种子数量，单位为k（1000粒），保留一位小数。  施肥量：施肥电机工作时统计得到的工作面积，计算公式为：电机转数\*标定肥料重量。 保留一位小数。  **任务总量**  任务总量界面目前仅展示当前执行的任务的任务总量，开启工作后重置任务总量进度，记录新的任务总量。  \*以上面积单位，重量/面积单位都是跟随系统变化。 | ![](data:image/png;base64...)  生命总量  ![](data:image/png;base64...)  任务总量 |
|  | **系统设置--速度配置**  **速度源**  用于设置系统使用的速度信号来源。目前支持的速度源如下：   1. 地轮车速（65096 Wheel-based Speed and Distance，1862 Wheel-based m achine speed） 2. 地面车速（65097 Ground-based Speed and Distance，1859 Ground-based machine speed） 3. J1939 GPS 速度源(PGN65256)（Navigation-Based） 4. 模拟车速（Simulated） 5. 没有外部速度源输入时，可以在控制设置界面启用“模拟车速”。默认模拟车速为3.6km/h，可设置区间为[0.1, 36.0]km/h。 6. 启用模拟车速后，将根据恒定的模拟车速进行速率控制。 7. 启用模拟车速后，若系统未接收到（正确的）速度源，不触发告警掩码。 | ![](data:image/png;base64...)  速度设置 |
|  | **系统设置--单位**  根据VT连接的操作系统的系统设置自动同步单位的公、英、美制要求并展示。   |  |  | | --- | --- | | **单位公英美制** | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **距离单位**  公制：km  英制&美制：mi | ![](data:image/png;base64...) |   **速度单位**  公制：km/h  英制&美制：mph  **播种间距单位**  公制：cm  英制&美制：in  **作业宽度&几何参数单位**  公制：m  英制&美制：ft   |  |  | | --- | --- | | **面积单位**  公制：ha  英制&美制：ac | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **重量单位**  公制：kg  英制&美制：lb | ![](data:image/png;base64...) |  |  |  | | --- | --- | | **温度单位**  公制：摄氏温度 ℃  英制&美制：华氏温度 ℉ | ![](data:image/png;base64...) |   **~~数量单位~~**  ~~公制&英制&美制：s&k，k=1000s~~  速度：速度源传输使用m/s，界面显示使用用户手动设定的km/h或mph。 | ![](data:image/png;base64...) |
|  | **系统设置-版本信息**  该界面展示ISOBUS VCU的各项版本信息。   * 系统名称：精准播种系统（FJD Precision Planter）跟随SN变化。 * VT/UT版本 * TC版本（TC各项子功能版本） * 硬件版本 * 软件版本 | ![](data:image/png;base64...) |
|  | **系统设置-Feature license**  该界面展示各ISOBUS功能的激活以及启用状态。以及用户可以在此处输入激活码激活对应功能。  该版本默认激活并开启TC-SC功能。 | ![](data:image/png;base64...) |
|  | **系统设置--其它**  该界面用于进行告警开启、关闭的设置：   * 速度源警告 No speed signal，默认为开; * 料箱警告 Tank empty，默认为开; * 电机告警 Motor detect：一键开关所有电机连接状态的告警，默认为开 | ![](data:image/png;base64...) |
|  | **系统设置--演示模式**  在系统设置页面中，增加演示模式选项。  默认关闭，开启后   1. 机具位置：始终为放下 2. 所有区段只有开启和关闭两种状态 3. 所有电机的实际转速等于目标转速，在此基础上计算播种量以及施肥量 4. 模拟器模式下自动解锁并启用所有的ISOBUS功能 5. 模拟器模式下工作量不计入生命总量，任务总量正常清空 | ![](data:image/png;base64...) |

3.1.4 **报警掩码 Alarm**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 作业过程中将安全隐患或影响作业性能的错误以明确的告警展示出来 |  |
| **触发入口** | 自动弹窗 |  |
| **需求说明** | **报警掩码展示策略**  报警掩码展示层级需要结合报警掩码的优先级。按优先级从上到下进行展示，多层报警掩码同时存在时，点击一次ACK按键同时消除所有告警。优先级为下表的展示顺序。 |  |
|  | **硬件故障**  当VCU电压过高、电压过低或温度过高时，进行弹窗式警报。 | ![](data:image/png;base64...) |
|  | **语言不匹配**  触发式告警,若终端系统使用的语言不在VT可用语言列表内，则进行弹窗警告语言不支持“Language not supported”。在终端系统中将语言切换为VT支持的语言后，弹窗警告消失，VT使用终端系统选中的语言进行展示。若通过ACK键清除，清除后VT使用默认语言（英语）进行展示。 | ![](data:image/png;base64...) |
|  | **无速度信号**  若持续3s都无法从CAN总线上读取速度信号，则进行弹窗警告无速度源“No Speed Signal”。  再次获取速度源后，弹窗警告消失。若通过ACK键清除，清除后通过VT窗口中的报警⚠图标进行告警提示。 | ![](data:image/png;base64...) |
|  | **电机断连告警**  触发式告警，检测不到播种电机ID时告警：“Seeder Motor Lost：1，2，3”。允许开始作业。但每次点击开始作业按钮，都触发此告警。  检测不到对应的施肥电机时触发告警：“Fertilizer Motor 1/2 Lost”。允许开始作业。但每次点击开始作业按钮，都触发此告警。（如果有一个施肥电机就检测一号电机，2个施肥电机就都检测，没有电机就不检测） |  |
|  | **堵种告警**  在区段开启时，目标速率不为0的情况下，如果持续收到漏种信号3s，则进行告警。 |  |
|  | **料箱警报**  触发式告警,当肥料箱对应的料位传感器给出无料信号时，进行告警报。该警报可以通过ACK键清除。  料箱物料量量低于余量预警值时，对应的柱状图需要有颜色变化等提示。 |  |

3.1.5 **兼容FJD和SVEA的品牌标识（Logo及文字）**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| **【需求点】根据SN区分展示品牌信息**  根据VCU硬件SN号（可以取其中具有明显品牌定义号段，如FJ或SVEA），展示不同品牌的品牌标识。   |  | | --- | | FJD VCU SN：**FJ**TK1A123100001ZC  SVEA VCU SN：**SVEA**FS10025200001ZC | |  |
| **【需求点】SVEA Logo替换**   1. 使用SVEA VCU时，将系统展示的品牌logo换成SVEA的Logo。 |  |
| **【需求点】系统名称替换**   1. 使用SVEA VCU时，将系统名称更换为SVEA Precision Planter。 2. 使用FJD VCU时，系统名称为FJD Precision Planter。 | ![](data:image/png;base64...) |

3.2 **作业控制 Operation Control**

|  |  |  |
| --- | --- | --- |
| **功能说明** | 规定了作业过程中的自动化控制 |  |
| **流程图** |  |  |
| **需求说明** | **作业控制**  **手动模式**  开始作业后，当机具放下时：   1. 施肥电机进入工作状态，根据车速进行转速调整。 2. 播种通道，重新打开之前打开的区段。用户可以手动进行开启和关闭。如果区段保被手动关闭，则不会打开对应的播种电机。   当机具抬起时，自动关闭所有的播种区段以及施肥电机。  **自动模式TC-SC**   |  | | --- | | 如果没有开启TC-SC则无法切换到自动模式。 |   开始作业后，当机具放下时：   1. 施肥电机由终端接管 2. 播种区段由终端接管。   当机具抬起时，自动关闭所有的播种区段以及施肥电机。  **模式切换：**   1. 自动/手动模式断电保存。 2. 从自动模式切换到手动模式，原来的区段开关状态保持不变。 3. 从手动模式切换到自动模式，由TC接管。 |  |
|  | **电机转速计算**  当作业开始后，根据实时车速等，调整电机的转速。  **播种电机转速计算：**  需要单独计算每一行的电机转速。  ![](data:image/png;base64...)   |  | | --- | | 其中  ，单位为  ：种盘穴数  ：柱距，单位 |   **施肥电机转速计算：**  ![](data:image/png;base64...)   |  | | --- | | 其中  :施肥电机转速，单位为  ：区段宽度，单位为  ，单位为  ：亩用肥量，单位为  ：校准重量，单位为  \*系统中记录的单位是，需要换算 | |  |

3.3 **ISO Name**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| 【制造商代码 Manufacturer code】   |  | | --- | | FJD：1390  SVEA：1466 |   【制造商名称 Manufacturer Name】   |  | | --- | | FJD：FJ Dynamics International Limited  SVEA：Sveaverken Svea Agri AB | | ![](data:image/png;base64...)  ![](data:image/png;base64...) |
| 【身份编码 Identity number】  通过SN年月+流水号转换为21bit身份编码（年-4bit，月-4bit，流水号-14bit）。   |  | | --- | | FJD VCU SN：FJTK1A1**23100001**ZC  SVEA VCU SN：SVEAFS100**25200001**ZC | | ![](data:image/png;base64...) |
| 【零件编号 Part Number】   |  | | --- | | FJD VCU SN：FJTK1**A1**23100001ZC  SVEA VCU SN：SVEAFS**100**25200001ZC |   【序列号 Serial Number】   |  | | --- | | FJD VCU SN：FJTK1A1231**00001ZC**  SVEA VCU SN：SVEAFS100252**00001ZC** |   【产品标识码 Product Identification Code】流水号+工厂代码   |  | | --- | | FJD VCU SN：FJTK1A1231**00001ZC**  SVEA VCU SN：SVEAFS100252**00001ZC** |   【产品标识品牌 Product Identification Brand】   |  | | --- | | FJD：FJ Dynamics  SVEA：Sveaverken |   【产品标识型号 Product Identification Model】   |  | | --- | | FJD：D10  SVEA：FS100 | |  |
| 其他组成部分的具体内容见开发定义：  [N1933 VCU-X 上位机（CAN2.0 私有）通讯协议](https://fjdynamics.feishu.cn/docx/Xx4SdOb9PotWYXxuxhkcjW7PnTb#share-Ep6ldPfkQo3evTxawhMcOF92nC2) | ![](data:image/png;base64...) |

3.4 **TC**

3.4.1 **TC-Basic**

|  |  |  |
| --- | --- | --- |
| **功能说明** | TC-BAS功能相关的总量上报 |  |
| **层级入口** | 设置--系统设置--任务  设置--系统设置--版本信息 |  |
| **流程图** | **TC-CORE**   1. 启用VCU的TC功能，VCU完成地址声明 2. 6s内终端下发TC任务消息 3. VCU请求终端TC版本，TC返回消息 4. VCU请求结构标签消息，TC返回消息 5. VCU请求本地标签消息，TC返回消息 6. VCU请求发送对象池 7. VCU发送TP.CM\_RTS（传输协议连接模式请求发送）消息，终端返回CTS（传输协议连接模式清除发送）消息 8. VCU根据[ISO11783-3](https://fjdynamics.feishu.cn/file/boxcn1aF8HpnqPcZbZa827xjSEf)中定义的传输协议传输DDOP（设备描述符对象池） 9. 终端发送确认结束消息   **TC-BAS**   1. VCU发送并激活设备描述符对象池DDOP 2. 完成VCU的设置，终端开始任务，无论终端是否请求任务总量数据，VCU定期（1HZ）上报数据。 | [AEF Protocol.7z.dlpsw](https://fjdynamics.feishu.cn/file/Vtxqb70tEo1jeSx3gfwcxBFJnZb)  TC-BAS认证需要满足两个测试用例：   1. AEF CT Protocol ISO11783 Part 10 TC-CORE Client 20180412.xlsx 2. AEF CT Protocol ISO11783 Part 10 TC-BAS Client 20180712.xlsx |
| **需求说明** | **任务总量**  设置--系统设置增加“任务（Task）”模块。  Task界面目前仅展示当前执行的任务的任务总量，TC Server开启新任务后任务总量清零。关机重启后如TC Server未返回上次存储的任务总量信息，VCU的任务总量清零。  对于 **Device Class: 4 - Planters/Seeders**，需要统计以下5个核心总量（区分物料）：   |  | | --- | | Required Totals：81，82，116，117，119 |  1. **总播种粒数 DDI82**  |  | | --- | | [DDI 82：Application Total Count](https://www.isobus.net/isobus/dDEntity/103) |   计算方式: 通过16路播种传感器的脉冲计数累加得出&根据转速计算得到。上限: 4294967295 (FFFFFFFF)。  DPD:   * A=开发自行定义 * B=0052 * C=2或开发自行定义 * D=16 * E=TOTAL\_COUNT * F=开发自行定义   DVP配置:   * A=开发自行定义 * B=开发自行定义 * C=开发自行定义 * D=开发自行定义 * E=count或者无单位  1. **总施肥量 DDI81**  |  | | --- | | [DDI 81：Application Total Mass in[Kg]](https://www.isobus.net/isobus/dDEntity/102) |   计算方式: 通过2路施肥电机的标定系数与累计转数计算得出。上限: 4294967295 g (FFFFFFFF)。  DPD:   * A=开发自行定义 * B=0051 * C=2或开发自行定义 * D=16 * E=TOTAL\_MASS * F=开发自行定义   DVP配置:   * A=开发自行定义 * B=开发自行定义 * C=开发自行定义 * D=开发自行定义 * E=kg   **作业面积 DDI116**   |  | | --- | | [DDI116 - Total Area](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=116&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=) |   通过作业里程和处于开启状态的区段的总宽度计算得出。上限为4294967295ha（16进制的ffffffff）。只统计播种的。  DPD：   * A=开发自行定义 * B=0074 * C=2或开发自行定义 * D=16 * E=TOTAL\_AREA * F=开发自行定义   DVP：   * A=开发自行定义 * B=开发自行定义 * C=开发自行定义 * D=开发自行定义 * E=ha   **行驶里程 DDI117**   |  | | --- | | [DDI117 - Effective Total Distance](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=117&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=) |   通过车速和工作时间计算得出。上限为4294967295km（16进制的ffffffff）。只要开始作业，无论有无区段打开都统计并计算。  DPD：   * A=开发自行定义 * B=0075 * C=2或开发自行定义 * D=16 * E=TOTAL\_DISTANCE * F=开发自行定义   DVP：   * A=开发自行定义 * B=开发自行定义 * C=开发自行定义 * D=开发自行定义 * E=km   **作业时长 DDI119**   |  | | --- | | [DDI119 - Effective Total Time](https://www.isobus.net/isobus/dDEntity/index?DDEntity%5BDDIdentifier%5D=119&DDEntity%5BDeviceClassID%5D=&DDEntity%5BShowRequests%5D=0&DDEntity%5BsysUnitID%5D=&DDEntity%5BShowAttachmentsOnly%5D=0&DDEntity%5BDefinition%5D=) |   系统自动统计。上限为4294967295h（16进制的ffffffff）。  DPD：   * A=开发自行定义 * B=0077 * C=2或开发自行定义 * D=16 * E=TOTAL\_TIME * F=开发自行定义   DVP：   * A=开发自行定义 * B=开发自行定义 * C=开发自行定义 * D=开发自行定义 * E=h | |  | | --- | | A task total is controllable by the TC, i.e. when a task is started, the TC can set the value of this total to continue counting from. |   ![](data:image/png;base64...)  ![](data:image/png;base64...) |
|  | **生命总量**   |  | | --- | | A lifetime total is not controllable by the TC and can only be requested and stored in the data transfer file set. |   Lifetime Totals部分展示VCU第一次投入使用至今的任务数据累加值，作业过程中自动累加，关机重启后生命总量不清零。   * [总施肥量: **DDI 266** - Lifetime Total Mass](https://www.isobus.net/isobus/dDEntity/321) * [总播种粒数: **DDI 267** - Lifetime Total Count](https://www.isobus.net/isobus/dDEntity/322) * [总作业面积: **DDI 271** - Lifetime Total Area](https://www.isobus.net/isobus/dDEntity/326) * [总行驶里程: **DDI 272** - Lifetime Effective Total Distance](https://www.isobus.net/isobus/dDEntity/327) * [总作业时长: **DDI 274** - Lifetime Effective Total Time](https://www.isobus.net/isobus/dDEntity/329)   生命总量使用与任务总量不同的DDI上报，对应的设备过程数据**DPD**和**DVP**的属性设定、数值区间与任务总量相同。 | ![](data:image/png;base64...)  ![](data:image/png;base64...)  ![](data:image/png;base64...) |
|  | **总量数据触发机制（trigger methods）**   |  | | --- | | ISO11783-10 6.8 Data exchange on the network  When the “Task totals active” bit goes from 0 to 1 or from 1 to 0, all measurements that were specified by the requesting CF that is transmitting this Task Controller Status message shall be stopped by the client. The TC may retrigger the measurements by sending specific Process Data Measurement commands or by sending the default data logging trigger. | |  |

3.4.2 **TC-SC**

|  |  |  |
| --- | --- | --- |
| **功能说明** | TC-SC功能相关的参数设置 |  |
| **层级入口** | 设置--系统设置--任务  设置--系统设置--版本信息 |  |
| **流程图** | 1. VCU 请求终端 TC 版本。 2. TC 返回消息。并上报可控区段数量 3. VCU 上报 DDOP（包含两个 FUN 对象）。 4. TC 激活连接，分别读取 Seed 和 Fert 的几何参数。 | [AEF Protocol.7z.dlpsw](https://fjdynamics.feishu.cn/file/Vtxqb70tEo1jeSx3gfwcxBFJnZb)  TC-SC认证需要满足一个测试用例：   1. AEF CT Protocol ISO11783 Part 10 TC-SC Client 20190905.xlsx |
| **需求说明** | **设备描述符对象池DDOP构建**  与单通道喷洒机不同，多通道播种机必须构建**分支结构**。  ![](data:image/png;base64...)  **DDOP 树状结构图**   * **DVC-1** (设备: Precision Planter) * **DET-0** * **CNN设备连接器** * **FUN-1** (功能: **Seeding**) * **BIN-1** (料箱: 种子) * **SCT-1 ... SCT-16** (播种区段) * **FUN-2** (功能: **Fertilizing**) * **BIN-2** (料箱: 肥料) * **SCT-1，2** (施肥区段)   **详细对象定义 (严格对照 DDI)**  **根设备 (DVC)**   * A=：DeviceId，Device 的唯一标识符。此处使用“A=DVC1或开发自行定义”。 * B：DeviceDesignator，设备标识符。此处使用“B=ISOBUS\_Planter”。 * C：DeviceSoftwareVersion，设备软件版本。此处使用“C=当前软件版本，如1.0.0”。 * D：ClientNAME，TC client设备NAME。此处使用“D=开发自行定义”。 * E：DeviceSerialNumber，由客户端表示的设备或机器的特定制造商序列号。此处使用“E=VCU实际SN”。 * F：DeviceStructureLabel，设备描述符结构标签。此处使用“F=开发自行定义”。 * G：DeviceLocalizationLabel，设备描述符本地标签。此处使用“G=开发自行定义”。   **设备元素 DET**   * A：DeviceElementId，DeviceElement 的唯一标识符。此处使用“A=DET1或开发自行定义”。 * B：DeviceElementObjectId，设备描述符内的唯一 ObjectID。此处使用“B=开发自行定义”。 * C：DeviceElementType，1=设备，2=功能，3=料箱，4=节段，6=连接器。此处根据设备元素实际类型使用对应的编号。 * D：DeviceElementDesignator，设备元素标识符。此处使用“D=开发自行定义，如DEVICE”。 * E：DeviceElementNumber，DeviceElement 唯一编号。用于区分同类的设备元素。此处使用“E=开发自行定义”。 * F：ParentObjectId，父 DeviceElement 或 Device 对象 ID。此处使用“F=开发自行定义”。   **连接器CNN**   1. Offset X：连接器相对于连接参考点在X方向上的偏移量。对应实际几何参数为**C1**。可编辑区间为：[-65535, 65535]mm。 [DDI134 - Device Element Offset X](https://www.isobus.net/isobus/dDEntity/900) 2. Offset Y：连接器相对于连接参考点在Y方向上的偏移量。对应实际几何参数为**A1。**可编辑区间为：[-65535, 65535]mm [DDI135 - Device Element Offset Y](https://www.isobus.net/isobus/dDEntity/137) 3. Connector Type：使用设备属性DPT描述连接类型。对应几何参数中的连接类型 Connector Type。 [DDI157 - Connector Type](https://www.isobus.net/isobus/dDEntity/767)   **功能 1：播种 (DET - FUN 1)**   1. Actual Work State：VCU上报的本工作臂的实际工作状态，此状态与DET-0的 Actual Work State 保持一致。 2. Actual Working Width：工作臂实际宽度，为所有区段宽度总和。[DDI67 - Actual Working Width](https://www.isobus.net/isobus/dDEntity/104) 3. Section Control State：区段控制状态，分为手动（Bit 0-1: 00 = manual/off）和自动（Bit 0-1: 01 = auto/on）。[DDI160 - Section Control State](https://www.isobus.net/isobus/dDEntity/181) 4. Actual Condensed Work State：从低位到高位统一上报沿车辆行驶方向从左向右的各个区段的实际工作状态。每个区段的开关状态使用2位表示（00 = disabled/off , 01 = enabled/on）。[DDI161 - Actual Condensed Work State (1-16)](https://www.isobus.net/isobus/dDEntity/183) 5. Setpoint Condensed Work State：从低位到高位统一接收TC Server下方的沿车辆行驶方向从左向右的各个区段的设定点工作状态。每个区段的开关状态使用2位表示（00 = disabled/off , 01 = enabled/on）。[DDI290 - Setpoint Condensed Work State (1-16)](https://www.isobus.net/isobus/dDEntity/345) 6. Offset X：工作臂相对于设备参考点在X方向上的偏移量。可编辑区间为：[-65535, 65535]mm。对应几何参数中的**B1**。 [DDI134 - Device Element Offset X](https://www.isobus.net/isobus/dDEntity/900) 7. Offset Y：工作臂相对于设备参考点在Y方向上的偏移量。不使用该项。 [DDI135 - Device Element Offset Y](https://www.isobus.net/isobus/dDEntity/137) 8. SC Turn On Time：区段打开使用的时间。 [DDI205 - SC Setpoint Turn On Time](https://www.isobus.net/isobus/dDEntity/926) 9. SC Turn Off Time：区段关闭使用的时间 [DDI206 - SC Setpoint Turn Off Time](https://www.isobus.net/isobus/dDEntity/927) 10. **“节段”类型的设备元素SCT** 11. DDOP中存在多个SCT，代表多个区段（该版本最多支持16个区段） 12. Actual Working Width：每个区段的区段宽度。[DDI67 - Actual Working Width](https://www.isobus.net/isobus/dDEntity/104) 13. Offset Y：各区段中心点相对于设备参考点在Y方向上的偏移量。系统根据各区段的宽度自动计算。 [DDI135 - Device Element Offset Y](https://www.isobus.net/isobus/dDEntity/137) 14. **“料箱”类型的设备元素BIN**   DDOP中存在一个BIN，代表一种速率控制器   1. Setpoint Rate：VCU接收TC Server下发的设定点速率值。外部输入的速率值上下限为[0, 655350]，当外部输入值超出该区间，则使用区间极限值。如无外部输入的速率值，则使用速率设置中的目标速率。[DDI11 - Setpoint Count Per Area Application Rate](https://www.isobus.net/isobus/dDEntity/24) 2. Actual Rate：实际速率。VCU上报的实际速率值，[DDI12 - Actual Count Per Area Application Rate](https://www.isobus.net/isobus/dDEntity/119) 3. (Prescription Control State)：处方控制状态，当前不支持此功能，不传输此DDI。[DDI158 - Prescription Control State](https://www.isobus.net/isobus/dDEntity/203) 4. Actual Cultural Practice (1)：实际农艺类型。本工作臂使用农艺类型为 2=Sowing and Planting 播种和种植。[DDI179 - Actual Cultural Practice](https://www.isobus.net/isobus/dDEntity/205)   **功能 2：施肥 (DET - FUN 2)**   1. Actual Work State：VCU上报的本工作臂的实际工作状态，此状态与DET-0的 Actual Work State 保持一致。 2. Actual Working Width：工作臂实际宽度，为所有区段宽度总和。[DDI67 - Actual Working Width](https://www.isobus.net/isobus/dDEntity/104) 3. Section Control State：区段控制状态，分为手动（Bit 0-1: 00 = manual/off）和自动（Bit 0-1: 01 = auto/on）。[DDI160 - Section Control State](https://www.isobus.net/isobus/dDEntity/181) 4. Actual Condensed Work State：从低位到高位统一上报沿车辆行驶方向从左向右的各个区段的实际工作状态。每个区段的开关状态使用2位表示（00 = disabled/off , 01 = enabled/on）。[DDI161 - Actual Condensed Work State (1-16)](https://www.isobus.net/isobus/dDEntity/183) 5. Setpoint Condensed Work State：从低位到高位统一接收TC Server下方的沿车辆行驶方向从左向右的各个区段的设定点工作状态。每个区段的开关状态使用2位表示（00 = disabled/off , 01 = enabled/on）。[DDI290 - Setpoint Condensed Work State (1-16)](https://www.isobus.net/isobus/dDEntity/345) 6. Offset X：工作臂相对于设备参考点在X方向上的偏移量。可编辑区间为：[-65535, 65535]mm。对应几何参数中的**B1**。 [DDI134 - Device Element Offset X](https://www.isobus.net/isobus/dDEntity/900) 7. Offset Y：工作臂相对于设备参考点在Y方向上的偏移量。不使用该项。 [DDI135 - Device Element Offset Y](https://www.isobus.net/isobus/dDEntity/137) 8. SC Turn On Time：施肥区段打开使用的时间。 [DDI205 - SC Setpoint Turn On Time](https://www.isobus.net/isobus/dDEntity/926) 9. SC Turn Off Time：施肥区段关闭使用的时间 [DDI206 - SC Setpoint Turn Off Time](https://www.isobus.net/isobus/dDEntity/927) 10. **“节段”类型的设备元素SCT** 11. DDOP中存在多个SCT，代表多个区段（该版本只有2个施肥区段） 12. Actual Working Width：每个区段的区段宽度。[DDI67 - Actual Working Width](https://www.isobus.net/isobus/dDEntity/104) 13. Offset Y：各区段中心点相对于设备参考点在Y方向上的偏移量。系统根据各区段的宽度自动计算。 [DDI135 - Device Element Offset Y](https://www.isobus.net/isobus/dDEntity/137) 14. **“料箱”类型的设备元素BIN**   DDOP中存在一个BIN，代表一种速率控制器   1. Setpoint Rate：VCU接收TC Server下发的设定点速率值。外部输入的速率值上下限为[0.0, 6553.5]，当外部输入值超出该区间，则使用区间极限值。如无外部输入的速率值，则使用速率设置中的目标速率。[DDI6 - Setpoint Mass Per Area Application Rate](https://www.isobus.net/isobus/dDEntity/21) 2. Actual Rate：实际速率。VCU上报的实际速率值，[DDI7 - Actual Mass Per Area Application Rate](https://www.isobus.net/isobus/dDEntity/119) 3. (Prescription Control State)：处方控制状态，当前不支持此功能，不传输此DDI。[DDI158 - Prescription Control State](https://www.isobus.net/isobus/dDEntity/203) 4. Actual Cultural Practice (1)：实际农艺类型。本工作臂使用农艺类型为 1=Fertilizing。[DDI179 - Actual Cultural Practice](https://www.isobus.net/isobus/dDEntity/205) | ![](data:image/png;base64...)  多通道DDOP结构  ![](data:image/png;base64...)  几何定义  ![](data:image/png;base64...)  ![](data:image/png;base64...) |

3.5 **OTA**

|  |  |  |
| --- | --- | --- |
| **功能说明** | OTA（Over-the-Air）升级用于远程更新设备固件、软件和配置文件，提升效率并支持大规模部署 |  |
| **触发入口** | 系统升级 |  |
| **详细需求** | **精量播种机ISOBUS VCU OTA**  采用OTA流程，合入OTA模块，与其余ISOBUS VCU模块的OTA方式一致.   1. 版本号：1.0.0.X()，X从1开始 2. 名称/识别标识符：VCUP 3. 全称：ISOBUS VCU Planter | ![](data:image/png;base64...) |

4. **需求池 Requirement pool**

|  |  |
| --- | --- |
| 需求说明 | 协议内容/原型 |
| 1. ~~单粒率：一次只有一粒种子通过传感器的比例。~~  |  | | --- | | ~~根据种盘转速以及种盘种子数，可以计算出一个排种的时间窗口。则单粒率为，传感器信号仅触发一次的周期数，占总周期数的比例。区段打开的5s后才显示计算结果。~~ | |  |
| 1. 播种量偏移值 2. 播种量偏移值=实际播种量多于或者少于预计播种量的百分比，以条形图展示，上下限范围为【-50%，50%】，低于预警值显示为黄色，高于预警值显示为红色，并告警。  |  | | --- | | 预警值为用户手动设置的一个阈值。 |  1. 在开始作业后，区段总播种量>=100 seeds后，才会开始统计，以避免在作业初期出现较大的浮动。 2. 作业过程中，区段关闭不会将播种量数据重置。结束作业后，将播种量数据全部清空。 |  |
| **机具设置**  位置传感器类型  位置传感器类型可以选择为None、电流型和电压型。如果选择None，则不会展示以下内容。  传感器校准  用户将机具放下至工作位置，点击校准按键后，记录下此时对应的电流、电压值，并显示出来。该值对应机具0%的位置，也就是完全放下。  用户将机具抬起至停止位置，点击校准按键后，记录下此时对应的电流、电压值，并显示出来。该值对应机具100%抬起的位置，也就是完全抬起。  机具抬升阈值  默认值50%，可编辑范围为【1%，99%】。低于该阈值认为机具放下了，高于该阈值认为机具抬起了。  机具位置计算  机具抬升百分比和电流、电压值呈线性关系，默认以50%为分界线，在0-50%范围内，认为机具放下（工作状态），在50%-100%的位置，认为机具处于抬起状态（非工作状态）。 | ![](data:image/png;base64...) |
| **软键操作**  该设置页面也包含一些软键，用来对物料进行增删改查以及为每一行配置不同的速率。   |  |  | | --- | --- | | 1. 编辑：点击编辑后出现物种子名编辑窗口，可以修改物料名。最多支持20个字符。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | 1. 新增：点击新增后，出现种子名编辑窗口，初始采用默认名，用户确认后，将当前物料页面切换为新建物料页面。其余值采用默认值。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | 1. 删除：点击删除后，出现确认弹窗，再次确认后将当前物料删除，并选用列表第一个物料。如果物料列表只剩下一个物料，则隐藏该按键。 | ![](data:image/png;base64...) |  |  |  | | --- | --- | | 1. 为每一行应用不同速率：点击对应按键后，进入到编辑界面，默认全部使用速率1的值。当用户开启该功能后，该速率作为速率3被使用。在主界面可以通过速率切换按钮切换至速率3。如果没有开启则不会切换至速率3。 | ![](data:image/png;base64...) | |  |
| 1. ~~播种偏移量容忍度：超过该阈值，主界面的柱状图将显示为红色，并触发告警。默认为20%，整数，可编辑范围为【5，50%】。~~ |  |
| **控制设置**  当VCU仅支持手动功能时，控制设置仅包含行驶速度限制。  **速度限制：**   1. 用来设置作业告警范围，默认为【1.0，13.0】km/h，设置范围为:0.1~99.9km/h。 2. 存在打开区段时，车速低于最小作业车速超过3s，会进行告警。当车速由低于最小作业速度提升至正常范围内时，消除告警。 3. 存在打开区段时，车速高于最大作业车速超过3s，会进行告警。当车速由高于最大作业速度回落至正常范围内时，消除告警。   **速度警报：**激活、关闭速度告警掩码。默认开启。关闭告警掩码功能时，不会进行告警。  **延迟补偿时间**   * SC on time：区段打开使用的时间。默认值为1000ms。可编辑区间为：[0, 65535]ms。 * SC off time：区段关闭使用的时间。默认值为700ms。可编辑区间为：[0, 65535]ms。 |  |

|  |  |  |  |
| --- | --- | --- | --- |
| 版块 | 功能 | 解释 | 图示 |
| 配置 | 启动斜坡 | 在初始工作时保证足够的播种量 |  |
|  | Task文件夹 | 保存多个Task文件 |  |
|  | 位置传感器校准 |  | ![](data:image/png;base64...) |
|  | 配置几何结构 |  |  |
|  | 校准功能 |  |  |
|  | 工作延迟 |  |  |
|  | 预定给料 | 先将播盘填满 | ![](data:image/png;base64...) |
|  | 多功能显示 | 展示更多信息 | ![](data:image/png;base64...) |

**Reference**

UI：[www.figma.com](https://www.figma.com/design/4XGZzi9yiZ2pPtDLZulWJz/%E7%B2%BE%E5%87%86%E5%96%B7%E6%B4%92?node-id=3298-7589&t=x6nXEiuYBda8Nvtr-1)