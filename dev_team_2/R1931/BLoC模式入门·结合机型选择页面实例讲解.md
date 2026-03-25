# BLoC 模式入门·结合机型选择页面实例讲解

> 面向有 iOS 开发经验的开发者。
> 以本项目 `machine_selection`（机型选择页面）为真实代码示例，从零理解 BLoC 的 Event / State / Bloc 三件套。

---

## 目录

1. [先建立整体认知](#1-先建立整体认知)
2. [第一件套：Event（事件）](#2-第一件套event事件)
3. [第二件套：State（状态）](#3-第二件套state状态)
4. [第三件套：Bloc（处理器）](#4-第三件套bloc处理器)
5. [三件套如何在 UI 里接在一起](#5-三件套如何在-ui-里接在一起)
6. [完整数据流串联](#6-完整数据流串联)
7. [一句话总结](#7-一句话总结)

---

## 1. 先建立整体认知

BLoC 的核心思想：

> **UI 不直接改自己的状态，而是发出「事件」，由 BLoC 处理后产生「新状态」，UI 再根据新状态重绘。**

对应的文件结构（以机型选择为例）：

```
onboarding/
├── bloc/machine_selection/
│   ├── machine_selection_event.dart   ← 第一件套：定义"能发生什么"
│   ├── machine_selection_state.dart   ← 第二件套：定义"UI 长什么样"
│   └── machine_selection_bloc.dart    ← 第三件套：事件 → 逻辑 → 新状态
└── pages/machine_selection/
    └── machine_selection_page.dart    ← UI 层：发事件 + 响应状态
```

**iOS 对比：**

```
UIKit / SwiftUI                     BLoC
────────────────────────────────────────────────────────
用户点击按钮                         用户点击按钮
  ↓                                   ↓
ViewController / ViewModel           UI 发出 Event
直接改属性，直接刷新 UI                ↓
                                    BLoC 处理 Event，产生新 State
                                      ↓
                                    UI 监听 State，自动重绘
```

BLoC 强制把「逻辑」和「UI」分开。UI 只做两件事：**发事件** 和 **响应状态**，绝不直接修改界面。

---

## 2. 第一件套：Event（事件）

**文件：** `lib/fj/digger/onboarding/bloc/machine_selection/machine_selection_event.dart`

```dart
// 所有事件的基类（abstract = 不能直接实例化，只能被继承）
abstract class MachineSelectionEvent extends Equatable {
  const MachineSelectionEvent();
}

// 事件1：用户点击了某个机型卡片
class MachineTypeSelected extends MachineSelectionEvent {
  final MachineType type;            // 携带参数：点的是哪个机型
  const MachineTypeSelected(this.type);

  @override
  List<Object?> get props => [type]; // Equatable 用来判断两个事件是否相同
}

// 事件2：用户点击了确定按钮
class ConfirmMachineType extends MachineSelectionEvent {
  const ConfirmMachineType();        // 无参数，不需要携带数据
}
```

### Event 的本质

**Event = 用户意图的描述。** 只描述「发生了什么」，不包含任何逻辑。

**iOS 类比：**

```swift
// iOS 里你可能会这样定义用户操作
enum MachineSelectionAction {
    case selectMachine(MachineType)   // 对应 MachineTypeSelected
    case confirm                      // 对应 ConfirmMachineType
}
```

或者在 UIKit 里，每个 `@IBAction` 方法就对应一个 Event。

### 注意点

- Event 只是"通知"，不做任何事情，处理逻辑全在 Bloc 里
- 一个页面通常有多个 Event，每种用户操作对应一个
- `extends Equatable` + `props` 是为了让框架能比较两个事件是否相同，固定写法，照着抄即可

---

## 3. 第二件套：State（状态）

**文件：** `lib/fj/digger/onboarding/bloc/machine_selection/machine_selection_state.dart`

```dart
class MachineSelectionState extends Equatable {
  final MachineType selectedType;   // 当前选中的机型
  final bool canProceed;            // 确定按钮是否可点击

  // 初始状态：默认选挖掘机，按钮可点
  const MachineSelectionState({
    this.selectedType = MachineType.excavator,
    this.canProceed = true,
  });

  // 产生"改了某个字段"的新状态，其他字段保持不变
  MachineSelectionState copyWith({
    MachineType? selectedType,
    bool? canProceed,
  }) {
    return MachineSelectionState(
      selectedType: selectedType ?? this.selectedType,
      canProceed: canProceed ?? this.canProceed,
    );
  }

  @override
  List<Object?> get props => [selectedType, canProceed];
}
```

### State 的本质

**State = UI 在某一时刻应该长什么样的完整描述。**

State 里有什么字段，UI 就能展示什么信息。UI 上的每一个"可变的视觉元素"，背后都对应 State 里的一个字段：

| State 字段 | UI 上的体现 |
|-----------|-----------|
| `selectedType` | 哪张机型卡片显示选中样式（边框、勾选图标） |
| `canProceed` | 确定按钮是否为可点击状态 |

**iOS SwiftUI 类比：**

```swift
// 等价于 SwiftUI ViewModel 里的所有 @Published 属性
class MachineSelectionViewModel: ObservableObject {
    @Published var selectedType: MachineType = .excavator
    @Published var canProceed: Bool = true
}
```

### 关键规则：State 是不可变的（Immutable）

不能直接修改 State 的字段：

```dart
// ❌ 错误：不能直接改
state.selectedType = MachineType.grader;

// ✅ 正确：用 copyWith 产生一个全新的 State 对象
emit(state.copyWith(selectedType: MachineType.grader));
```

这和 Swift struct 的值语义完全一样——你不能修改一个 struct 的某个字段，只能复制一份改好再赋值。

---

## 4. 第三件套：Bloc（处理器）

**文件：** `lib/fj/digger/onboarding/bloc/machine_selection/machine_selection_bloc.dart`

```dart
class MachineSelectionBloc
    extends Bloc<MachineSelectionEvent, MachineSelectionState> {

  // 构造函数：两件事——设置初始 State，注册每种 Event 的处理函数
  MachineSelectionBloc() : super(const MachineSelectionState()) {
    on<MachineTypeSelected>(_onTypeSelected);  // 这类事件 → 交给这个函数处理
    on<ConfirmMachineType>(_onConfirm);
  }

  // 处理"选了某个机型"
  Future<void> _onTypeSelected(
    MachineTypeSelected event,               // 拿到事件（含参数）
    Emitter<MachineSelectionState> emit,     // emit = 发射新状态的工具
  ) async {
    emit(state.copyWith(selectedType: event.type));
    // ↑ 只改 selectedType，canProceed 保持不变
    // ↑ emit 一调用，UI 立刻收到通知并重绘
  }

  // 处理"点了确定按钮"
  Future<void> _onConfirm(
    ConfirmMachineType event,
    Emitter<MachineSelectionState> emit,
  ) async {
    // 这里没有 emit，因为点确定不需要改状态
    // 实际的页面跳转逻辑由 UI 层处理（见 page 代码）
  }
}
```

### Bloc 的本质

**Bloc = 收到 Event → 执行业务逻辑 → emit 新 State。**

`emit` 就是通知 UI「状态变了，你该刷新了」，等价于给 SwiftUI 的 `@Published` 属性赋新值。

**iOS 类比：**

```swift
// 等价于 ViewModel 里的方法
func selectMachine(_ type: MachineType) {
    selectedType = type   // 赋值给 @Published，View 自动重绘
}
```

### 构造函数里的 `on<EventType>(handler)` 是什么？

这是「事件注册」，告诉 Bloc：

> "当收到 `MachineTypeSelected` 类型的事件时，调用 `_onTypeSelected` 函数来处理。"

类比 iOS UIKit 里给按钮绑定事件：

```swift
button.addTarget(self, action: #selector(handleTap), for: .touchUpInside)
// on<MachineTypeSelected>(_onTypeSelected) 做的是同一件事
```

---

## 5. 三件套如何在 UI 里接在一起

**文件：** `lib/fj/digger/onboarding/pages/machine_selection/machine_selection_page.dart`

UI 层只需要掌握三个 API：

### ① BlocProvider：创建并注入 BLoC 实例（第 35~38 行）

```dart
return BlocProvider(
  create: (context) => MachineSelectionBloc(),  // 创建 BLoC
  child: _MachineSelectionView(...),            // 子树都能访问这个 BLoC
);
```

**类比 iOS：** 相当于创建 ViewModel 并通过 `@StateObject` 或 `.environmentObject()` 注入给子视图。

`BlocProvider` 管理 BLoC 的生命周期——页面销毁时，BLoC 也自动销毁。

---

### ② BlocBuilder：监听 State，自动重绘 UI（第 75~93 行）

```dart
BlocBuilder<MachineSelectionBloc, MachineSelectionState>(
  builder: (context, state) {   // state 永远是最新的状态
    return Column(
      children: [
        _buildMachineGrid(context, state),    // 把 state 传下去，子组件用
        _buildConfirmButton(context, state),
      ],
    );
  },
)
```

每次 Bloc `emit` 了新状态，`builder` 函数就重新执行一次，UI 自动刷新。

**类比 iOS SwiftUI：** 就是 `body` 里用了 `@Published` 属性，属性变了 `body` 重新计算。

---

### ③ context.read：发出 Event（第 162 行、第 254 行）

```dart
// 用户点了某个机型卡片 → 发出"选择机型"事件
onTap: () {
  context.read<MachineSelectionBloc>().add(MachineTypeSelected(type));
  //          ↑ 找到当前 BLoC 实例    ↑ 发出事件，携带参数
}

// 用户点了确定按钮 → 发出"确认"事件
onPressed: () {
  context.read<MachineSelectionBloc>().add(const ConfirmMachineType());
}
```

`.add(event)` = 把事件投入 BLoC，BLoC 处理完后 `emit` 新状态，`BlocBuilder` 收到后重绘。

**类比 iOS：** 相当于调用 ViewModel 的方法：`viewModel.selectMachine(type)`。

---

### 补充：State 怎么影响 UI 的具体展示

以机型卡片为例（第 122 行）：

```dart
Widget _buildMachineCard(BuildContext context, MachineType type, MachineSelectionState state) {
  final isSelected = state.selectedType == type;  // 从 state 里读，不是本地变量
  final isAvailable = type.isAvailable;

  return GestureDetector(
    // ...
    child: Container(
      decoration: BoxDecoration(
        // 选中时显示深色边框，未选中透明边框
        border: Border.all(
          color: isSelected ? const Color(0xFF292C31) : Colors.transparent,
        ),
      ),
      // ...
    ),
  );
}
```

UI 里没有任何 `if (xxx) setState(...)` 这样的写法，界面的每一个视觉细节都是由 `state` 里的字段**声明式**决定的。这和 SwiftUI 的思维完全一致。

---

## 6. 完整数据流串联

以「用户点击挖掘机卡片」这一个操作为例，完整走一遍：

```
① 用户手指点击挖掘机卡片
        ↓
② GestureDetector.onTap 触发
        ↓
③ context.read<MachineSelectionBloc>().add(MachineTypeSelected(MachineType.excavator))
   （UI 把"用户选了挖掘机"这个意图，以 Event 的形式投给 BLoC）
        ↓
④ BLoC 内部：on<MachineTypeSelected> 匹配，执行 _onTypeSelected
        ↓
⑤ emit(state.copyWith(selectedType: MachineType.excavator))
   （产生新 State：selectedType 改了，canProceed 不变）
        ↓
⑥ BlocBuilder 收到新 State，builder 函数重新执行
        ↓
⑦ _buildMachineCard 里 isSelected = (state.selectedType == MachineType.excavator) = true
        ↓
⑧ 挖掘机卡片：边框变深色，左上角出现选中勾图标
```

整个流程，UI 代码里**没有一行直接操作界面**，全部是「发事件 → 等新状态 → 根据状态描述 UI」。

---

## 7. 一句话总结

| 件 | 文件 | 职责 | iOS 类比 |
|---|------|------|---------|
| **Event** | `*_event.dart` | 描述用户做了什么 | `enum Action` / `@IBAction` |
| **State** | `*_state.dart` | 描述 UI 现在应该长什么样 | ViewModel 里所有 `@Published` 属性的集合 |
| **Bloc** | `*_bloc.dart` | 收到 Event → 处理逻辑 → emit 新 State | ViewModel 里处理业务的方法 |

**UI 层的三个 API：**

| API | 作用 | iOS 类比 |
|-----|------|---------|
| `BlocProvider` | 创建并注入 BLoC | `@StateObject` / `.environmentObject()` |
| `BlocBuilder` | 监听 State，自动重绘 | SwiftUI `body` 使用 `@Published` 属性 |
| `context.read<XxxBloc>().add(event)` | 发出事件 | 调用 `viewModel.someMethod()` |

---

## 下一步

机型选择是本项目最简单的 BLoC 示例（逻辑极少，State 字段极少）。
理解了这个后，下一个建议看：

**`panel_selection`（面板选择）**

位置：`lib/fj/digger/onboarding/bloc/panel_selection/`

它比 machine_selection 多了：
- 更多 State 字段
- Event 处理时有异步操作（网络请求）
- BLoC 内部调用 Service 层

走完这两个，整个项目所有页面的 BLoC 你都能读懂。
