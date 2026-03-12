# AI 编码最佳实践

> 基于 Cursor 的 Rules、Command、Skill 提升 AI 产出效率与可控性

## 目录

- [1. 引言](#1-引言)
  - [1.1 AI 在编码中的效率提升作用](#11-ai-在编码中的效率提升作用)
  - [1.2 市面上 AI 编码的使用方式](#12-市面上-ai-编码的使用方式)
  - [1.3 本文聚焦：基于 Cursor 的 AI 编码最佳实践](#13-本文聚焦基于-cursor-的-ai-编码最佳实践)
  - [1.4 结合真实项目说明](#14-结合真实项目说明)
- [2. AI 使用痛点与解决思路](#2-ai-使用痛点与解决思路)
  - [2.1 痛点分类与示例](#21-痛点分类与示例)
  - [2.2 引导逻辑：从痛点到解决方案](#22-引导逻辑从痛点到解决方案)
  - [2.3 小结](#23-小结)
- [3. Rules：持久化 AI 行为规范](#3-rules持久化-ai-行为规范)
  - [3.1 概念](#31-概念)
  - [3.2 核心配置](#32-核心配置)
  - [3.3 trion_model 项目实例](#33-trion_model-项目实例)
  - [3.4 最佳实践](#34-最佳实践)
  - [3.4 开源的Rules](#34-开源的rules)
- [4. Commands：可复用工作流](#4-commands可复用工作流)
  - [4.1 概念](#41-概念)
  - [4.2 工作机制](#42-工作机制)
  - [4.3 存储位置](#43-存储位置)
  - [4.4 项目命令一览](#44-项目命令一览)
  - [4.5 详细案例：pre-release-check](#45-详细案例pre-release-check)
  - [4.6 最佳实践](#46-最佳实践)
  - [4.7 开源的Commands](#47-开源的commands)
- [5. Skills：专项任务能力](#5-skills专项任务能力)
  - [5.1 概念](#51-概念)
  - [5.2 与 Rules 的区别](#52-与-rules-的区别)
  - [5.3 核心要素](#53-核心要素)
  - [5.4 Cursor 默认提供的 Skills](#54-cursor-默认提供的-skills)
  - [5.5 项目可扩展 Skills](#55-项目可扩展-skills)
  - [5.6 开源的Skills](#56-开源的skills)
  - [5.7 小结](#57-小结)
- [6. 在Cursor使用中的其他经验分享](#6-在cursor使用中的其他经验分享)
  - [6.1 善用 Agent 模式](#61-善用-agent-模式)
  - [6.2 上下文选取策略](#62-上下文选取策略)
  - [6.3 在输入框中善用 /](#63-在输入框中善用-)
  - [6.4 善用Cursor内置的Skill](#64-善用cursor内置的skill)

---

## 1. 引言

### 1.1 AI 在编码中的效率提升作用

AI 辅助编码已在多个环节带来显著效率提升：

- **代码生成与补全**：根据注释、函数签名或上下文快速生成实现，减少重复劳动
- **重构与调试**：协助重命名、提取函数、定位问题，加速代码质量改进
- **学习与上手**：快速理解陌生代码库、学习新框架与 API
- **代码审查**：发现潜在问题、风格不一致、安全风险
- **文档与测试**：生成注释、README、单元测试，提升可维护性与覆盖率

### 1.2 市面上 AI 编码的使用方式


| 方式            | 代表产品                     | 特点                     |
| ------------- | ------------------------ | ---------------------- |
| **通用大模型对话**   | ChatGPT 等         | 问答式辅助，需手动复制粘贴，缺乏项目上下文  |
| **IDE 插件**    | GitHub Copilot、Codeium 等 | 行内补全、注释生成，与编辑器集成但上下文有限 |
| **专用 AI 编辑器** | Cursor、Windsurf 等        | 深度集成编辑、项目上下文、多模态交互     |
| **自建 / 私有化**  | 企业内网部署                   | 数据可控，可定制，成本较高          |


### 1.3 本文聚焦：基于 Cursor 的 AI 编码最佳实践

Cursor 作为「专用 AI 编辑器」的代表，将 AI 与编辑器深度结合，支持项目级上下文、多文件编辑、终端执行等能力。

本文介绍的最佳实践：充分利用 Cursor 的 **Rules、Command、Skill** 等能力，在 Cursor 基础上进一步深挖工具能力，提升 AI 产出效率与可控性。

### 1.4 结合真实项目说明

后文以 **trion_model** 项目为实例展开。该项目为 Flutter 激光扫描仪 Pad 端 App，采用 BLoC 状态管理、GetIt 依赖注入、dartz/Either 错误处理、formz 表单验证、l10n 国际化等技术栈。

---

## 2. AI 使用痛点与解决思路

### 2.1 痛点分类与示例

在实际使用 AI 辅助编码时，常遇到以下痛点：


| 痛点类型      | 具体表现                | 典型场景                                 |
| --------- | ------------------- | ------------------------------------ |
| **上下文缺失** | AI 不了解项目架构、技术栈、命名约定 | 生成代码使用 Provider 而非 BLoC，硬编码文案而非 l10n |
| **输出不一致** | 同一类任务每次风格不同，需反复纠正   | 有时写测试有时不写，错误处理方式不统一                  |
| **过度发挥**  | 超出需求范围，引入无关修改或建议    | 顺带「优化」未要求改动的文件，删除无关代码                |
| **重复说明**  | 每次对话都要重复项目规范、工作流    | 「请用 BLoC」「记得加 l10n」「遵循 formz 验证」     |
| **流程不标准** | 审查、测试、文档等流程依赖人工记忆   | 代码审查漏项，PR 描述格式不统一                    |


### 2.2 引导逻辑：从痛点到解决方案

1. **痛点 → 约束需求**：需要持久化、可复用的「规范」来约束 AI 行为
2. **约束 → Rules**：Rules 提供项目级、文件级的持久约束，解决上下文缺失与输出不一致
3. **流程 → Commands**：Commands 将固定工作流（审查、测试、文档）封装为可触发指令，解决流程不标准
4. **专项能力 → Skills**：Skills 注入任务级领域知识，解决复杂流程与专业场景的「不会做」问题

### 2.3 小结

- **Rules** 约束「做什么、不做什么」
- **Commands** 标准化「怎么一步步做」
- **Skills** 补充「在特定任务上如何做对」

三者共同提升 AI 输出的可控性与质量。

---

## 3. Rules：持久化 AI 行为规范

### 3.1 概念

Rules 是存储在 `.cursor/rules/` 下的 `.mdc` 文件，通过 YAML frontmatter 控制生效范围。它们作为持久化的系统提示，在每次对话中自动或按需注入，约束 AI 行为。

### 3.2 核心配置


| 字段            | 类型      | 说明                   |
| ------------- | ------- | -------------------- |
| `description` | string  | 规则描述，用于规则选择器展示       |
| `globs`       | string  | 文件匹配模式，规则在匹配文件被打开时激活 |
| `alwaysApply` | boolean | 若为 `true`，每次对话自动应用   |


**示例 frontmatter：**

```yaml
---
description: Flutter 核心最佳实践与项目架构原则
alwaysApply: true
---
```

```yaml
---
description: Flutter 测试规范
globs: test/**/*.dart
alwaysApply: false
---
```

### 3.3 trion_model 项目实例

项目在 `[.cursor/rules/](../.cursor/rules/)` 下配置了 7 条规则：


| 规则文件                            | 作用                                  | 激活方式                    |
| ------------------------------- | ----------------------------------- | ----------------------- |
| `flutter-best-practices.mdc`    | 架构、BLoC、GetIt、l10n 等核心约定            | `alwaysApply: true`     |
| `general-coding-rules.mdc`      | 通用编码规范（Dart/C/Java 等）               | `globs: **/*.dart,...`  |
| `flutter-coding-guidelines.mdc` | Dart 编码细节（null safety、Either、formz） | `globs: **/*.dart`      |
| `flutter-widget-guidelines.mdc` | Widget 开发规范                         | `globs: lib/**/*.dart`  |
| `flutter-testing.mdc`           | 测试规范                                | `globs: test/**/*.dart` |
| `flutter-performance.mdc`       | 性能优化                                | `alwaysApply: false`，按需 |
| `how-to-documentation.mdc`      | 文档编写规范                              | `globs: **/*.md,...`    |


**flutter-best-practices.mdc 示例（alwaysApply）：**

```markdown
# Flutter 最佳实践

- 适配现有项目架构，保持代码整洁
- 使用 Flutter 3.x 特性和 Material 3 设计
- 采用 BLoC 模式进行状态管理
- 遵循依赖注入（GetIt）和错误处理（Either/dartz）
- 遵循平台设计规范，正确使用国际化（l10n）
```

### 3.4 最佳实践

- **单规则聚焦单一主题**：控制在 50 行以内，便于维护与理解
- **核心规范用 alwaysApply**：如项目架构、技术栈约定，确保每次对话都遵守
- **按文件类型用 glob 激活**：如 `lib/**/*.dart`、`test/**/*.dart`，减少无关上下文
- **避免重复**：不同规则之间职责清晰，不重复表述相同内容

---

### 3.4 开源的Rules

不知道怎么写Rules? 可以参考以下开源的Rules：

- [github上高星的awesome-cursorrules](https://github.com/PatrickJS/awesome-cursorrules)
- [flutter官方推荐Rules](https://docs.flutter.dev/ai/ai-rules)
- [专注于Cursor的Rules网站cursor.directory](https://cursor.directory/rules)
- [Cursor官方的Rules介绍](https://cursor.com/cn/docs/context/rules)

## 4. Commands：可复用工作流

### 4.1 概念

Commands 是存储在 `.cursor/commands/`（项目级）或 `~/.cursor/commands`（全局）下的 `.md` 文件。在聊天框输入 `/` 即可触发，将命令内容作为工作流说明注入模型。

### 4.2 工作机制

- 输入 `/` 时，Cursor 展示可用命令列表
- 命令内容为 Markdown，描述期望的步骤、检查清单或模板
- 命令名后的文字会作为额外上下文一并传入模型，例如：`/refactor-code 优化这段代码` 或 `/write-unit-tests 为 LoginBloc 补充测试`

### 4.3 存储位置


| 类型   | 路径                   | 作用域     |
| ---- | -------------------- | ------- |
| 项目命令 | `.cursor/commands/`  | 当前项目    |
| 全局命令 | `~/.cursor/commands` | 所有项目    |
| 团队命令 | Cursor Dashboard     | 团队/企业计划 |


### 4.4 项目命令一览

项目在 `[.cursor/commands/](../.cursor/commands/)` 下配置了以下命令：


| 命令                                    | 简要说明                                           |
| ------------------------------------- | ---------------------------------------------- |
| `/pre-release-check`                  | 打包上架前自检，检查环境与第三方 SDK 配置是否符合发版要求                |
| `/refactor-code`                      | 对选中代码进行重构，在保持功能不变的前提下提升代码质量                    |
| `/write-unit-tests`                   | 为当前代码创建全面的单元测试，遵循项目测试规范                        |
| `/run-all-tests-and-fix`              | 执行完整测试套件，系统性修复所有失败用例                           |
| `/generate-unit-test-coverage-report` | 生成单元测试覆盖率报告，自动排除自动生成代码                         |
| `/review-current-changes`             | 对当前 git 修改进行代码 Review，结合项目规则给出评价与修改意见          |
| `/summarize-git-changes`              | 基于 git 变更信息生成符合 Conventional Commits 规范的提交信息摘要 |


### 4.5 详细案例：pre-release-check

以下以 `[.cursor/commands/pre-release-check.md](../.cursor/commands/pre-release-check.md)` 为例，展示如何设计一个结构清晰、可执行的命令。

**设计要点**：

1. **明确职责**：打包上架前自检，检查环境与 SDK 配置
2. **引用外部清单**：通过 `wiki/打包上架前自检清单.md` 定义检查项，命令只描述执行流程
3. **只读优先**：默认只读检查，仅在用户明确确认后才修改文件
4. **输出格式固定**：成功/失败均有统一输出模板，便于用户快速判断

**命令内容**：

```markdown
# 打包上架前自检

## Overview

执行打包上架前的自检清单，检查环境与第三方 SDK 配置是否符合发版要求。详见 `wiki/打包上架前自检清单.md`

## 执行流程

### 1. 读取自检清单

按 `wiki/打包上架前自检清单.md` 逐项检查：

| 检查项 | 文件 | 要求 |
|--------|------|------|
| 生产环境 | `lib/core/env/env.dart` | `_environmentType` 为 `EnvironmentType.prod` |
| 友盟 SDK | `lib/core/third_party/umeng_const.dart` | `enableUmengSDK` 为 `true` |
| 友盟正式环境 | `lib/core/third_party/umeng_const.dart` | `enableUmengProd` 为 `true` |

### 2. 读取并比对实际配置

读取上述文件，提取当前配置值，与发版要求逐一比对。

### 3. 输出结果

**若所有检查项均符合要求：**

> ✅ **自检无问题**：当前配置已符合打包上架要求，可直接进行打包上架。

**若存在不符合项：**

1. 明确列出所有不符合项及当前值、期望值
2. 询问用户是否修改，**仅在用户明确确认后**才修改配置文件

## 注意事项

- 本命令为**只读检查**，除非用户明确同意，否则不修改任何文件
- 检查完成后，务必按上述格式给出清晰结论与后续建议
```

该命令体现了「引用项目文档 → 结构化流程 → 固定输出格式 → 明确权限边界」的设计模式，可作为编写其他命令的参考。

### 4.6 最佳实践

- 命令名简短、语义清晰（如 `/refactor-code`、`/write-unit-tests`）
- 内容结构化：步骤、检查清单、模板
- 可引用项目 Rules 或文档链接，形成闭环

---

### 4.7 开源的Commands

不知道怎么写Commands? 可以参考以下开源的Commands：

- [github上高星的cursor-commands](https://github.com/hamzafer/cursor-commands)
- [Cursor官方的Commands介绍](https://cursor.com/cn/docs/context/commands)

## 5. Skills：专项任务能力

### 5.1 概念

Agent Skills 是一个用于为 AI 智能体扩展专门能力的开放标准。Skills 将特定领域的知识和工作流封装起来，智能体可以调用这些 Skills 来执行特定任务。
**Skills** 是 Cursor 中用于「教会 AI 执行特定任务」的指令文件，以目录形式存储，内含 `SKILL.md` 作为主入口。

**起源与定位**：Rules 擅长约束「做什么、不做什么」，但面对复杂、多步骤的专业任务（如 PR 审查、文档生成、数据库查询、PDF 处理等），仅靠规则难以完整描述流程与领域知识。Skills 应运而生，作为 Rules 的补充，将**任务级流程**与**领域知识**封装成可复用的指令集，供 AI 在相关场景下自动或按需加载。

**存储位置**：


| 类型       | 路径                               | 作用域        |
| -------- | -------------------------------- | ---------- |
| 个人 Skill | `~/.cursor/skills/<skill-name>/` | 所有项目可用     |
| 项目 Skill | `.cursor/skills/<skill-name>/`   | 随仓库共享给团队成员 |


**结构与作用**：每个 Skill 是一个目录，必须包含 `SKILL.md`，可附带 `reference.md`、`examples.md`、`scripts/` 等。AI 根据 `description` 中的 WHAT 与 WHEN 判断何时应用该 Skill，从而注入对应的步骤、模板、示例或脚本调用方式，使 AI 在特定任务上「知道如何做对」。

**典型应用场景**：PR 审查（按团队标准）、提交信息生成（Conventional Commits）、文档生成、数据库 Schema 查询、PDF/Excel 处理、创建 Rules 或 Skills 本身（Cursor 内置 `create-rule`、`create-skill`）等。

### 5.2 与 Rules 的区别


| 维度  | Rules            | Skills         |
| --- | ---------------- | -------------- |
| 定位  | 项目级规范与约束         | 任务级流程与领域知识     |
| 作用  | 约束「做什么、不做什么」     | 教会「在特定任务上如何做对」 |
| 触发  | 按文件或 alwaysApply | 按任务相关性自动或按需    |


### 5.3 核心要素

- **name**、**description**：决定何时被选用；description 需包含 WHAT 和 WHEN，用第三人称
- **主文件**：SKILL.md 控制在 500 行内，复杂内容放在 `reference.md` 等
- **渐进式披露**：核心指令在 SKILL.md，详细参考放在单独文件

### 5.4 Cursor 默认提供的 Skills

Cursor 在 `~/.cursor/skills-cursor/` 下内置了若干 Skill，由系统自动管理，**切勿手动修改或在此目录创建自定义 Skill**。这些内置 Skill 在用户提及相关需求时会自动被 AI 选用。


| Skill                      | 用途                         | 典型触发场景                                                             |
| -------------------------- | -------------------------- | ------------------------------------------------------------------ |
| **create-rule**            | 创建 Cursor 规则               | 创建规则、添加编码标准、配置项目约定、设置文件级模式、询问 `.cursor/rules/` 或 AGENTS.md         |
| **create-skill**           | 创建 Agent Skill             | 创建/编写新 Skill、询问 Skill 结构、SKILL.md 格式、最佳实践                          |
| **create-subagent**        | 创建自定义子智能体                  | 创建任务专用 Agent、配置代码审查器、调试器、领域助手，需自定义 system prompt                   |
| **update-cursor-settings** | 修改 Cursor/VSCode 设置        | 修改编辑器设置、主题、字体、tab 大小、format on save、keybindings 等 settings.json 配置 |
| **migrate-to-skills**      | 迁移 Rules/Commands 为 Skills | 将「按需应用」的 Rules（.mdc）或 Commands（.md）转换为 Skills 格式                   |


**使用方式**：在对话中直接描述需求即可，例如「帮我创建一个 Flutter 测试规范的 Rule」「我想写一个处理 PDF 的 Skill」「把 format on save 打开」——AI 会根据描述自动选用对应的内置 Skill 并引导完成。

### 5.5 项目可扩展 Skills

除 Cursor 内置 Skill 外，可根据项目需求在 `~/.cursor/skills/` 或 `.cursor/skills/` 下创建自定义 Skill，例如：


| Skill          | 用途                      |
| -------------- | ----------------------- |
| `flutter-l10n` | 国际化流程（arb、生成、使用）        |
| `bloc-pattern` | BLoC 模式实现与测试            |
| `create-rule`  | 创建 Cursor 规则（Cursor 内置） |
| `create-skill` | 创建 Cursor 技能（Cursor 内置） |


### 5.6 开源的Skills

不知道怎么写Skills? 可以参考以下开源的Skills：

- [Cursor官方的Skills介绍](https://cursor.com/cn/docs/context/skills)
- [superpowers](https://github.com/obra/superpowers)
- [awesome-agent-skills](https://github.com/libukai/awesome-agent-skills?tab=readme-ov-file)
- [skills marketplace](https://skillsmp.com/zh)


### 5.7 小结
---

- **Rules**：持续约束 AI 行为，提供项目与文件级规范
- **Commands**：用户主动触发的工作流，标准化审查、测试、文档等流程
- **Skills**：在相关任务时自动或按需注入，补充专项领域知识

---

## 6. 在Cursor使用中的其他经验分享

### 6.1 善用 Agent 模式

Cursor 提供多种 Agent 模式，针对不同任务优化，各有不同的能力与工具权限。在聊天输入框旁可切换模式，或使用 `Cmd+.` 快速切换。

| 模式 | 适用场景 | 能力 | 工具权限 |
|------|----------|------|----------|
| **Agent** | 复杂功能、重构、多文件修改 | 自主探索代码库、编辑多文件、运行命令、修复错误 | 全部工具 |
| **Ask** | 学习、规划、提问、理解代码 | 只读探索，不自动修改任何文件 | 仅搜索类工具 |
| **Plan** | 复杂功能需先规划 | 先调研代码库、提问澄清、生成可审阅的实施计划，确认后再执行 | 全部工具 |
| **Debug** | 难复现/难定位的 Bug、回归问题 | 生成假设、添加日志、收集运行时数据，基于证据做针对性修复 | 全部工具 + 调试服务 |

**Agent 模式**：默认模式，适合日常开发中的功能实现、重构、多文件改动。Agent 会自主探索、编辑、运行命令并自动修复错误。适合「我知道要做什么，让 AI 帮我实现」的场景。

**Ask 模式**：只读模式，适合在动手改代码前先理解代码、学习架构、回答「这段代码是干什么的」「如何实现某功能」等问题。不会修改任何文件，可放心探索。适合「先搞懂再动手」的场景。

**Plan 模式**：在写代码前先制定详细实施计划。Agent 会调研代码库、提问澄清需求、生成可编辑的计划，你审阅并确认后再执行。适合架构决策、需求不清晰、涉及多文件/多系统的复杂功能。可通过 `Shift+Tab` 切换到 Plan 模式，或输入包含「规划」「设计」「实现方案」等关键词时由 Cursor 自动建议。

**Debug 模式**：针对难以定位的 Bug。Agent 不会立刻写修复代码，而是先提出假设、在关键位置加日志、让你复现 Bug 并收集运行时数据，再基于证据做精准修复（通常只需少量改动）。适合回归问题、性能/内存问题、竞态条件、能复现但原因不明的 Bug。

**切换建议**：简单修改用 Agent；先理解再改动用 Ask；复杂功能先规划用 Plan；难定位的 Bug 用 Debug。

### 6.2 上下文选取策略

在选取相关的上下文时, 为了节省注意力消耗, 推荐使用以下策略:
1. 如果上下文是文件夹或者文件, 可直接在左侧的项目树中选中文件夹或者文件, 然后拖动到聊天输入框中;
2. 如果是文件中的某段文本/代码, 可直接选中这部分内容, 使用快捷键(Ctrl + I)将这部分内容添加到聊天输入框中;

### 6.3 在输入框中善用 / 

在输入框中, 我们可以通过键入/来选取已有的Commands和Skills, 方便我们快速执行已有的工作流. (当然我们也可以键入@来选取上下文, 但是这种选取上下文方式显然比[6.2](#62-上下文选取策略)中介绍的方式要麻烦且费脑子很多)

### 6.4 善用Cursor内置的Skill

在前文[5.4](#54-cursor-默认提供的-skills)中已经介绍了Cursor内置的Skill. 这里再次推荐使用内置的create-rule和create-skill来创建新的Rule和Skill. 这极大方便我们自己去写Rule和Skill. 同时在编写自己的skill时(甚至更复杂的任务时), 推荐使用Agent的Plan模式, 先规划好(规划可以不断调整)再执行.
