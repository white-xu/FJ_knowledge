# prd-quality-auditor 技能添加方式说明

本文档说明如何在 **Cursor** 与 **Claude Code** 中安装并启用 `prd-quality-auditor` 技能。

---

## 一、技能包准备

确保你拥有完整的 `prd-quality-auditor` 技能文件夹，至少包含：

- `SKILL.md`（技能定义与审计规则）
- 可选：`evals/` 等辅助文件

---

## 二、Cursor 中添加方式

将 **整个 `prd-quality-auditor` 文件夹** 放到以下**任一**位置的 `skills` 目录下：

| 作用范围 | 放置路径 |
|:---|:---|
| **当前项目** | 当前项目根目录 → `.cursor/skills/` |
| **系统全局** | 系统用户根目录 → `.cursor/skills/` |

### 路径示例

- **项目级**（仅当前项目可用）  
  ```
  <当前项目根目录>/.cursor/skills/prd-quality-auditor/
  ```
  例如：`/home/user/my-project/.cursor/skills/prd-quality-auditor/`

- **全局**（所有 Cursor 项目可用）  
  ```
  ~/.cursor/skills/prd-quality-auditor/
  ```
  或：`$HOME/.cursor/skills/prd-quality-auditor/`

### 操作步骤（Cursor）

1. 在项目根或用户主目录下创建 `.cursor`（若不存在）。
2. 在 `.cursor` 下创建 `skills`（若不存在）。
3. 将 `prd-quality-auditor` 文件夹**整体复制**到 `.cursor/skills/` 下。
4. 重启或刷新 Cursor，使技能生效。

---

## 三、Claude Code 中添加方式

将 **整个 `prd-quality-auditor` 文件夹** 放到以下**任一**位置的 `skills` 目录下：

| 作用范围 | 放置路径 |
|:---|:---|
| **当前项目** | 当前项目根目录 → `.claude/skills/` |
| **系统全局** | 系统用户根目录 → `.claude/skills/` |

### 路径示例

- **项目级**（仅当前项目可用）  
  ```
  <当前项目根目录>/.claude/skills/prd-quality-auditor/
  ```
  例如：`/home/user/my-project/.claude/skills/prd-quality-auditor/`

- **全局**（所有 Claude Code 项目可用）  
  ```
  ~/.claude/skills/prd-quality-auditor/
  ```
  或：`$HOME/.claude/skills/prd-quality-auditor/`

### 操作步骤（Claude Code）

1. 在项目根或用户主目录下创建 `.claude`（若不存在）。
2. 在 `.claude` 下创建 `skills`（若不存在）。
3. 将 `prd-quality-auditor` 文件夹**整体复制**到 `.claude/skills/` 下。
4. 重启或刷新 Claude Code，使技能生效。

---

## 四、对照小结

| 工具 | 项目级路径 | 全局路径 |
|:---|:---|:---|
| **Cursor** | `<项目根>/.cursor/skills/prd-quality-auditor/` | `~/.cursor/skills/prd-quality-auditor/` |
| **Claude Code** | `<项目根>/.claude/skills/prd-quality-auditor/` | `~/.claude/skills/prd-quality-auditor/` |

- **项目级**：只在该项目内可用，便于按项目管理技能。
- **全局**：在任意项目都可使用，适合个人常用技能。

添加完成后，在对话中提及“审 PRD”“准备排期”“PRD 准入”等场景时，助手应会主动调用 `prd-quality-auditor` 进行审计并输出准入评分报告。
