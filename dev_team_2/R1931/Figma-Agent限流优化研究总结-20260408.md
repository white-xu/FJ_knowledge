# Figma Agent 限流优化研究总结

**日期**: 2026-04-08
**背景**: 在 Claude Code 中通过 Figma MCP Server 访问设计稿时，频繁触发 Figma API 429 限流，严重影响开发效率。

---

## 一、问题分析

### 1.1 限流现象

- 调用 `get_figma_data` 或 `download_figma_images` 时，Figma API 返回 HTTP 429 (Too Many Requests)
- 在 UI 对齐调试场景下，需要反复查看设计稿节点数据，API 调用量大
- 限流恢复时间不固定，通常需要等待数分钟

### 1.2 根因

- Figma API 对 Personal Access Token 有严格的速率限制
- Claude Code 每次对话都会重新请求相同的设计数据，无任何缓存机制
- MCP Server（figma-developer-mcp）本身不带缓存功能

---

## 二、优化方案

### 2.1 方案一：MCP 缓存代理（已实施）

在原始 `figma-developer-mcp` 外层包裹一个 Node.js 缓存代理脚本。

**实现文件**: `~/.claude/scripts/figma-mcp-cached.js`

**核心原理**:
- 作为 stdio MCP Server 运行，拦截 Claude ↔ MCP 的 JSON-RPC 消息
- 对 `get_figma_data` 请求，先查本地文件缓存
- 命中缓存直接返回，未命中则转发给原始 MCP 并缓存结果
- 缓存有效期 24 小时，存储在 `~/.claude/figma_cache/`

**配置方式** (`~/.claude/.mcp.json`):
```json
{
  "mcpServers": {
    "figma": {
      "command": "node",
      "args": ["~/.claude/scripts/figma-mcp-cached.js", "--figma-api-key=<KEY>", "--stdio"]
    }
  }
}
```

**缓存策略**:
| 请求类型 | 是否缓存 | 原因 |
|---------|---------|------|
| `get_figma_data` | 是 | 设计数据短期内不变 |
| `download_figma_images` | 否 | 返回的图片 URL 会过期 |

**优点**:
- 对 Claude Code 透明，无需改变使用习惯
- 同一节点 24h 内只请求一次 API
- 支持跨对话复用缓存

**局限**:
- 首次请求仍会调用 API，如果已经被限流则无法缓存
- 设计稿更新后需要等缓存过期或手动清除

### 2.2 方案二：批量预导出脚本（已实施）

一次性将所有需要的设计节点数据导出为本地 JSON 文件。

**实现文件**: `scripts/export_figma_design.js`

**核心特性**:
- 预定义所有需要导出的节点列表（含 nodeId、名称、深度）
- 请求间隔 2 秒，避免触发限流
- 限流时自动指数退避重试（最多 3 次）
- 输出到 `docs/figma_design_data/`，生成索引文件 `_index.json`

**适用场景**:
- 开始新迭代时，先批量导出设计数据
- API 限流严重时，用本地数据代替实时 API 调用

### 2.3 方案三：浏览器自动化（未实施）

通过 Claude Code 的 Computer Use 模式直接操控浏览器查看 Figma 页面。

**结论**: 当前 Claude Code CLI 模式不支持屏幕控制，需要 Computer Use（cowork）模式才能实现。暂不可行。

---

## 三、最佳实践建议

1. **日常开发**: 使用 MCP 缓存代理，自动减少重复请求
2. **新迭代启动**: 运行 `node scripts/export_figma_design.js` 预导出设计数据
3. **缓存清理**: 设计稿有更新时，删除 `~/.claude/figma_cache/` 下对应文件
4. **限流应急**: 被限流后等待 3-5 分钟再重试，或直接读取预导出的 JSON 文件
5. **节点管理**: 在 `export_figma_design.js` 的 `NODES_TO_EXPORT` 中维护需要关注的设计节点列表

---

## 四、文件清单

| 文件 | 用途 |
|-----|------|
| `~/.claude/scripts/figma-mcp-cached.js` | MCP 缓存代理脚本 |
| `~/.claude/.mcp.json` | MCP Server 配置 |
| `~/.claude/figma_cache/` | 缓存数据目录 |
| `scripts/export_figma_design.js` | 批量导出脚本 |
| `docs/figma_design_data/` | 预导出数据目录 |
