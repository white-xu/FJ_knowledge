---
name: 4-code-implementation
description: Implement approved ISOBUS drill changes in the real source repo, then save a modification note to `WORKFLOW/MODIFY/`. Use when the user asks to code from `WORKFLOW/DETAILDESIGN/*`, land an approved design in `D:\AAAWorkSpace\n1933_isobus_vcu_src_planter222`, update VT/TC/config/control/storage logic, or produce a traceable modify report after coding.
---

# 4 Code Implementation

先读：

- `references/workflow.md`
- `../../../code/代码说明.md`
- `../../../WORKFLOW/README.md`

按下面的规则执行：

1. 只有在 `WORKFLOW/DETAILDESIGN/*` 已经存在且关键阻塞点可接受时，才进入编码。
2. 编码时参考 `REFERENCE/global-skills/plan-execution` 的最小改动原则，但当前阶段的核心交付是代码和修改说明，不是再写计划。
3. 根据改动类型选择性调用 `REFERENCE/project-skills/*` 里的项目级 skill，不要盲目全部套用。
4. 最终必须落盘到 `../../../WORKFLOW/MODIFY/`，文件名与输入保持同名。

交付物至少包含：

- 实际修改文件列表
- 每个文件的修改目的
- 与详细设计的对应关系
- 已执行的验证
- 未解决风险与后续建议
