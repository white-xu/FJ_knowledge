---
name: 1-prd-analysis
description: Audit and analyze ISOBUS drill requirements or PRD deltas, then generate an admission-style requirement analysis report in `WORKFLOW/ANALYSIS/`. Use when the user provides a new feature request, asks to analyze `WORKFLOW/PRD/*`, evaluate whether a drill requirement can enter design, identify affected VT/TC/control/storage modules, or check requirement completeness and implementation risk.
---

# 1 PRD Analysis

先读：

- `references/workflow.md`
- `../../../code/代码说明.md`
- `../../../WORKFLOW/README.md`

然后按以下规则执行：

1. 优先把用户提供的需求文件视为 `WORKFLOW/PRD/*` 的增量需求，而不是脱离现有产品重新造 PRD。
2. 先参考 `REFERENCE/global-skills/prd-quality-auditor` 的审计方法，再叠加 `isobus_drill` 的模块边界、单位、持久化、VT/TC 联动和构建影响分析。
3. 只基于当前需求和现有文档做分析；信息不足时明确写阻塞项，不替用户编造规则。
4. 最终必须落盘到 `../../../WORKFLOW/ANALYSIS/`，文件名与输入需求保持同名。

交付物至少包含：

- 需求摘要与范围
- 影响模块分类
- 需求缺口与阻塞项
- 设计前必须确认的问题
- 准入结论与建议下一步
