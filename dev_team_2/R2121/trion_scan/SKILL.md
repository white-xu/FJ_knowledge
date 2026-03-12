---
name: flutter-dart-code-review
description: Reviews Flutter/Dart code for quality, performance, and best practices. Use when reviewing pull requests, examining Dart/Flutter code changes, or when the user asks for a code review.
---

# Flutter/Dart 代码审查

## 快速开始

审查 Flutter/Dart 代码时，按以下维度检查：

1. **正确性与健壮性**：逻辑正确、边界处理、空安全
2. **性能**：Widget 重建、异步操作、内存泄漏
3. **Flutter 最佳实践**：生命周期、状态管理、构建模式
4. **可维护性**：命名、职责单一、可测试性

## 审查清单

### Dart 语言层面
- [ ] 正确使用 null safety（`?`、`!`、`late` 使用恰当）
- [ ] 异步代码使用 `async/await`，避免 `.then()` 链
- [ ] `StreamSubscription`、`Timer` 等在 `dispose` 中正确取消
- [ ] 优先使用 `const` 构造函数
- [ ] 避免 `dynamic`，必要时使用 `Object?`

### Flutter Widget 层面
- [ ] StatefulWidget 的 `dispose` 中释放资源
- [ ] 使用 `context.read`/`context.watch` 时确保在 `build` 或 `initState` 后
- [ ] 检查 `mounted` 后再调用 `setState` 或使用 `context`
- [ ] 大列表使用 `ListView.builder` 而非 `ListView(children: [...])`
- [ ] 避免在 `build` 中创建新对象（如 `[]`、`{}`）

### 状态管理（Provider/Bloc）
- [ ] ViewModel 继承 `ChangeNotifier` 时正确调用 `notifyListeners()`
- [ ] 避免在 `notifyListeners()` 后同步修改状态导致循环
- [ ] Bloc 的 `emit` 使用 `copyWith` 或新实例，不直接修改 state

### 架构与结构
- [ ] 单一职责：Widget 负责 UI，逻辑在 ViewModel/Bloc
- [ ] 模型使用 `@JsonSerializable` 或 `freezed` 保持不可变
- [ ] 导入顺序：dart → package → 相对路径

### 安全与错误处理
- [ ] 网络/IO 操作有 try-catch 和用户可理解的错误提示
- [ ] 敏感信息不硬编码，使用环境变量或配置

## 反馈格式

- 🔴 **必须修复**：影响正确性、安全或严重性能问题
- 🟡 **建议改进**：可读性、可维护性、潜在问题
- 🟢 **可选优化**：代码风格、小优化

## 项目特定约定

本项目使用：
- **状态管理**：Provider + Bloc
- **格式化**：`trailing_commas: preserve`
- **Lint**：`flutter_lints`
- **模型**：`json_serializable`、`freezed`

## 更多参考

- 详细规范见 [reference.md](reference.md)
- 审查示例见 [examples.md](examples.md)
