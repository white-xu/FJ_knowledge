---
name: library-release
description: Android 多模块 SDK/library 的标准发布提交流程。当用户说"发布 xxx 库"、"提交 xxx 模块"、"release xxx"、"xxx 库发版"、"帮我发布某个 library/module"、"升级版本号"、"打个版本"时，必须使用本 skill。适用于任何包含独立 gradle.properties（含 VERSION 字段）和 README.md 的 Android 多模块工程。本 skill 会自动完成：编译检查 → 版本号更新 → README 更新日志生成 → git 提交，确保每次发布流程规范一致。
---

# Library Release Skill

你正在帮助开发者发布某个 Android library 模块。这是一个标准化的发布流程，目的是确保每次发布都经过编译验证、版本号规范更新、以及清晰的变更记录。

## 发布流程

### Step 1：确认模块名称和项目根目录

- 如果用户没有明确指定模块名，询问他们要发布哪个模块。
- 项目根目录通常是当前工作目录，也可以通过 `git rev-parse --show-toplevel` 确认。

### Step 2：定位模块目录

在项目中找到该模块的目录，确认以下文件存在：
- `{MODULE}/gradle.properties`（必须包含 `VERSION` 字段）
- `{MODULE}/build.gradle` 或 `{MODULE}/build.gradle.kts`

如果找不到模块目录，告知用户并停止。

### Step 3：编译检查

在项目根目录执行编译，验证代码是否能正常构建：

```bash
./gradlew :{MODULE}:assembleRelease
```

- 如果编译**失败**：将错误信息展示给用户，停止流程，提示用户先修复编译错误再发布。
- 如果编译**成功**：继续下一步。
- 编译可能耗时较长（1-5分钟），提前告知用户。

### Step 4：确认新版本号

读取 `{MODULE}/gradle.properties`，找到当前 `VERSION` 字段。

版本号通常为语义化版本：`MAJOR.MINOR.PATCH`（可能带 `-SNAPSHOT` 后缀）。

**询问用户**新版本号，同时给出建议：
- 默认建议：patch +1（如 `1.4.1` → `1.4.2`）
- 如果当前是 SNAPSHOT 版本（如 `1.0.40-SNAPSHOT`），建议去掉 SNAPSHOT 后缀作为正式版

等待用户确认或输入自定义版本号后再继续。

### Step 5：获取 git 提交记录

获取自上次发布以来的提交记录，用于生成更新日志：

```bash
git log --oneline --no-merges -30
```

找到上次该模块发布的 commit（通常格式类似 `build:xxx发布x.x.x` 或 `release: xxx x.x.x`），只取该 commit 之后的提交，过滤掉其他模块的纯构建提交。

### Step 6：更新 gradle.properties 版本号

修改 `{MODULE}/gradle.properties` 中的 `VERSION` 字段为新版本号。

**注意**：只修改 `VERSION=` 这一行，保持文件其他内容和格式完全不变。

### Step 7：更新 README.md

读取 `{MODULE}/README.md`（如果不存在则创建）。

**如果文件不存在**，参考同项目其他模块的 README.md 格式来创建，通常格式为：

```markdown
# {模块名}

# 重点更新日志(随着时间顺序由后往前，主要记录一些涉及 API 接口变更、依赖变更相关内容)

## {新版本号} {YYYY/M/D}
1. {变更内容}
```

**如果文件已存在**，在第一个 `## ` 版本条目之前插入新版本记录，保持与现有格式完全一致。

**生成更新内容的原则**：
- 基于 Step 5 的 git 提交记录提炼，语言通俗易懂，面向外部用户（SDK 使用者）
- 重点描述：新增功能、接口变更、依赖更新、Bug 修复
- 每条变更用一句话说清楚"做了什么"
- 如果用户在触发时已描述了本次变更内容，优先使用用户描述
- 如果 git 记录不足以判断具体变更，询问用户本次主要改了什么，不要写"版本发布"这类无意义的内容

**格式要求**：
- 日期格式与现有内容保持一致（常见：`YYYY/M/D` 月日不补零）
- 编号列表：`1.`、`2.`、`3.` 开头
- 不修改文件中其他任何内容

### Step 8：git 提交

将修改的文件加入暂存区并提交：

```bash
git add {MODULE}/gradle.properties {MODULE}/README.md
git commit -m "{提交信息}"
```

提交信息格式参考该项目的历史提交风格（`git log --oneline -10`），保持一致。

提交完成后，展示本次发布摘要：
- 模块名、版本号（旧 → 新）、更新内容条目

## 注意事项

- 只修改 `gradle.properties` 和 `README.md` 两个文件，不触碰其他文件
- 不要执行 Maven/Nexus 发布（如 `publishReleasePublicationToNexusRepository`），那是独立步骤
- 如果用户在任何步骤中途取消，不要执行 git 提交
- SNAPSHOT 版本是开发中版本，发布正式版时应去掉 SNAPSHOT 后缀
