# ISOBUS 知识库

本仓库用于存放本地 ISOBUS 知识库，并通过索引优先的方式进行轻量级检索，避免直接进行大范围全文扫描。

## 目录结构

- `protocol/`：标准化的 ISO 11783 协议栈文档，包含 `protocol/index.md` 以及 `protocol/1.md` 到 `protocol/14.md`
- `reference-design/`：参考设计、实现经验和后续持续沉淀的知识文档
- `.codex/skills/isobus-knowledge-base/`：Codex 使用的 ISOBUS 知识库技能
- `.cursor/skills/document-index-retrieval/`：兼容现有 Cursor 工作流的索引检索技能

## 检索流程

1. 先读取对应的本地索引。
2. 再定位最相关的文件与章节。
3. 只读取回答问题所需的原文片段。
4. 回答时标注明确的文件路径和章节来源。

协议类问题使用 `protocol/index.md` 进行定位；参考设计与经验沉淀类问题使用 `reference-design/index.md` 进行定位。
