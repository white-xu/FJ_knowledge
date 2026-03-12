---
name: figma-readonly-fetcher
description: 用于只读获取 Figma 文件、节点和变量信息。适合在本地实现界面、分析布局、提取设计 token、生成 JSON 快照等场景使用，不会回写 Figma。
---

# Figma 只读抓取器

这个技能用于读取 Figma 设计数据，并生成便于实现和排查的本地 JSON 产物。

## 快速开始

1. 默认优先读取 `config/figma-token.json`，如需更多配置示例再看 `references/figma-readonly-workflow.md`。
2. 用 `scripts/fetch_figma.py` 传入 Figma 链接或 file key。
3. token 推荐放在环境变量里，或写在本技能目录内的配置文件中；不要提交真实 token。
4. 同时保留原始 JSON 和摘要 JSON，方便后续实现或二次分析。

## Token 配置

默认配置文件：`config/figma-token.json`

推荐写法：

```json
{
  "token_env": "FIGMA_ACCESS_TOKEN",
  "token": ""
}
```

推荐优先级：

1. `--token`
2. `--config` 指定的配置文件里的 `token`
3. `--config` 指定的配置文件里的 `token_env`
4. 技能目录下 `config/figma-token.json` 中的 `token` 或 `token_env`
5. `FIGMA_ACCESS_TOKEN`

如果没有配置 token，脚本会提示用户去设置 `FIGMA_ACCESS_TOKEN`，或补齐 `config/figma-token.json`。

## 工作流

### 1. 判断抓取范围

用户给的是普通 Figma 链接时，优先用 `--file-url`。

已经知道 file key 时，使用 `--file-key`。

只需要某个页面、Frame、组件或节点时，传 `--node-id`。

需要变量或设计 token 时，加上 `--include-variables`。如果当前 token 权限不足，继续保留主结果，并单独报告 variables 请求失败原因。

### 2. 安全处理凭证

如果用户把 token 直接贴在对话里，只在当前任务中短暂使用，不要写回仓库源码。

优先引导用户：

- 设置环境变量 `FIGMA_ACCESS_TOKEN`
- 或修改技能目录内的 `config/figma-token.json`

### 3. 运行脚本

示例：

```powershell
$env:FIGMA_ACCESS_TOKEN = "<token>"
python C:/Users/fuxi.yin/.codex/skills/figma-readonly-fetcher/scripts/fetch_figma.py --file-url "https://www.figma.com/design/FILE_KEY/Page?node-id=1-2"
```

```powershell
python C:/Users/fuxi.yin/.codex/skills/figma-readonly-fetcher/scripts/fetch_figma.py --file-key FILE_KEY --node-id 1:2 --depth 2 --include-variables
```

```powershell
python C:/Users/fuxi.yin/.codex/skills/figma-readonly-fetcher/scripts/fetch_figma.py --config C:/Users/fuxi.yin/.codex/skills/figma-readonly-fetcher/config/figma-token.json --file-url "https://www.figma.com/design/FILE_KEY/Page"
```

### 4. 使用输出结果

原始 JSON 适合后续脚本或精确字段分析。

摘要 JSON 适合实现阶段快速读取以下信息：

- 文件基础信息
- 页面名称
- 纯色样式
- 文本样式
- Auto Layout 节点
- 组件数量
- 变量数量

## 约束

这是只读技能，不要描述成双向同步。

不要把真实 token 提交到仓库。

如果网络受限，明确告诉用户技能和命令已经准备好，并给出可在本地执行的准确命令。

如果后续要生成 UI 代码，以抓取到的 JSON 为准，不要凭记忆复述设计稿。
