# SkillHub

AI Skill 技能中心 - 为 Claude Code 和 Cursor 提供可复用的 AI 技能

## 简介

SkillHub 是一个 AI Skill 集合仓库，提供了一系列可在 Claude Code 和 Cursor 中使用的专业技能。这些技能可以帮助你自动化代码审查、PRD 质量审计、代码简化等常见开发任务。

## 支持的平台

### Claude Code

Claude Code 是 Anthropic 官方提供的 AI 编程助手，支持两种使用方式：

- **命令行工具 (CLI)**: 在终端中直接使用 `claude` 命令与 AI 交互
- **VSCode 插件**: 在 VSCode 中集成的可视化界面

### Cursor

Cursor 是一款 AI 驱动的代码编辑器，内置了强大的 AI 编程能力。

## 如何使用 Skill

### 在 Claude Code 中使用

#### 1. 安装 Skill

将 skill 文件（`.md` 格式）放置到 Claude Code 的 skills 目录：

```bash
# Windows
C:\Users\<用户名>\.claude\skills\

# macOS/Linux
~/.claude/skills/
```

#### 2. 调用 Skill

在 Claude Code 中，使用斜杠命令调用 skill：

```
/skill-name
```

例如：
- `/prd-quality-auditor` - 审计 PRD 文档质量
- `/code-review` - 执行代码审查
- `/ai-code-review` - AI 代码变更审查
- `/code-simplifier` - 简化 Android MVVM 代码

#### 3. 命令行使用示例

```bash
# 启动 Claude Code CLI
claude

# 在对话中调用 skill
> /prd-quality-auditor

# 或者直接在命令中使用
claude chat "/code-review 审查最近的提交"
```

#### 4. VSCode 插件使用

1. 安装 Claude Code VSCode 插件
2. 打开命令面板 (Ctrl+Shift+P / Cmd+Shift+P)
3. 输入 "Claude" 启动对话
4. 在对话框中输入 `/skill-name` 调用技能

### 在 Cursor 中使用

#### 1. 配置 Skill 目录

Cursor 使用 `.cursorrules` 或项目根目录的配置文件来加载 skills。

#### 2. 添加 Skill 到项目

将 skill 文件复制到项目的 `.cursor/skills/` 目录：

```bash
mkdir -p .cursor/skills
cp path/to/skill.md .cursor/skills/
```

#### 3. 在 Cursor 中调用

在 Cursor 的 AI 对话框中：

```
@skill-name 你的任务描述
```

或者直接在代码编辑器中选中代码，然后在 AI 对话框中引用该 skill。

## 本仓库包含的 Skills

### 1. prd-quality-auditor
PRD 质量审计与准入评分工具。自动扫描产品需求文档的完整性、逻辑闭环、数据契约等，输出可执行的修改清单和评分报告。

**使用场景**：
- PRD 评审前的自检
- 技术可行性评估
- 需求文档质量把关

### 2. code-review
通用代码审查工具，提供代码质量、安全性、可维护性等多维度审查。

**使用场景**：
- Pull Request 审查
- 代码提交前检查
- 代码质量改进

### 3. ai-code-review
专门针对 AI 生成代码的审查工具，关注 AI 代码的特殊问题。

**使用场景**：
- 审查 AI 助手生成的代码
- 确保 AI 代码符合项目规范
- 发现 AI 代码的潜在问题

### 4. code-simplifier
Android MVVM 架构代码简化工具，在保持行为不变的前提下优化代码结构。

**使用场景**：
- 重构 Android 项目
- 简化复杂的 MVVM 代码
- 提升代码可读性

### 5. rulebook
错误规避手册维护工具，记录和管理开发过程中的常见错误和最佳实践。

**使用场景**：
- 团队知识沉淀
- 避免重复犯错
- 新人培训参考

### 6. skill-creator
Skill 创建和优化工具，用于开发新的 AI 技能或改进现有技能。

**使用场景**：
- 创建自定义 skill
- 优化 skill 性能
- 测试 skill 效果

## 最佳实践

### 1. Skill 组合使用

多个 skills 可以配合使用，例如：

```
1. 使用 /prd-quality-auditor 审查需求文档
2. 开发完成后使用 /code-review 审查代码
3. 使用 /rulebook 记录遇到的问题
```

### 2. 自定义 Skill

使用 `/skill-creator` 创建符合你团队需求的自定义技能：

```
/skill-creator 创建一个用于检查 API 文档完整性的 skill
```

### 3. 持续改进

定期使用 `/skill-creator` 优化现有 skills 的触发准确度和执行效果。