# Flutter/Dart 代码审查参考规范

## 空安全

```dart
// ✅ 正确：明确可空性
String? name;
final String title;

// ❌ 避免：不必要的 late
late String value;  // 仅在确定初始化时使用

// ✅ 正确：安全调用
final len = name?.length ?? 0;
```

## 异步与资源释放

```dart
// ✅ 正确：dispose 中取消
class _MyState extends State<MyPage> {
  StreamSubscription? _sub;
  @override
  void initState() {
    super.initState();
    _sub = stream.listen((_) {});
  }
  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}

// ✅ 正确：async 中检查 mounted
Future<void> _load() async {
  final data = await fetch();
  if (!mounted) return;
  setState(() => _data = data);
}
```

## Widget 性能

```dart
// ❌ 避免：build 中创建新集合
Widget build(BuildContext context) {
  return ListView(children: [Widget(), Widget()]);  // 每次 build 新建
}

// ✅ 正确：使用 builder 或提取为常量
ListView.builder(itemBuilder: (_, i) => Item(i));

// ❌ 避免：build 中创建回调
onPressed: () => doSomething()  // 每次 build 新建函数

// ✅ 若逻辑简单可接受；复杂逻辑提取为方法
void _onPressed() => doSomething();
onPressed: _onPressed;
```

## Provider 使用

```dart
// ✅ 只读时用 read
context.read<MyViewModel>().doSomething();

// ✅ 需要监听变化时用 watch
final vm = context.watch<MyViewModel>();

// ⚠️ 注意：watch 在 build 中调用，会随依赖重建
```

## 导入顺序

1. `dart:` 库
2. `package:` 第三方包
3. 相对路径 `../../`
