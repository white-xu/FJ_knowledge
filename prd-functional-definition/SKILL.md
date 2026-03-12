---
name: prd-functional-definition
description: Generate 软件功能定义文档 from PRDs, requirement docs, design overviews, or feature requests. Use when Codex needs to turn raw 需求文档/PRD/概要设计 into a Markdown functional definition document that follows the sections 功能名称、功能要解决的问题、商业价值、软件执行逻辑、业务规则、异常与边界、验收标准, while explicitly excluding technical implementation details.
---

# PRD Functional Definition

## Overview

- Generate Markdown documents that follow the software functional definition template.
- Describe business logic only. Do not describe technical implementation, architecture, protocol, database, or code structure.
- Treat the template as a fixed top-level skeleton, not as a compression format.
- Preserve source detail. If the source contains module definitions, parameter tables, option branches, dependency chains, online/offline logic, activation states, default values, ranges, or mutual exclusion rules, keep them in the output under the relevant template section.

## Core principle

- Keep sections `1` through `7` as the fixed top-level structure.
- Allow unlimited second-level and third-level subsections under `4`, `5`, `6`, and `7` when needed to preserve source detail.
- Do not collapse multiple modules into a short summary if the source gives module-level rules.
- Build a capability inventory before writing. Every meaningful feature/module/branch in the source must map to at least one subsection in the final document.

## Workflow

### 1. Read and inventory the source

Extract and list all of the following when present:
- feature name
- applicable users or business objects
- usage scenarios
- business problem and impact
- business value statements
- entry points and applicable conditions
- main flow
- module list
- option lists and branches
- default values, ranges, units, and constraints
- activation or permission rules
- online/offline, new/edit/history branches
- exception and boundary handling
- acceptance conditions

### 2. Map the inventory into the fixed template

#### Section 1: 功能名称

Fill:
- 功能名称
- 适用对象
- 使用场景

#### Section 2: 功能要解决的问题

Fill:
- 当前存在什么问题
- 对用户/业务造成什么影响
- 为什么现在要做

#### Section 3: 商业价值

Fill:
- 能带来什么收益
- 收益预估方式
- 不做的代价

If the source does not provide business value information, keep the section and mark the missing items as `待确认`.

#### Section 4: 软件执行逻辑

Always include:
- `4.1 主流程`
- `4.2 关键场景`

Then add more subsections as needed to preserve detail, such as:
- `4.3 业务入口与适用范围`
- `4.4 业务主链路`
- `4.5 [模块A]执行逻辑`
- `4.6 [模块B]执行逻辑`

For `4.2 关键场景`, always use a table covering:
- 正常使用
- 异常情况
- 边界情况

#### Section 5: 业务规则

Always capture:
- 哪些条件下可以使用
- 哪些条件下不能使用
- 有冲突时按什么规则处理
- 完成后业务状态如何变化

If the source contains many rule domains, split them into subsections such as:
- `5.1 激活规则`
- `5.2 模块规则`
- `5.3 参数映射规则`
- `5.4 互斥与优先级规则`
- `5.5 前后依赖关系`

#### Section 6: 异常与边界

Always capture:
- 用户操作失败怎么办
- 用户中途退出怎么办
- 重复操作怎么办
- 空数据/极端情况怎么办

If the source contains many exception branches, split them into subsections by domain.

#### Section 7: 验收标准

Always capture:
- 什么情况下算功能成立
- 用户是否能走通主流程
- 关键规则是否闭环
- 异常场景是否有明确处理

If the feature spans multiple modules, split acceptance by module or capability.

### 3. Writing rules

- Follow the section order exactly at the top level.
- Use concise bullets and tables, but do not sacrifice important detail.
- Keep wording business-facing, deterministic, and testable.
- Preserve concrete source details such as option sets, parameter tables, defaults, ranges, units, and branch logic.
- Put missing but necessary source information into the corresponding section as `待确认：...`.
- When the source contains multiple modules or branches, expand the document with subsections instead of compressing them into a short summary.

## Do not

- Do not write technical方案、类设计、数据库设计、协议字段或代码实现。
- Do not invent defaults, thresholds, validation rules, or UI copy that are absent from the source.
- Do not skip a required template section because the source is incomplete; keep the section and mark the gap.
- Do not remove source details merely to make the document look shorter or more template-like.

## Resources

- Read `references/functional-definition-template.md` for the exact output structure.
- Read `references/writing-checklist.md` before finalizing.