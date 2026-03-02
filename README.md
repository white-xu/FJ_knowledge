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

Skill 可以安装在两个位置：

**全局安装**（所有项目可用）：
```bash
# Windows
C:\Users\<用户名>\.claude\skills\

# macOS/Linux
~/.claude/skills/
```

**项目级安装**（仅当前项目可用）：
```bash
# 在项目根目录下创建 .claude/skills/ 目录
mkdir -p .claude/skills/

# 将 skill 文件放入该目录
cp path/to/skill.md .claude/skills/
```

> 💡 **推荐做法**：
> - 通用 skills（如 code-review、ai-code-review）放在全局目录
> - 项目特定的 skills（如特定业务规则检查）放在项目目录
> - 项目级 skill 可以随代码仓库一起提交，方便团队共享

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

Cursor 同样支持全局和项目级两种 skill 配置方式。

**项目级配置**（推荐）：
```bash
# 在项目根目录创建 .cursor/skills/ 目录
mkdir -p .cursor/skills/

# 将 skill 文件复制到该目录
cp path/to/skill.md .cursor/skills/

# 可选：创建 .cursorrules 文件进行配置
cat > .cursorrules << 'EOF'
# 自动加载项目 skills
skills_path: .cursor/skills
EOF
```

**全局配置**：
```bash
# 配置全局 skills 目录（具体路径取决于 Cursor 版本）
~/Library/Application Support/Cursor/skills/  # macOS
~/.config/Cursor/skills/                       # Linux
%APPDATA%\Cursor\skills\                       # Windows
```

> 💡 **项目级 skill 的优势**：
> - 可以提交到 Git 仓库，团队成员自动获得
> - 不同项目可以有不同的 skill 配置
> - 便于维护项目特定的代码规范和检查规则

#### 2. 在 Cursor 中调用

在 Cursor 的 AI 对话框中：

```
@skill-name 你的任务描述
```

或者直接在代码编辑器中选中代码，然后在 AI 对话框中引用该 skill。

## Skill 安装位置选择指南

### 全局 Skills vs 项目级 Skills

| 特性 | 全局 Skills | 项目级 Skills |
|------|------------|--------------|
| 安装位置 | `~/.claude/skills/` | `.claude/skills/` 或 `.cursor/skills/` |
| 作用范围 | 所有项目 | 仅当前项目 |
| 团队共享 | 需手动分发 | 随代码仓库自动共享 |
| 适用场景 | 通用工具类 skill | 项目特定规则和检查 |
| 版本管理 | 独立管理 | 跟随项目版本 |

### 推荐配置方案

**方案 1: 混合使用**（推荐）
```bash
# 全局安装通用 skills
~/.claude/skills/
├── code-review.md
├── ai-code-review.md
└── skill-creator.md

# 项目中安装特定 skills
your-project/
├── .claude/skills/
│   ├── prd-quality-auditor.md  # 团队 PRD 规范
│   └── custom-lint.md          # 项目代码规范检查
└── .gitignore                  # 不要忽略 .claude/skills/
```

**方案 2: 全部项目级**（团队协作优先）
```bash
# 所有 skills 都放在项目中
your-project/
├── .claude/skills/
│   ├── code-review.md
│   ├── prd-quality-auditor.md
│   └── team-conventions.md
└── README.md
```

**方案 3: 全部全局**（个人使用）
```bash
# 所有 skills 都放在全局
~/.claude/skills/
├── code-review.md
├── prd-quality-auditor.md
└── personal-workflow.md
```

### 团队协作最佳实践

1. **提交项目级 skills 到 Git**
   ```bash
   # 确保 .claude/skills/ 不在 .gitignore 中
   git add .claude/skills/
   git commit -m "feat: add team code review skill"
   git push
   ```

2. **在项目 README 中说明**
   ```markdown
   ## 开发环境配置

   本项目使用 Claude Code/Cursor skills 进行代码质量检查：
   - `/code-review` - 代码审查
   - `/prd-quality-auditor` - PRD 质量审计

   Skills 已包含在 `.claude/skills/` 目录中，无需额外安装。
   ```

3. **创建团队 skill 模板**
   ```bash
   # 在项目中创建 skill 模板目录
   mkdir -p .claude/skills-templates/

   # 团队成员可以复制模板创建新 skill
   cp .claude/skills-templates/template.md .claude/skills/new-skill.md
   ```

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

## 快速开始

### 个人开发者

```bash
# 1. 克隆本仓库
git clone http://git.fjdynamics.com/fjandroid/skillhub

# 2. 安装到全局目录
cp skillhub/*.md ~/.claude/skills/

# 3. 开始使用
claude
> /code-review
```

### 团队项目

```bash
# 1. 在项目中创建 skills 目录
cd your-project
mkdir -p .claude/skills

# 2. 复制需要的 skills
cp /path/to/skillhub/prd-quality-auditor.md .claude/skills/
cp /path/to/skillhub/code-review.md .claude/skills/

# 3. 提交到代码仓库
git add .claude/skills/
git commit -m "feat: add team skills"
git push

# 4. 团队成员拉取后即可使用
git pull
claude
> /prd-quality-auditor
```

## 常见问题

### Q: 全局 skill 和项目 skill 同名时，哪个优先？

A: 项目级 skill 优先级更高，会覆盖全局同名 skill。这样可以让项目自定义特定的行为。

### Q: 如何更新 skill？

A:
- 全局 skill: 直接替换 `~/.claude/skills/` 中的文件
- 项目 skill: 更新项目中的文件并提交到 Git

### Q: Skill 文件可以放在子目录中吗？

A: 可以，支持子目录组织：
```bash
.claude/skills/
├── code-quality/
│   ├── review.md
│   └── lint.md
└── documentation/
    └── prd-audit.md
```

调用时使用完整路径：`/code-quality/review`

### Q: 如何分享 skill 给其他团队？

A:
1. 将 skill 文件发布到 Git 仓库
2. 其他团队通过 Git submodule 或直接复制使用
3. 或者发布到公共 skill 市场（如果有）

## 贡献指南

欢迎贡献新的 skills 或改进现有 skills！

### 贡献流程

1. Fork 本仓库
2. 创建你的 skill 文件（使用 `/skill-creator` 辅助创建）
3. 测试 skill 功能
4. 提交 Pull Request

### Skill 开发规范

**文件命名**：使用小写字母和连字符，如 `code-review.md`

**文件结构**：
```markdown
# Skill Name

## Description
简短描述 skill 的功能和用途

## Usage
说明如何调用和使用

## Examples
提供使用示例

## Implementation
具体的 prompt 和逻辑
```

**测试清单**：
- [ ] Skill 能正确触发
- [ ] 输出格式符合预期
- [ ] 边界情况处理正确
- [ ] 文档清晰完整

### 提交 Skill 的建议

1. **明确的触发条件**：让 AI 能准确识别何时使用该 skill
2. **清晰的输出格式**：统一的输出格式便于用户理解
3. **完善的文档**：包含使用场景、示例和注意事项
4. **可配置性**：允许用户根据项目需求调整参数

## 示例项目配置

```bash
your-android-project/
├── .claude/skills/
│   ├── code-simplifier.md      # Android MVVM 代码简化
│   ├── android-lint.md         # Android 特定规范检查
│   └── ui-review.md            # UI 代码审查
├── .cursorrules                # Cursor 配置
└── README.md
```

## 相关资源

- [Claude Code 官方文档](https://docs.anthropic.com/claude/docs)
- [Cursor 官方网站](https://cursor.sh)
- [Skill 开发最佳实践](https://github.com/anthropics/claude-code/discussions)
- [社区 Skill 市场](https://github.com/topics/claude-skills)