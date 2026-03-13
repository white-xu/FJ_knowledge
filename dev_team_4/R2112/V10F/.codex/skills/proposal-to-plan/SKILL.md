---
name: proposal-to-plan
description: 从需求讨论到文档提交的标准化流程，涵盖 Proposal 创建、架构师审查、Plan 创建和文档提交。适用于用户希望把一个功能、变更或方案讨论整理为 proposal 和 plan，并最终提交文档的场景。
---

# Proposal to Plan

从需求讨论到文档提交的标准化流程，涵盖 Proposal 创建、架构师审查、Plan 创建和文档提交。每步独立由 Task agent 执行。

## Usage

```
/proposal-to-plan <topic>
```

其中 `<topic>` 描述需要提案的功能/变更主题，以及上下文信息（背景讨论、已达成共识的方向）。

## Process

按顺序执行以下 5 个步骤，每步启动一个独立 Task agent，前一步完成后再启动下一步。

### Step 1 — 创建 Proposal 文档

启动 Task agent，执行：

> 根据以下背景，在 `docs/proposals/` 下创建 proposal 文档：
>
> <topic>
>
> 要求：
> - 文件命名：`proposal-<slug>.md`（slug 为主题的英文短横线形式）
> - 包含：背景、目标、方案设计、权衡分析、风险
> - 引用现有代码和文档支撑论据
> - 不要实现代码，仅输出文档

### Step 2 — 架构师审查 Proposal

等待 Step 1 完成后，启动 Task agent，执行：

> 以一个严苛的架构师的视角，结合当前代码、文档和网络搜索的推荐方案，检查 Step 1 创建的 proposal 文档，并在必要时更新。
>
> 要求：
> - 检查方案的完整性、一致性、可行性
> - 对比现有代码，指出遗漏或冲突
> - 在线搜索相关最佳实践，验证方案合理性
> - 直接修改文档（而非只给出建议）
> - 若发现重大问题，需明确记录在文档中

### Step 3 — 创建 Plan 文档

等待 Step 2 完成后，启动 Task agent，执行：

> 根据审查后的 proposal 文档，在 `docs/plans/` 下创建 plan 文档：
>
> 要求：
> - 文件命名：`<phase-numbers>-<slug>.md`（phase 编号从当前最大值续接）
> - 包含：Phase 列表、每个 Phase 的 Stage 分解、验收标准
> - 每个 Stage ≤200 行代码修改，每个 Phase ≤500 行
> - 标注各 Phase/Stage 的依赖关系
> - 包含测试策略（TDD，覆盖率 ≥80%）

### Step 4 — 审查 Proposal + Plan

等待 Step 3 完成后，启动 Task agent，执行：

> 以一个严苛的架构师的视角，结合当前代码、文档和网络搜索的推荐方案，检查 proposal 和 plan 文档，并在必要时更新。
>
> 要求：
> - 检查 proposal 与 plan 的一致性（目标 → 实现路径对齐）
> - 验证 Phase/Stage 划分的合理性（粒度、依赖顺序）
> - 确认代码量限制可执行
> - 若有不一致，同时修改两个文档使其对齐

### Step 5 — 提交文档

等待 Step 4 完成后，启动 Task agent，执行：

> 提交 proposal 和 plan 两个文档：
>
> ```bash
> git add docs/proposals/proposal-<slug>.md docs/plans/<phase>-<slug>.md
> git commit -m "docs(<slug>): add proposal and plan"
> ```
>
> 要求：
> - 只提交这两个文档，不提交其他文件
> - commit message 遵循项目规范（`docs:` 前缀 + scope）
> - 若文件路径不确定，先用 `git status` 确认

## Constraints

```
require(topic != "") ∧
require(docs/proposals/ exists ∨ create_dir) ∧
require(docs/plans/ exists ∨ create_dir) ∧
sequential(step1 → step2 → step3 → step4 → step5) ∧
each_step = Task agent (isolated) ∧
forbid(parallel_steps) ∧
forbid(skip_architect_review) ∧
forbid(implementation_in_proposal) ∧
forbid(commit_other_files)
```

## Output

```
outputs = {
  proposal_doc: docs/proposals/proposal-<slug>.md,
  plan_doc:     docs/plans/<phase>-<slug>.md,
  git_commit:   commit hash + message
}
```
