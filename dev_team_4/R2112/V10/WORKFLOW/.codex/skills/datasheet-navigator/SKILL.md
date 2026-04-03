---
name: datasheet-navigator
description: >
  基于仓库本地 datasheet 目录做芯片/模组手册索引、精准检索和开发向信息提取。
  触发条件：(1) 用户提到 datasheet、规格书、参考手册、芯片手册、产品手册；
  (2) 需求涉及获取传感器数据、协议格式、寄存器、AT指令、输出消息、时序、电气接口；
  (3) 需要先在本地 datasheet 中定位相关芯片，再提取可直接用于嵌入式开发的信息；
  (4) 需要判断某个字段、指令、数据流是否已有手册依据。
  优先使用仓库 `datasheet/` 下的本地文档，不先依赖外部搜索。
---

# Datasheet Navigator

用于在当前仓库的 `datasheet/` 目录中定位合适的芯片/模组手册，并按嵌入式开发需要提取精确信息。

## 使用原则

1. 先查本地 `datasheet/`，再考虑外部资料。
2. 先读索引，再读目标手册，避免大范围无关加载。
3. 仅提取和当前开发问题直接相关的章节、字段和约束。
4. 输出时优先给可直接落代码的信息：命令格式、字段定义、寄存器、数据结构、单位、取值范围、异常值。

## 第一步：先读索引

先打开：

- [references/datasheet_index.md](references/datasheet_index.md)

索引里已经整理了当前仓库已有 datasheet，优先按以下维度定位：

- 芯片/模组名
- 功能域：GNSS / IMU / Battery / Charger / Radio / LiDAR / GPIO / I2C / Camera / SPI-UART
- 协议类型：SBF / AT / Binary / ASCII / I2C
- 开发目标：取传感器数据、配串口、查消息格式、查引脚、电源控制、驱动对接

## 第二步：按问题类型定向阅读

如果需求是“获取传感器数据”，优先阅读以下内容：

1. 输出数据格式
2. 消息帧结构
3. 字段定义、单位、比例因子
4. 输出频率或采样率
5. 配置命令 / 寄存器
6. 校验规则
7. 异常值 / 保留值 / Do-Not-Use 值

如果需求是“驱动接线或接口对接”，优先阅读以下内容：

1. 接口类型：UART / I2C / GPIO / SPI
2. 波特率、地址、时序要求
3. 引脚定义
4. 上电时序 / 复位要求
5. 电气限制

如果需求是“已有代码是否正确”，优先阅读以下内容：

1. 代码中对应的命令字或消息名
2. 手册中的字段长度、字节序、缩放关系
3. 现有代码是否遗漏必填字段、状态位或边界值处理

## 第三步：精准读取，不整本通读

推荐做法：

1. 先用 `rg` 搜目标关键字，例如消息名、寄存器名、接口名、命令名。
2. 再用 `sed -n` 读取命中的前后文。
3. 只在确实需要时继续扩展阅读范围。

常见关键词：

- 数据获取：`output` `message` `frame` `payload` `format` `data`
- 串口协议：`UART` `baud` `AT` `command`
- GNSS：`SBF` `NMEA` `QualityInd` `RFStatus`
- IMU：`angle` `roll` `pitch` `yaw` `rate` `calibration`
- I2C/GPIO：`address` `register` `GPIO` `I2C`

## 第四步：输出内容模板

输出时尽量包含：

1. 依据的 datasheet 文件路径
2. 当前问题对应的章节或关键字段
3. 可直接编码的结构/字段说明
4. 需要注意的边界条件
5. 与现有代码的对照结论

如果问题涉及代码实现，继续对照以下内容：

- `project_spec/ProjectSpec_03_modules.json`
- `project_spec/ProjectSpec_04_hardware.json`
- 对应驱动 `.c/.h`

## 已有经验规则

1. X5 质量指示优先看 `QualityInd`，不要默认引入 `RFStatus`。
2. 修改 `setSBFOutput` 时，只改已有指令，不新增新的 `setSBFOutput`。
3. 传感器数据需求优先确认“原始输出是什么”，不要先假设 APP 字段定义就是芯片原生字段。

## 何时结合其他 skill

- 需求解析阶段：结合 `parse-prd`
- 单份手册深挖协议细节：可结合 `parse-datasheet`
- 明确要改协议或 socket 命令：结合 `add-socket-cmd`
