# Code Review (Cursor Skill)

本目录为 **Cursor Agent Skill**，用于对 Pull Request 进行自动化代码审查，采用置信度评分过滤误报。

## 使用方式

- 在 Cursor 对话中说「帮我 review 这个 PR」「做一次 code review」等，Agent 会根据技能描述自动应用；
- 或使用 @ 引用：`@code-review`。

## 文件说明

| 文件 | 说明 |
|------|------|
| [SKILL.md](SKILL.md) | 技能主文件（审查流程、置信度、输出格式） |
| [reference.md](reference.md) | 故障排查、配置、技术细节 |
| [examples.md](examples.md) | 评论格式与链接示例 |
| [CONVERSION_TUTORIAL.md](CONVERSION_TUTORIAL.md) | Claude Code 插件转 Cursor Skill 的详细教程 |

## 依赖

- Git 仓库且已配置 GitHub
- 已安装并认证 [GitHub CLI](https://cli.github.com/) (`gh`)
- 项目规范（CLAUDE.md、`.cursor/rules` 或 RULE.md）可选，建议配置以提升审查质量

## 从 Claude Code 插件迁移而来

本技能由原 Claude Code 的 code-review 插件转换而成。转换步骤与通用说明见 [CONVERSION_TUTORIAL.md](CONVERSION_TUTORIAL.md)。
