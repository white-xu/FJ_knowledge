# FJD Trion Scan — 代码审查指南

> 适用项目：Flutter 3.38.6（FVM 管理），Android/iOS 双端，含 C++ 原生库 `fjdtrionmodel`。

---

## 审查等级定义

- 🔴 **必须修复**：影响正确性、崩溃、安全、严重性能问题，不合并
- 🟡 **建议改进**：可维护性、潜在 bug、不符合项目约定
- 🟢 **可选优化**：代码风格、小优化、可读性

---

## 一、Dart 语言基础

### 空安全

```dart
// ✅ 明确可空性
String? name;
final String title;
final len = name?.length ?? 0;

// ❌ 避免不必要的 late（确定会在使用前初始化才用）
late String value;

// ❌ 禁止强制解包未验证的可空值
final x = someNullable!.doThing();  // 可能崩溃
```

审查时检查：
- `!` 操作符每处都要有充分理由，否则 🔴
- `late` 声明的变量是否真的能保证在访问前被赋值

### 异步

```dart
// ✅ 用 async/await，不用 .then() 链
final data = await fetchData();

// ✅ async 方法里操作 UI 前检查 mounted
Future<void> _load() async {
  final data = await fetch();
  if (!mounted) return;
  setState(() => _data = data);
}
```

审查时检查：
- async 方法用 `context` 或 `setState` 前是否检查 `mounted` — 缺失为 🔴
- `.then()` 链超过 2 层 → 🟡 建议改 `async/await`

### 资源释放

```dart
class _MyState extends State<MyPage> {
  StreamSubscription? _sub;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _sub = stream.listen((_) {});
    _timer = Timer.periodic(...);
  }

  @override
  void dispose() {
    _sub?.cancel();
    _timer?.cancel();
    super.dispose();
  }
}
```

审查时检查：
- `StreamSubscription`、`Timer`、`AnimationController`、`TextEditingController`、`ScrollController` 等是否都在 `dispose` 中释放 — 缺失为 🔴
- ViewModel 继承 `ChangeNotifier` 时，`dispose` 中是否调用 `super.dispose()`

---

## 二、Flutter Widget

### 构建性能

```dart
// ❌ build 里创建新集合 / 新回调
Widget build(BuildContext context) {
  return ListView(children: [Widget1(), Widget2()]);  // 每次 rebuild 新建
}

// ✅ 大列表用 builder
ListView.builder(itemBuilder: (_, i) => Item(i));

// ✅ 不变的子树提取为 const
const SizedBox(height: 16)
```

审查时检查：
- 列表超过 20 项是否用了 `ListView.builder` / `SliverList` — 否则 🟡
- `build` 里有无频繁创建大对象 — 🟡
- 能用 `const` 的地方有没有用

### StatefulWidget 生命周期

- `initState` 只做同步初始化，异步操作放 `initState` 里 `Future.microtask(() => ...)` 或单独方法
- 不在 `build` 里调用 `context.read()`（读取不需要响应变化时应在事件回调里调用）
- `didUpdateWidget` 内对比 `oldWidget` 和新 `widget` 再决定是否重新加载

---

## 三、状态管理（Provider + ChangeNotifier）

本项目用 Provider，ViewModel 在 `lib/provider/` 和 `lib/phone_scanner/providers/`，全局注册在 `lib/app.dart`。

```dart
// ✅ 只读时用 read（不触发重建）
context.read<MyViewModel>().doSomething();

// ✅ 需要响应变化时用 watch（在 build 内调用）
final vm = context.watch<MyViewModel>();

// ❌ 在 build 以外用 watch
void initState() {
  context.watch<MyViewModel>();  // 错误，只能在 build 里用
}
```

审查时检查：
- `notifyListeners()` 调用后有无同步再修改状态（导致额外重建）— 🟡
- ViewModel 里是否混入了 UI 逻辑（应只有数据和业务）— 🟡
- 新 ViewModel 是否已注册到 `lib/app.dart` 的 `MultiProvider`

---

## 四、平台 Channel（Pigeon）

`lib/native/` 是 Pigeon 生成的代码，**禁止手动编辑**。

修改流程：
```bash
# 1. 编辑 pigeons/<file>.dart
# 2. 重新生成
dart run pigeon --input pigeons/<file>.dart
# 3. iOS 和 Android 对应文件同步更新
```

审查时检查：
- PR 里有无直接修改 `lib/native/**` 的手动改动 — 有则 🔴
- AP 模式下的网络请求：发请求前是否通过 `use_4g_network_api` 切到 4G，请求完成后是否解绑 — 缺失为 🔴

---

## 五、架构约定

### 分层职责

| 层 | 路径 | 职责 |
|---|---|---|
| Screen | `lib/screens/` | 纯 UI，不含业务逻辑 |
| ViewModel | `lib/provider/` `lib/phone_scanner/providers/` | 状态 + 业务，不含 UI |
| Service | `lib/services/` | 远程 API、固件更新 |
| Model | `lib/model/` | 数据结构，用 `json_serializable` |
| Utils | `lib/utils/` | HTTP (Dio)、日志 (XLog/MARS)、BLE 工具 |

审查时检查：
- Screen 里有无直接调用 API / 处理业务逻辑 — 🔴
- ViewModel 里有无 `BuildContext`、Widget 引用 — 🔴

### 模型与代码生成

- 模型类用 `@JsonSerializable`，修改后要跑：
  ```bash
  dart run build_runner build --delete-conflicting-outputs
  ```
- PR 里修改了模型但 `.g.dart` 没更新 — 🔴

### 导入顺序

```dart
// 1. dart: 标准库
import 'dart:async';
// 2. package: 第三方
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// 3. 相对路径
import '../../model/scan_model.dart';
```

---

## 六、本地化（l10n）

文案修改只编辑 `lib/l10n/intl_*.arb`，**不要**手动跑 `gen-l10n` 或 `intl_utils:generate`，IDE 插件自动生成。

审查时检查：
- 新增语言是否同步加到 `lib/provider/change_language.dart` 的 `supportedLanguages` — 缺失 🔴
- 硬编码中文/英文字符串（应走 l10n）— 🟡

---

## 七、安全与配置

- 敏感信息（密钥、Token）不得硬编码，走 `--dart-define` 注入
- 构建时必须指定 flavor：`fvm flutter build apk --release --flavor china`
- `versionCode` 必须 ≥ 20（低于此值会破坏 OTA 升级）— 🔴
- Android 签名需要 `android/lidar.jks`，PR 中不得提交 jks 文件

---

## 八、错误处理

```dart
// ✅ 网络/IO 有 try-catch，给用户可理解的提示
try {
  final result = await api.uploadScan();
} on DioException catch (e) {
  _showError(context, '上传失败，请检查网络');
  XLog.e('upload failed: $e');
}

// ❌ 吞异常
try {
  ...
} catch (_) {}  // 啥都不做
```

审查时检查：
- 网络请求、文件 IO 是否有 try-catch — 缺失 🟡（核心流程缺失 🔴）
- catch 块是否至少记了日志（用 `XLog`）

---

## 九、C++ 原生库（fjdtrionmodel）

- 构建用 CMake + Conan（依赖 PCL、OpenCV、Eigen、Ceres、Sophus）
- Dart 侧通过 Pigeon 调用，不直接 FFI
- 原生库改动需确认 iOS 和 Android 双端都验证过

---

## 十、PR 提交要求

1. **代码格式**：提交前跑 `./format_code.sh`
2. **测试**：改动涉及逻辑的，需附带或更新单元测试（`fvm flutter test`）
3. **构建验证**：Android 改动需在物理设备上跑通（不支持模拟器），`fvm flutter run --flavor china`
4. **生成文件同步**：模型、Pigeon、l10n 相关改动的生成文件必须一并提交
5. **描述**：说明改了什么、为什么改、如何验证

---

## 快速 Checklist

```
□ 空安全：! 操作符有没有裸用
□ async：mounted 检查
□ dispose：所有订阅/控制器都释放了
□ build 性能：大列表用 builder，无裸 new 集合
□ 分层：Screen 无业务，ViewModel 无 context/Widget
□ Pigeon：lib/native 未手动改动
□ AP 模式：网络请求前后 4G 绑定/解绑
□ 模型：.g.dart 已更新
□ l10n：无硬编码字符串，新语言加入 supportedLanguages
□ versionCode ≥ 20
□ format_code.sh 已跑
□ 测试通过
```
