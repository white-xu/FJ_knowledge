---
name: 2-plan-execution
description: Write the overview design and development plan for an approved ISOBUS drill requirement, then save it to `WORKFLOW/PLAN/`. Use when the user asks to turn `WORKFLOW/ANALYSIS/*` into an implementation plan, write a summary design, list impacted files and milestones, or prepare a development plan before detailed design and coding.
---

# 2 Overview Plan

先读：

- `references/workflow.md`
- `../../../code/代码说明.md`
- `../../../WORKFLOW/README.md`

按下面的规则执行：

1. 本阶段输出的是“概要设计 + 开发计划”，不是直接编码。
2. 先参考 `REFERENCE/global-skills/plan-execution` 的可执行计划标准，再结合 `isobus_drill` 的模块边界写成方案。
3. 输入优先来自 `WORKFLOW/ANALYSIS/*`；如果审核报告里仍有阻塞项，先把阻塞项带入方案，而不是假装问题已解决。
4. 最终必须落盘到 `../../../WORKFLOW/PLAN/`，文件名与输入保持同名。

交付物至少包含：

- 目标与范围
- 影响模块和文件范围
- 技术路线与阶段拆分
- 风险、依赖与验证计划
- 是否可以进入详细设计
