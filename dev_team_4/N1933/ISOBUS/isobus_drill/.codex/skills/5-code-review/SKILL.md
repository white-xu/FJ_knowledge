---
name: 5-code-review
description: Review local ISOBUS drill code changes against the approved design, project docs, and review rules, then save the report to `WORKFLOW/REVIEW/`. Use when the user asks for code review after `WORKFLOW/MODIFY/*`, wants a local review without a PR, or needs to check change risk before build or merge.
---

# 5 Code Review

先读：

- `references/workflow.md`
- `../../../code/代码说明.md`
- `../../../WORKFLOW/README.md`

按下面的规则执行：

1. 先参考 `REFERENCE/global-skills/code-review` 的审查方法，再适配到“本地代码、无 PR”的场景。
2. review 的基线不是单纯代码风格，而是 `PRD -> ANALYSIS -> PLAN -> DETAILDESIGN -> MODIFY` 这条链路是否被正确实现。
3. 结果以 findings 为主，按严重度排序，避免把总结写得比问题还长。
4. 最终必须落盘到 `../../../WORKFLOW/REVIEW/`，文件名与输入保持同名。

交付物至少包含：

- 发现的问题列表
- 对应文件与风险
- 与设计不一致点
- 未发现高置信问题时的结论
- 残余风险
