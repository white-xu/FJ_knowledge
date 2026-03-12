# Figma 只读工作流补充说明

## 配置文件示例

推荐在技能目录中维护：`config/figma-token.json`

推荐内容：

```json
{
  "token_env": "FIGMA_ACCESS_TOKEN",
  "token": ""
}
```

如果你确实需要直接落盘，也可以写成：

```json
{
  "token": "replace-me",
  "token_env": "FIGMA_ACCESS_TOKEN"
}
```

更推荐 `token_env`，避免把真实 token 留在磁盘或仓库里。

## 常用命令

```powershell
$env:FIGMA_ACCESS_TOKEN = "<token>"
python C:/Users/fuxi.yin/.codex/skills/figma-readonly-fetcher/scripts/fetch_figma.py --file-url "https://www.figma.com/design/FILE_KEY/Page"
```

```powershell
python C:/Users/fuxi.yin/.codex/skills/figma-readonly-fetcher/scripts/fetch_figma.py --file-key FILE_KEY --node-id 1:2 --depth 2
```

```powershell
python C:/Users/fuxi.yin/.codex/skills/figma-readonly-fetcher/scripts/fetch_figma.py --config C:/Users/fuxi.yin/.codex/skills/figma-readonly-fetcher/config/figma-token.json --file-key FILE_KEY --include-variables
```

## 缺少 token 时的处理

当 token 未配置时，脚本会提示以下信息：

- 可以直接通过 `--token` 传入
- 可以设置 `FIGMA_ACCESS_TOKEN`
- 可以填写技能目录下的 `config/figma-token.json`

## 常见问题

- HTTP 401 或 403：通常表示 token 无效，或当前账号对该文件没有访问权限。
- variables 接口失败：通常是 seat 或权限不足，不影响文件主结构抓取。
- 无法联网：保留命令模板，提示用户在有网络权限的环境执行。
