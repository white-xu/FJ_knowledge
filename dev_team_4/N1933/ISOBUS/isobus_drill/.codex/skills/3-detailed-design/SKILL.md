---
name: 3-detailed-design
description: Write detailed software design for an approved ISOBUS drill change and save it to `WORKFLOW/DETAILDESIGN/`. Use when the user asks to expand `WORKFLOW/PLAN/*` into file-level, function-level, state-machine, interface, unit-conversion, VT/TC, EEPROM, or build-impact design before coding.
---

# 3 Detailed Design

先读：

- `references/workflow.md`
- `../../../code/代码说明.md`
- `../../../WORKFLOW/README.md`

按下面的规则执行：

1. 本阶段必须把概要设计展开到文件、函数、状态、接口、单位、持久化、验证点级别。
2. 根据改动类型选择读取 `REFERENCE/project-docs` 和 `REFERENCE/project-skills` 中最相关的资料，不要所有文档一起灌入上下文。
3. 如果概要设计仍存在关键缺口，应在详细设计中显式列出阻塞点，而不是假设默认答案。
4. 最终必须落盘到 `../../../WORKFLOW/DETAILDESIGN/`，文件名与输入保持同名。

交付物至少包含：

- 设计范围与约束
- 受影响文件和函数
- 状态流 / 时序 / 接口设计
- 单位 / EEPROM / VT / TC / 构建影响
- 编码前检查清单
