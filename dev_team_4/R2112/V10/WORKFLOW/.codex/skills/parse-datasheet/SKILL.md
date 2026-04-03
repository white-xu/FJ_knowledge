---
name: parse-datasheet
description: >
  解析R2112接收机相关芯片/模组的规格书(datasheet/reference guide)，提取嵌入式开发所需的协议规范、寄存器定义、指令集等关键信息。
  触发条件：(1) 用户提到"规格书"、"datasheet"、"参考手册"、"reference guide"；
  (2) 需要查阅芯片/模组通信协议（SBF/AT/Binary等）；
  (3) parse-prd技术方案中标注需要查阅规格书；
  (4) 涉及新增传感器/模组串口指令的开发。
  支持的模组：Septentrio X5(SBF协议)、UM980(ASCII)、K803(ASCII)、FSS-IMU(AT+Binary)、HX电台(AT)、激光测距(Binary/ASCII)。
---

# 规格书解析

从芯片/模组规格书中提取嵌入式开发所需的协议规范，输出可直接用于编码的技术摘要。

## 规格书位置

- PDF文件存放在 `agent/` 目录下
- 查找模式：`agent/*规格书*.pdf` 或 `agent/*datasheet*.pdf` 或 `agent/*reference*.pdf`

## 执行流程

### Step 1: 定位规格书

根据用户提到的模组名称，在 `agent/` 目录下查找对应PDF：
- X5板卡 → `agent/mosaic-X5-规则书.pdf`
- 其他模组 → 按文件名匹配

### Step 2: 提取关键信息

根据开发需求，从PDF中提取以下类别的信息：

**协议/指令类**：
- 指令格式（帧头、字段、校验）
- 指令参数（类型、范围、默认值）
- 响应格式与错误码
- 配置命令语法

**数据结构类**：
- 数据块/消息的字段定义
- 字段编码规则（位域、枚举、Do-Not-Use值）
- 数据类型映射（u1/u2/u4/i1/i2/i4/f4/f8）

**硬件接口类**：
- 串口配置（波特率、数据位、停止位）
- 引脚定义
- 电气特性

### Step 3: 输出技术摘要

输出格式要求：
1. 提取的信息必须精确到字段级别，包含类型、长度、编码规则
2. 提供可直接用于C代码的结构体定义或解析代码片段
3. 标注关键约束（值范围、Do-Not-Use值、保留字段处理）
4. 如涉及配置命令，给出完整的命令字符串示例

### Step 4: 与现有代码对照

提取信息后，对照项目现有代码：
- 检查 `common/sbf2asc/sbfdef.h` 中是否已有对应结构体定义
- 检查对应驱动文件中是否已有类似解析实现
- 标注可复用的宏定义和工具函数

## 已提取的规范

以下规范已提取并存储在references中，开发时直接引用无需重新读取PDF：

- **X5 SBF协议** → [references/x5_sbf_spec.md](references/x5_sbf_spec.md)
  - setSBFOutput命令格式与stream复用规则
  - QualityInd (Block 4082) 完整字段定义与解析代码
  - RFStatus (Block 4092) Flags/RFBand编码
  - 常用SBF块速查表

## 关键经验规则

1. **setSBFOutput stream复用**：同一stream可通过 `+` 拼接多个SBF块，不需要为每个块单独分配stream
   - 正确：`setSBFOutput,stream3,COM3,Meas3+DOP+QualityInd,sec1`
   - 错误：为QualityInd单独分配stream5
2. **QualityInd已包含主要质量指标**：Overall/Signals/RF Power/CPU/BaseMeas等均在QualityInd中，不需要额外启用RFStatus
3. **Do-Not-Use值处理**：QualityInd的Indicators值为15时表示未知，代码中应映射为0
4. **SBF块通过COM口输出**：配置在哪个COM口输出，就在对应串口的解析函数中处理
