---
name: parse-prd
description: >
  解析R2112接收机产品需求文档(PRD)，生成嵌入式侧技术方案。
  触发条件：(1) 用户提供*PRD*.md文件要求分析需求；
  (2) 用户提到"需求解析"、"PRD分析"、"需求分析"；
  (3) 用户要求明确嵌入式侧需要实现什么；
  (4) 作为PRD-to-Code工作流的第一步被调用。
  输入：PRD markdown文件。输出：嵌入式侧技术方案文档。
---

# PRD需求解析

解析产品需求文档，结合fjservice代码框架知识库，输出嵌入式侧技术实现方案。

## 执行流程

### Phase 1: 定位并读取PRD

1. 在 `agent/` 目录下查找匹配 `*PRD*.md` 的文件
2. 读取PRD全文，提取：需求ID、功能名称、目标版本、In Scope列表、接口设计、数据字段定义

### Phase 2: 加载知识库上下文

根据PRD内容按需读取以下文件（不要全部加载，只读相关的）：

- **判断CMD是否已存在** → 读取 `agent/project/ProjectSpec_02_commands.json`，搜索相关关键字
- **判断涉及哪些模块** → 读取 `agent/project/ProjectSpec_03_modules.json`
- **判断硬件交互** → 读取 `agent/project/ProjectSpec_04_hardware.json`
- **了解协议帧格式** → 读取 `agent/project/ProjectSpec_01_architecture.json`
- **查看现有代码实现** → 直接读取对应的 `.c/.h` 源文件

项目知识库索引见 [references/project_knowledge.md](references/project_knowledge.md)。

### Phase 3: 需求分解与判定

对PRD中每个In Scope功能点，逐一判定：

**判定1 — 是否需要新增CMD？**
- "显示XX信息"/"查询XX" → 查询类CMD(0x02xx) 或 主动上报类CMD(0x03xx)
- "设置XX"/"控制XX" → 设置类CMD(0x01xx)
- "实时更新"/"周期上报" → 主动上报类CMD(0x03xx) + 控制CMD(0x01xx)
- 先在ProjectSpec_02_commands.json中确认是否已有可复用CMD

**判定2 — 是否涉及传感器/模组交互？**
- PRD提到具体硬件名称(X5/UM980/K803/IMU/电台/激光等) → 需要：
  1. 确认串口映射（查ProjectSpec_04_hardware.json）
  2. 查阅对应模块源码了解现有实现
  3. 如需新增串口指令，可通过WebSearch查询芯片规格书

**判定3 — 修改范围**
- APP数据交互 → `fj_api.c/h`
- GNSS板卡 → `fj_gnss.c/h` + 板卡驱动(`fj_x5.c`/`fj_um980.c`/`fj_k803.c`)
- IMU → `fj_fssimu_p.c/h` 或 `fj_fssimu_b.c/h`
- 电台 → `fj_radio.c/h`
- 配置持久化 → `fj_config.c/h`
- 屏幕同步 → uiservice通信(Socket 1217)

**判定4 — 最小修改边界**
- 必须明确“为实现该需求最少需要修改哪些文件”
- 必须明确“哪些相邻模块虽然相关，但本次不应修改”
- 如需扩大修改范围，必须在技术方案中写明原因

**判定5 — X5质量指示数据源约束**
- 若需求涉及 X5 质量指示，默认优先使用 `QualityInd`
- 只有需求明确要求 `QualityInd` 不包含的字段时，才允许评估 `RFStatus` 或其他SBF块
- 若需调整 `setSBFOutput`，只能在已有指令上修改 block 列表，不额外新增新的 `setSBFOutput` 指令

### Phase 4: 输出技术方案

按 [references/output_template.md](references/output_template.md) 模板格式，输出技术方案文档。

文档保存路径：`agent/{需求ID}-技术方案-v1.0.md`

技术方案必须包含：
1. 需求概述与嵌入式侧职责边界
2. 变更分析（新增CMD/修改模块/硬件交互）
3. 协议设计（如需新增CMD，含CMD号分配、payload字段定义）
4. 传感器交互方案（如涉及，含指令序列、数据流路径）
5. 实现计划（任务分解、涉及文件、实现顺序）
6. 后续动作（哪些任务调用add-socket-cmd skill，哪些手动修改）
7. 最小修改范围说明
8. 编码规范约束说明（引用 `doc/丰疆智能嵌入式平台C_C++编码规范V1.0.md`）

### Phase 5: 确认与衔接

输出完成后：
1. 向用户确认技术方案是否需要调整
2. 提示下一步动作：
   - 新增CMD → 调用 `add-socket-cmd` skill
   - 修改现有代码 → 直接基于方案修改
   - 需要编译验证 → 调用 `build-fjservice` skill

## 数据流示意

```
PRD文件 → [Phase1: 读取] → [Phase2: 加载知识库] → [Phase3: 需求分解]
                                                          ↓
                                                   [Phase4: 输出技术方案]
                                                          ↓
                                                   [Phase5: 衔接下游skill]
```

## 注意事项

- CMD号分配需避免与现有CMD冲突，查ProjectSpec_02_commands.json确认
- 协议payload设计遵循EB90帧格式，字段使用小端序
- 涉及传感器交互时，优先查看现有驱动代码中是否已有类似实现可复用
- 技术方案中的文件路径使用相对于fjservice目录的路径
- 如PRD涉及多个独立功能点，每个功能点单独分析后合并到一份技术方案
- 后续代码开发默认遵循“最小代码修改原则”，禁止在技术方案未说明的情况下扩大改动范围
- 后续C/C++代码修改默认遵循 `doc/丰疆智能嵌入式平台C_C++编码规范V1.0.md`
- 涉及X5质量指示时，默认仅使用 `QualityInd`，不额外引入 `RFStatus`
- 涉及 `setSBFOutput` 调整时，只允许修改已有指令，不额外新增指令
