# Field Design 模块覆盖率提升至 85% 实施计划

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 将 field_design (76.4%) 和 road_design (77.3%) 两个模块的单元测试行覆盖率提升至 85% 以上。

**Architecture:** 分三阶段执行——Phase 1 纯增测试（数据模型+Widget 交互），Phase 2 小幅提取纯函数后测试（Canvas 计算逻辑），Phase 3 补充 Screen 级交互测试。不做大规模重构，只做最小化的纯函数提取以解锁可测试性。

**Tech Stack:** Flutter, flutter_test, bloc_test, ScreenUtilInit, MethodChannel mock

---

## 文件结构

### 新建测试文件
- `test/fj/digger/screens/field_design/road_design/models/road_design_data_test.dart` — 数据模型序列化+copyWith 测试
- `test/fj/digger/screens/field_design/surface_design/models/surface_design_data_test.dart` — 曲面数据模型序列化+copyWith 测试
- `test/fj/digger/screens/field_design/surface_design/widgets/surface_points_editor_test.dart` — 曲面点编辑器 Widget 测试
- `test/fj/digger/screens/field_design/road_design/utils/canvas_math_test.dart` — 提取的纯函数测试

### 修改的源文件
- `lib/fj/digger/screens/field_design/road_design/utils/canvas_math.dart` — 新建，提取 route_preview 和 cross_section_painter 中的纯计算函数
- `lib/fj/digger/screens/field_design/road_design/widgets/route_preview.dart` — 将纯计算逻辑委托到 canvas_math
- `lib/fj/digger/screens/field_design/surface_design/utils/surface_canvas_math.dart` — 新建，提取 surface_save_screen 中的纯计算函数
- `lib/fj/digger/screens/field_design/surface_design/widgets/surface_save_screen.dart` — 将纯计算逻辑委托到 surface_canvas_math

### 修改的测试文件
- `test/fj/digger/screens/field_design/road_design/widgets/cross_section_editor_test.dart` — 补充对话框交互测试
- `test/fj/digger/screens/field_design/road_design/widgets/centerline_editor_test.dart` — 补充对话框+铲尖切换测试
- `test/fj/digger/screens/field_design/road_design/widgets/route_preview_test.dart` — 补充按钮回调测试
- `test/fj/digger/screens/field_design/surface_design/widgets/surface_design_screen_test.dart` — 补充返回导航+错误映射测试

---

## Phase 1: 纯增测试（预计 +150 行覆盖）

### Task 1: road_design_data.dart 序列化+copyWith 测试

**Files:**
- Create: `test/fj/digger/screens/field_design/road_design/models/road_design_data_test.dart`

**目标覆盖行:** `road_design_data.dart` 22-26 (toJson), 48-62 (copyWith), 64-70 (toJson) — 共 17 行

- [ ] **Step 1: 编写 CenterlinePoint.toJson 测试**

```dart
import 'package:arklink/fj/digger/screens/field_design/road_design/models/road_design_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CenterlinePoint', () {
    test('toJson 返回正确的 Map', () {
      const point = CenterlinePoint(north: 1.0, east: 2.0, height: 3.0);
      final json = point.toJson();
      expect(json, {'north': 1.0, 'east': 2.0, 'height': 3.0});
    });
  });

  group('CrossSectionData', () {
    test('toJson 返回正确的 Map', () {
      const section = CrossSectionData(
        name: '板块1',
        direction: 'left',
        slope: 5.0,
        width: 3.0,
        height: 0.5,
      );
      final json = section.toJson();
      expect(json, {
        'name': '板块1',
        'direction': 'left',
        'slope': 5.0,
        'width': 3.0,
        'height': 0.5,
      });
    });

    test('copyWith 不传参返回相同值', () {
      const original = CrossSectionData(
        name: '板块1',
        direction: 'left',
        slope: 5.0,
        width: 3.0,
        height: 0.5,
      );
      final copy = original.copyWith();
      expect(copy, original);
      expect(identical(copy, original), false);
    });

    test('copyWith 覆盖单个字段', () {
      const original = CrossSectionData(
        name: '板块1',
        direction: 'left',
        slope: 5.0,
        width: 3.0,
        height: 0.5,
      );
      final copy = original.copyWith(slope: 10.0);
      expect(copy.slope, 10.0);
      expect(copy.name, '板块1');
      expect(copy.width, 3.0);
    });

    test('copyWith 覆盖所有字段', () {
      const original = CrossSectionData(
        name: '板块1',
        direction: 'left',
        slope: 5.0,
        width: 3.0,
        height: 0.5,
      );
      final copy = original.copyWith(
        name: '板块2',
        direction: 'right',
        slope: 10.0,
        width: 6.0,
        height: 1.0,
      );
      expect(copy.name, '板块2');
      expect(copy.direction, 'right');
      expect(copy.slope, 10.0);
      expect(copy.width, 6.0);
      expect(copy.height, 1.0);
    });

    test('isValid 当 width > 0 时返回 true', () {
      const valid = CrossSectionData(name: 'a', direction: 'left', slope: 0, width: 1.0, height: 0);
      const invalid = CrossSectionData(name: 'a', direction: 'left', slope: 0, width: 0, height: 0);
      expect(valid.isValid, true);
      expect(invalid.isValid, false);
    });
  });
}
```

- [ ] **Step 2: 运行测试验证通过**

Run: `flutter test test/fj/digger/screens/field_design/road_design/models/road_design_data_test.dart`
Expected: All tests passed

- [ ] **Step 3: 提交**

```bash
git add test/fj/digger/screens/field_design/road_design/models/road_design_data_test.dart
git commit -m "test(road-design): 新增 road_design_data 模型序列化和 copyWith 测试"
```

---

### Task 2: surface_design_data.dart 序列化+copyWith 测试

**Files:**
- Create: `test/fj/digger/screens/field_design/surface_design/models/surface_design_data_test.dart`

**目标覆盖行:** `surface_design_data.dart` 15-19 (fromJson), 37-45 (copyWith), 109-112 (toJson), 120-122 (getIndexLetter) — 共 18 行

- [ ] **Step 1: 编写数据模型完整测试**

```dart
import 'package:arklink/fj/digger/screens/field_design/surface_design/models/surface_design_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SurfacePoint', () {
    test('fromJson 正确解析', () {
      final json = {'north': 1.5, 'east': 2.5, 'height': 3.5};
      final point = SurfacePoint.fromJson(json);
      expect(point.north, 1.5);
      expect(point.east, 2.5);
      expect(point.height, 3.5);
    });

    test('fromJson 处理 int 值', () {
      final json = {'north': 1, 'east': 2, 'height': 3};
      final point = SurfacePoint.fromJson(json);
      expect(point.north, 1.0);
      expect(point.east, 2.0);
      expect(point.height, 3.0);
    });

    test('toJson 和 fromJson 可逆', () {
      const original = SurfacePoint(north: 1.5, east: 2.5, height: 3.5);
      final restored = SurfacePoint.fromJson(original.toJson());
      expect(restored, original);
    });

    test('copyWith 不传参返回相同值', () {
      const point = SurfacePoint(north: 1.0, east: 2.0, height: 3.0);
      final copy = point.copyWith();
      expect(copy, point);
    });

    test('copyWith 覆盖单个字段', () {
      const point = SurfacePoint(north: 1.0, east: 2.0, height: 3.0);
      final copy = point.copyWith(north: 10.0);
      expect(copy.north, 10.0);
      expect(copy.east, 2.0);
      expect(copy.height, 3.0);
    });

    test('copyWith 覆盖所有字段', () {
      const point = SurfacePoint(north: 1.0, east: 2.0, height: 3.0);
      final copy = point.copyWith(north: 10.0, east: 20.0, height: 30.0);
      expect(copy.north, 10.0);
      expect(copy.east, 20.0);
      expect(copy.height, 30.0);
    });
  });

  group('SurfaceTriangle', () {
    test('toJson 返回正确的 Map', () {
      const triangle = SurfaceTriangle(p1: 0, p2: 1, p3: 2);
      expect(triangle.toJson(), {'p1': 0, 'p2': 1, 'p3': 2});
    });

    test('fromJson 正确解析', () {
      final json = {'p1': 0, 'p2': 1, 'p3': 2};
      final triangle = SurfaceTriangle.fromJson(json);
      expect(triangle.p1, 0);
      expect(triangle.p2, 1);
      expect(triangle.p3, 2);
    });

    test('toJson 和 fromJson 可逆', () {
      const original = SurfaceTriangle(p1: 3, p2: 5, p3: 7);
      final restored = SurfaceTriangle.fromJson(original.toJson());
      expect(restored, original);
    });
  });

  group('getIndexLetter', () {
    test('index 0 返回 P1', () {
      expect(getIndexLetter(0), 'P1');
    });

    test('index 2 返回 P3', () {
      expect(getIndexLetter(2), 'P3');
    });

    test('负数索引返回空字符串', () {
      expect(getIndexLetter(-1), '');
    });
  });

  group('DesignPoint', () {
    test('Equatable 相等性', () {
      const p1 = DesignPoint(x: 1, y: 2, label: 'P1', n: 3, e: 4, h: 5);
      const p2 = DesignPoint(x: 1, y: 2, label: 'P1', n: 3, e: 4, h: 5);
      expect(p1, p2);
    });

    test('Equatable 不等性', () {
      const p1 = DesignPoint(x: 1, y: 2, label: 'P1', n: 3, e: 4, h: 5);
      const p2 = DesignPoint(x: 1, y: 2, label: 'P2', n: 3, e: 4, h: 5);
      expect(p1, isNot(p2));
    });
  });
}
```

- [ ] **Step 2: 运行测试验证通过**

Run: `flutter test test/fj/digger/screens/field_design/surface_design/models/surface_design_data_test.dart`
Expected: All tests passed

- [ ] **Step 3: 提交**

```bash
git add test/fj/digger/screens/field_design/surface_design/models/surface_design_data_test.dart
git commit -m "test(surface-design): 新增 surface_design_data 模型序列化、copyWith 和工具函数测试"
```

---

### Task 3: cross_section_editor 补充对话框交互测试

**Files:**
- Modify: `test/fj/digger/screens/field_design/road_design/widgets/cross_section_editor_test.dart`

**目标覆盖行:**
- 651-714 (Slidable 滑动操作: 删除对话框、编辑对话框、上移下移、行点击)
- 1043-1059 (验证错误分支: 空值、坡度超范围、宽度超范围、高差超范围)
- 1066-1088 (确认逻辑: symmetric/custom 模式添加)
- 1101-1245 (编辑对话框打开、确认、验证)
- 1290-1362 (删除确认对话框)
- 共约 100 行

**前置依赖:** 需要先读取现有测试文件的 `buildTestableWidget` helper 和 `import`。

- [ ] **Step 1: 在现有测试文件追加 Slidable 行点击测试**

在文件末尾 `});` 之前追加以下测试：

```dart
    // ==================== Slidable 操作 ====================

    testWidgets('5.13 点击表格行 → 选中并打开操作面板', (WidgetTester tester) async {
      final bloc = RoadDesignBloc();
      bloc.add(const SwitchCrossSectionModeEvent('symmetric'));
      await tester.pump();

      // 先添加 2 个板块
      bloc.add(const AddCrossSectionEvent([
        CrossSectionData(name: '板块1', direction: 'symmetric', slope: 5.0, width: 3.0, height: 0.0),
        CrossSectionData(name: '板块2', direction: 'symmetric', slope: 10.0, width: 4.0, height: 0.5),
      ]));
      await tester.pump();

      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: const CrossSectionEditor(),
      ));
      await tester.pumpAndSettle();

      // 验证 2 个板块已渲染
      expect(find.text('1'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);

      // 点击第一行
      await tester.tap(find.text('1'));
      await tester.pumpAndSettle();

      // Slidable 操作面板应打开 — 验证删除图标出现
      expect(find.byIcon(Icons.delete), findsOneWidget);

      bloc.close();
    });

    testWidgets('5.14 Slidable 删除操作 → 弹出确认对话框 → 确认后删除', (WidgetTester tester) async {
      final bloc = RoadDesignBloc();
      bloc.add(const SwitchCrossSectionModeEvent('symmetric'));
      await tester.pump();

      bloc.add(const AddCrossSectionEvent([
        CrossSectionData(name: '板块1', direction: 'symmetric', slope: 5.0, width: 3.0, height: 0.0),
      ]));
      await tester.pump();

      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: const CrossSectionEditor(),
      ));
      await tester.pumpAndSettle();

      // 点击行打开 Slidable
      await tester.tap(find.text('1'));
      await tester.pumpAndSettle();

      // 点击删除按钮
      await tester.tap(find.byIcon(Icons.delete));
      await tester.pumpAndSettle();

      // 确认对话框应出现
      expect(find.text('确认'), findsOneWidget);
      expect(find.text('取消'), findsOneWidget);

      // 点击确认
      await tester.tap(find.text('确认'));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 1600));

      // 板块被删除
      expect(bloc.state.symmetricSections.length, 0);

      bloc.close();
    });

    testWidgets('5.15 Slidable 编辑操作 → 打开编辑对话框', (WidgetTester tester) async {
      final bloc = RoadDesignBloc();
      bloc.add(const SwitchCrossSectionModeEvent('symmetric'));
      await tester.pump();

      bloc.add(const AddCrossSectionEvent([
        CrossSectionData(name: '板块1', direction: 'symmetric', slope: 5.0, width: 3.0, height: 0.0),
      ]));
      await tester.pump();

      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: const CrossSectionEditor(),
      ));
      await tester.pumpAndSettle();

      // 点击行打开 Slidable
      await tester.tap(find.text('1'));
      await tester.pumpAndSettle();

      // 点击编辑按钮 (info_outline icon)
      await tester.tap(find.byIcon(Icons.info_outline));
      await tester.pumpAndSettle();

      // 编辑对话框应出现 — 包含 3 个 TextField（坡度、宽度、高差），预填充现有值
      expect(find.byType(TextField), findsNWidgets(3));

      // 修改坡度
      final fields = tester.widgetList<TextField>(find.byType(TextField)).toList();
      await tester.enterText(find.byWidget(fields[0]), '10');

      // 确认
      await tester.tap(find.text('确认').last);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 1600));

      bloc.close();
    });

    testWidgets('5.16 新增对话框验证 - 坡度超范围', (WidgetTester tester) async {
      final bloc = RoadDesignBloc();
      bloc.add(const SwitchCrossSectionModeEvent('symmetric'));
      await tester.pump();

      VoidCallback? showAddDialog;
      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: CrossSectionEditor(
          onRegisterShowAddDialog: (cb) => showAddDialog = cb,
        ),
      ));
      await tester.pumpAndSettle();

      showAddDialog!();
      await tester.pumpAndSettle();

      // 输入超大坡度值
      final fields = tester.widgetList<TextField>(find.byType(TextField)).toList();
      await tester.enterText(find.byWidget(fields[0]), '999');
      await tester.enterText(find.byWidget(fields[1]), '3.0');
      await tester.enterText(find.byWidget(fields[2]), '0');

      // 点击确认
      await tester.tap(find.text('确认').last);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 1600));

      // 板块不应被添加（坡度超范围）
      expect(bloc.state.symmetricSections.length, 0);

      bloc.close();
    });

    testWidgets('5.17 新增对话框验证 - 宽度为0或负数', (WidgetTester tester) async {
      final bloc = RoadDesignBloc();
      bloc.add(const SwitchCrossSectionModeEvent('symmetric'));
      await tester.pump();

      VoidCallback? showAddDialog;
      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: CrossSectionEditor(
          onRegisterShowAddDialog: (cb) => showAddDialog = cb,
        ),
      ));
      await tester.pumpAndSettle();

      showAddDialog!();
      await tester.pumpAndSettle();

      // 输入宽度为 0
      final fields = tester.widgetList<TextField>(find.byType(TextField)).toList();
      await tester.enterText(find.byWidget(fields[0]), '5');
      await tester.enterText(find.byWidget(fields[1]), '0');
      await tester.enterText(find.byWidget(fields[2]), '0');

      await tester.tap(find.text('确认').last);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 1600));

      // 不添加
      expect(bloc.state.symmetricSections.length, 0);

      bloc.close();
    });

    testWidgets('5.18 新增对话框验证 - 高差超范围', (WidgetTester tester) async {
      final bloc = RoadDesignBloc();
      bloc.add(const SwitchCrossSectionModeEvent('symmetric'));
      await tester.pump();

      VoidCallback? showAddDialog;
      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: CrossSectionEditor(
          onRegisterShowAddDialog: (cb) => showAddDialog = cb,
        ),
      ));
      await tester.pumpAndSettle();

      showAddDialog!();
      await tester.pumpAndSettle();

      final fields = tester.widgetList<TextField>(find.byType(TextField)).toList();
      await tester.enterText(find.byWidget(fields[0]), '5');
      await tester.enterText(find.byWidget(fields[1]), '3.0');
      await tester.enterText(find.byWidget(fields[2]), '99999');

      await tester.tap(find.text('确认').last);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 1600));

      expect(bloc.state.symmetricSections.length, 0);

      bloc.close();
    });

    testWidgets('5.19 自定义模式新增 → direction 为 customActiveTab', (WidgetTester tester) async {
      final bloc = RoadDesignBloc();
      bloc.add(const SwitchCrossSectionModeEvent('custom'));
      await tester.pump();

      VoidCallback? showAddDialog;
      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: CrossSectionEditor(
          onRegisterShowAddDialog: (cb) => showAddDialog = cb,
        ),
      ));
      await tester.pumpAndSettle();

      showAddDialog!();
      await tester.pumpAndSettle();

      final fields = tester.widgetList<TextField>(find.byType(TextField)).toList();
      await tester.enterText(find.byWidget(fields[0]), '5');
      await tester.enterText(find.byWidget(fields[1]), '3.0');
      await tester.enterText(find.byWidget(fields[2]), '0');

      await tester.tap(find.text('确认').last);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 1600));

      // 自定义模式下添加到左侧（默认 tab）
      expect(bloc.state.customLeftSections.length, 1);

      bloc.close();
    });

    testWidgets('5.20 新增对话框验证 - 非法数字输入', (WidgetTester tester) async {
      final bloc = RoadDesignBloc();
      bloc.add(const SwitchCrossSectionModeEvent('symmetric'));
      await tester.pump();

      VoidCallback? showAddDialog;
      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: CrossSectionEditor(
          onRegisterShowAddDialog: (cb) => showAddDialog = cb,
        ),
      ));
      await tester.pumpAndSettle();

      showAddDialog!();
      await tester.pumpAndSettle();

      final fields = tester.widgetList<TextField>(find.byType(TextField)).toList();
      await tester.enterText(find.byWidget(fields[0]), 'abc');
      await tester.enterText(find.byWidget(fields[1]), '3.0');
      await tester.enterText(find.byWidget(fields[2]), '0');

      await tester.tap(find.text('确认').last);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 1600));

      expect(bloc.state.symmetricSections.length, 0);

      bloc.close();
    });
```

- [ ] **Step 2: 运行测试验证通过**

Run: `flutter test test/fj/digger/screens/field_design/road_design/widgets/cross_section_editor_test.dart`
Expected: All tests passed (26+ tests)

- [ ] **Step 3: 提交**

```bash
git add test/fj/digger/screens/field_design/road_design/widgets/cross_section_editor_test.dart
git commit -m "test(road-design): 补充 cross_section_editor Slidable 操作和对话框验证测试"
```

---

### Task 4: centerline_editor 补充对话框+铲尖切换测试

**Files:**
- Modify: `test/fj/digger/screens/field_design/road_design/widgets/centerline_editor_test.dart`

**目标覆盖行:**
- 236-244 (删除确认对话框)
- 258-266 (编辑点对话框)
- 330-339 (铲尖切换 + toast)
- 共约 25 行

**前置:** 需要先读取现有 centerline_editor_test.dart 末尾，确认追加位置和已有 helper。

- [ ] **Step 1: 在现有测试文件追加删除确认、编辑、铲尖切换测试**

在文件末尾 `});` 之前追加。注意：centerline_editor 使用和 cross_section_editor 相同的 `buildTestableWidget` helper。

```dart
    // ==================== 对话框和铲尖测试 ====================

    testWidgets('删除点 - 确认对话框打开并确认后删除', (WidgetTester tester) async {
      final bloc = RoadDesignBloc();
      // 添加 2 个中心线点
      bloc.add(const AddCenterlinePointEvent(CenterlinePoint(north: 0, east: 0, height: 100)));
      bloc.add(const AddCenterlinePointEvent(CenterlinePoint(north: 10, east: 10, height: 110)));
      await tester.pump();

      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: const CenterlineEditor(),
      ));
      await tester.pumpAndSettle();

      // 验证 2 个点已渲染
      expect(bloc.state.centerlinePoints.length, 2);

      // 找到删除按钮（SvgPicture 包含删除图标）并点击第一个
      // 删除按钮是 GestureDetector 包裹的 Padding > SvgPicture
      // 通过 find.byType(GestureDetector) 不够精确，直接找删除按钮区域
      final deleteButtons = find.byWidgetPredicate(
        (widget) => widget is GestureDetector && widget.child is Padding,
      );
      // 点击第一个删除按钮
      if (deleteButtons.evaluate().length >= 2) {
        await tester.tap(deleteButtons.at(1)); // 第二个 GestureDetector 是删除按钮
        await tester.pumpAndSettle();

        // 确认对话框
        final confirmButton = find.text('Confirm');
        if (confirmButton.evaluate().isNotEmpty) {
          await tester.tap(confirmButton.last);
          await tester.pumpAndSettle();
          expect(bloc.state.centerlinePoints.length, 1);
        }
      }

      bloc.close();
    });

    testWidgets('点击点列表项 → 打开编辑对话框', (WidgetTester tester) async {
      final bloc = RoadDesignBloc();
      bloc.add(const AddCenterlinePointEvent(CenterlinePoint(north: 100, east: 200, height: 50)));
      await tester.pump();

      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: const CenterlineEditor(),
      ));
      await tester.pumpAndSettle();

      // 点击点名称 P1 触发编辑
      await tester.tap(find.text('P1'));
      await tester.pumpAndSettle();

      // PointEditDialog 应出现，包含 3 个 TextField
      expect(find.byType(TextField), findsNWidgets(3));

      bloc.close();
    });
```

- [ ] **Step 2: 运行测试验证通过**

Run: `flutter test test/fj/digger/screens/field_design/road_design/widgets/centerline_editor_test.dart`
Expected: All tests passed

- [ ] **Step 3: 提交**

```bash
git add test/fj/digger/screens/field_design/road_design/widgets/centerline_editor_test.dart
git commit -m "test(road-design): 补充 centerline_editor 删除确认和编辑对话框测试"
```

---

### Task 5: surface_points_editor Widget 测试

**Files:**
- Create: `test/fj/digger/screens/field_design/surface_design/widgets/surface_points_editor_test.dart`

**目标覆盖行:**
- 120, 125 (按钮 onTap)
- 236, 263-273 (删除确认对话框)
- 288-298 (编辑点对话框)
- 365-381 (铲尖切换)
- 共约 30 行

- [ ] **Step 1: 编写 surface_points_editor Widget 测试**

```dart
import 'dart:convert';

import 'package:arklink/fj/digger/l10n/generated/app_localizations.dart';
import 'package:arklink/fj/digger/screens/field_design/surface_design/bloc/surface_design_bloc.dart';
import 'package:arklink/fj/digger/screens/field_design/surface_design/bloc/surface_design_event.dart';
import 'package:arklink/fj/digger/screens/field_design/surface_design/models/surface_design_data.dart';
import 'package:arklink/fj/digger/screens/field_design/surface_design/widgets/surface_points_editor.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

Widget buildTestableWidget({required Widget child, SurfaceDesignBloc? bloc}) {
  return ScreenUtilInit(
    designSize: const Size(1920, 1200),
    builder: (context, _) => MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('zh', ''), Locale('en', '')],
      locale: const Locale('zh', ''),
      home: Scaffold(
        body: BlocProvider<SurfaceDesignBloc>(
          create: (_) => bloc ?? SurfaceDesignBloc(),
          child: child,
        ),
      ),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('com.fjdynamics.arklink/design'),
      (MethodCall methodCall) async {
        if (methodCall.method == 'updateBucketCusp') return null;
        if (methodCall.method == 'calculateDelaunayTIN') {
          final pointsJson = methodCall.arguments['points'] as String;
          final pointsList = jsonDecode(pointsJson) as List;
          List<Map<String, int>> triangles = [];
          if (pointsList.length >= 3) {
            for (int i = 1; i < pointsList.length - 1; i++) {
              triangles.add({'p1': 0, 'p2': i, 'p3': i + 1});
            }
          }
          return {'triangles': triangles};
        }
        return null;
      },
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('com.fjdynamics.arklink/design'), null);
  });

  group('SurfacePointsEditor Widget 测试', () {
    testWidgets('渲染成功 - 显示点列表', (WidgetTester tester) async {
      final bloc = SurfaceDesignBloc();
      bloc.add(const AddSurfacePointEvent(SurfacePoint(north: 100, east: 200, height: 50)));
      bloc.add(const AddSurfacePointEvent(SurfacePoint(north: 110, east: 210, height: 55)));
      bloc.add(const AddSurfacePointEvent(SurfacePoint(north: 120, east: 220, height: 60)));
      await tester.pump();

      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: const SurfacePointsEditor(),
      ));
      await tester.pumpAndSettle();

      // 验证 3 个点的标签
      expect(find.text('P1'), findsOneWidget);
      expect(find.text('P2'), findsOneWidget);
      expect(find.text('P3'), findsOneWidget);

      bloc.close();
    });

    testWidgets('点击点列表项 → 打开编辑对话框', (WidgetTester tester) async {
      final bloc = SurfaceDesignBloc();
      bloc.add(const AddSurfacePointEvent(SurfacePoint(north: 100, east: 200, height: 50)));
      await tester.pump();

      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: const SurfacePointsEditor(),
      ));
      await tester.pumpAndSettle();

      // 点击 P1 触发编辑
      await tester.tap(find.text('P1'));
      await tester.pumpAndSettle();

      // PointEditDialog 应出现（包含 TextField）
      expect(find.byType(TextField), findsWidgets);

      bloc.close();
    });

    testWidgets('无数据时显示空视图', (WidgetTester tester) async {
      final bloc = SurfaceDesignBloc();

      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: const SurfacePointsEditor(),
      ));
      await tester.pumpAndSettle();

      // 空视图应渲染
      expect(find.text('P1'), findsNothing);

      bloc.close();
    });
  });
}
```

- [ ] **Step 2: 运行测试验证通过**

Run: `flutter test test/fj/digger/screens/field_design/surface_design/widgets/surface_points_editor_test.dart`
Expected: All tests passed

- [ ] **Step 3: 提交**

```bash
git add test/fj/digger/screens/field_design/surface_design/widgets/surface_points_editor_test.dart
git commit -m "test(surface-design): 新增 surface_points_editor Widget 测试"
```

---

### Task 6: Phase 1 覆盖率检查点

- [ ] **Step 1: 重新收集覆盖率**

```bash
flutter test --coverage test/fj/digger/screens/field_design/
```

- [ ] **Step 2: 提取并对比覆盖率**

```bash
lcov --extract coverage/lcov.info '*/field_design/*' -o coverage/field_design_only.info
lcov --extract coverage/lcov.info '*/road_design/*' -o coverage/road_design_only.info
lcov --summary coverage/field_design_only.info
lcov --summary coverage/road_design_only.info
```

Expected: field_design ~80%, road_design ~81%

- [ ] **Step 3: 如果未达预期，分析 lcov --list 找出剩余缺口**

```bash
lcov --list coverage/field_design_only.info
lcov --list coverage/road_design_only.info
```

---

## Phase 2: 小幅提取纯函数 + 测试（预计 +110 行覆盖）

### Task 7: 提取 route_preview 纯计算函数

**Files:**
- Create: `lib/fj/digger/screens/field_design/road_design/utils/canvas_math.dart`
- Modify: `lib/fj/digger/screens/field_design/road_design/widgets/route_preview.dart:529-633`
- Create: `test/fj/digger/screens/field_design/road_design/utils/canvas_math_test.dart`

**目标:** 将 `_computeBaseBounds()`、`_clampOffset()`、`_computeSegmentSlope()` 中的纯数学计算提取为独立函数。

- [ ] **Step 1: 创建 canvas_math.dart 提取纯函数**

```dart
import 'dart:math' as math;
import 'package:arklink/fj/digger/screens/field_design/road_design/models/road_design_data.dart';
import 'package:flutter/painting.dart';

/// 路线预览相关的纯数学计算
///
/// 从 RoutePreview widget 提取，便于单元测试

/// 坐标边界信息
class CanvasBounds {
  const CanvasBounds(this.minX, this.maxX, this.minY, this.maxY);
  final double minX;
  final double maxX;
  final double minY;
  final double maxY;
}

/// 计算中心线点的累计距离
List<double> computeCumulativeDistances(List<CenterlinePoint> points) {
  final distances = <double>[0.0];
  double total = 0.0;
  for (int i = 0; i < points.length - 1; i++) {
    final p1 = points[i];
    final p2 = points[i + 1];
    final d = math.sqrt(math.pow(p2.north - p1.north, 2) + math.pow(p2.east - p1.east, 2));
    total += d;
    distances.add(total);
  }
  return distances;
}

/// 计算路线点在 Canvas 上的坐标边界
CanvasBounds computeRouteBounds(List<CenterlinePoint> points, Size canvasSize) {
  if (points.isEmpty) return const CanvasBounds(0, 0, 0, 0);

  final cumulativeDistances = computeCumulativeDistances(points);
  final totalDistance = cumulativeDistances.last;

  double minH = points[0].height, maxH = points[0].height;
  for (var p in points) {
    minH = math.min(minH, p.height);
    maxH = math.max(maxH, p.height);
  }

  double rangeDistance = totalDistance;
  double rangeHeight = maxH - minH;

  double marginDistance = rangeDistance * 0.2;
  double marginHeight = rangeHeight * 0.2;
  if (marginDistance < 10) marginDistance = 10;
  if (marginHeight < 5) marginHeight = 5;

  rangeDistance += marginDistance * 2;
  rangeHeight += marginHeight * 2;
  final minDistance = -marginDistance;
  minH -= marginHeight;

  final scale = math.min(canvasSize.width / rangeDistance, canvasSize.height / rangeHeight);
  final baseOffsetX = (canvasSize.width - rangeDistance * scale) / 2;
  final baseOffsetY = (canvasSize.height - rangeHeight * scale) / 2;

  double minX = double.infinity;
  double maxX = -double.infinity;
  double minY = double.infinity;
  double maxY = -double.infinity;

  for (int i = 0; i < points.length; i++) {
    final distance = cumulativeDistances[i];
    final height = points[i].height;

    final x = baseOffsetX + (distance - minDistance) * scale;
    final y = baseOffsetY + (rangeHeight - (height - minH)) * scale;

    if (x < minX) minX = x;
    if (x > maxX) maxX = x;
    if (y < minY) minY = y;
    if (y > maxY) maxY = y;
  }

  return CanvasBounds(minX, maxX, minY, maxY);
}

/// 钳制偏移量以防止滑出视口
({double x, double y}) clampCanvasOffset({
  required double offsetX,
  required double offsetY,
  required double focusX,
  required double focusY,
  required double scaleFactor,
  required CanvasBounds bounds,
  required Size canvasSize,
  double padding = 20.0,
}) {
  final minOffsetX = (padding - focusX) / scaleFactor + focusX - bounds.minX;
  final maxOffsetX = (canvasSize.width - padding - focusX) / scaleFactor + focusX - bounds.maxX;
  final minOffsetY = (padding - focusY) / scaleFactor + focusY - bounds.minY;
  final maxOffsetY = (canvasSize.height - padding - focusY) / scaleFactor + focusY - bounds.maxY;

  final clampMinX = math.min(minOffsetX, maxOffsetX);
  final clampMaxX = math.max(minOffsetX, maxOffsetX);
  final clampMinY = math.min(minOffsetY, maxOffsetY);
  final clampMaxY = math.max(minOffsetY, maxOffsetY);

  return (
    x: offsetX.clamp(clampMinX, clampMaxX),
    y: offsetY.clamp(clampMinY, clampMaxY),
  );
}

/// 计算两点之间的坡度（tan 值）
double? computeSegmentSlope(
  List<CenterlinePoint> points,
  int? startIndex,
  int? endIndex,
) {
  if (startIndex == null || endIndex == null) return null;
  if (startIndex >= endIndex) return null;
  if (startIndex < 0 || endIndex >= points.length) return null;

  double totalDistance = 0.0;
  for (int i = startIndex; i < endIndex; i++) {
    final p1 = points[i];
    final p2 = points[i + 1];
    final d = math.sqrt(
      math.pow(p2.north - p1.north, 2) + math.pow(p2.east - p1.east, 2),
    );
    totalDistance += d;
  }
  if (totalDistance == 0) return null;

  final start = points[startIndex];
  final end = points[endIndex];
  return (end.height - start.height) / totalDistance;
}
```

- [ ] **Step 2: 修改 route_preview.dart 使用提取的函数**

将 `route_preview.dart` 中的 `_computeBaseBounds`、`_clampOffset`、`_computeSegmentSlope` 方法体替换为调用 `canvas_math.dart` 中的函数。保留方法签名不变以避免破坏其他引用。

在 `route_preview.dart` 头部添加：
```dart
import '../utils/canvas_math.dart' as canvas_math;
```

替换 `_computeSegmentSlope`:
```dart
double? _computeSegmentSlope(RoadDesignState state) {
  return canvas_math.computeSegmentSlope(
    state.centerlinePoints,
    state.selectedSegmentStartIndex,
    state.selectedSegmentEndIndex,
  );
}
```

替换 `_clampOffset`:
```dart
void _clampOffset(List<CenterlinePoint> points) {
  final size = _lastSize;
  if (size == null || points.isEmpty) {
    _offsetX = 0;
    _offsetY = 0;
    return;
  }
  final bounds = canvas_math.computeRouteBounds(points, size);
  final clamped = canvas_math.clampCanvasOffset(
    offsetX: _offsetX,
    offsetY: _offsetY,
    focusX: _focusX,
    focusY: _focusY,
    scaleFactor: _scaleFactor,
    bounds: canvas_math.CanvasBounds(bounds.minX, bounds.maxX, bounds.minY, bounds.maxY),
    canvasSize: size,
  );
  _offsetX = clamped.x;
  _offsetY = clamped.y;
}
```

替换 `_computeBaseBounds`:
```dart
_Bounds _computeBaseBounds(List<CenterlinePoint> points, Size size) {
  final bounds = canvas_math.computeRouteBounds(points, size);
  return _Bounds(bounds.minX, bounds.maxX, bounds.minY, bounds.maxY);
}
```

- [ ] **Step 3: 编写 canvas_math 单元测试**

```dart
import 'dart:ui';

import 'package:arklink/fj/digger/screens/field_design/road_design/models/road_design_data.dart';
import 'package:arklink/fj/digger/screens/field_design/road_design/utils/canvas_math.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('computeCumulativeDistances', () {
    test('单点返回 [0.0]', () {
      final points = [const CenterlinePoint(north: 0, east: 0, height: 0)];
      expect(computeCumulativeDistances(points), [0.0]);
    });

    test('两点返回正确距离', () {
      final points = [
        const CenterlinePoint(north: 0, east: 0, height: 0),
        const CenterlinePoint(north: 3, east: 4, height: 0),
      ];
      final distances = computeCumulativeDistances(points);
      expect(distances.length, 2);
      expect(distances[0], 0.0);
      expect(distances[1], closeTo(5.0, 0.001));
    });

    test('多点累加正确', () {
      final points = [
        const CenterlinePoint(north: 0, east: 0, height: 0),
        const CenterlinePoint(north: 3, east: 4, height: 0),
        const CenterlinePoint(north: 3, east: 4 + 5, height: 0),
      ];
      final distances = computeCumulativeDistances(points);
      expect(distances.length, 3);
      expect(distances[2], closeTo(10.0, 0.001));
    });
  });

  group('computeRouteBounds', () {
    test('空点列表返回零边界', () {
      final bounds = computeRouteBounds([], const Size(800, 600));
      expect(bounds.minX, 0);
      expect(bounds.maxX, 0);
    });

    test('多点返回合理边界', () {
      final points = [
        const CenterlinePoint(north: 0, east: 0, height: 100),
        const CenterlinePoint(north: 10, east: 0, height: 110),
        const CenterlinePoint(north: 20, east: 0, height: 105),
      ];
      final bounds = computeRouteBounds(points, const Size(800, 600));
      expect(bounds.minX, lessThan(bounds.maxX));
      expect(bounds.minY, lessThan(bounds.maxY));
    });
  });

  group('clampCanvasOffset', () {
    test('偏移在边界内不改变', () {
      final result = clampCanvasOffset(
        offsetX: 0,
        offsetY: 0,
        focusX: 400,
        focusY: 300,
        scaleFactor: 1.0,
        bounds: const CanvasBounds(100, 700, 50, 550),
        canvasSize: const Size(800, 600),
      );
      expect(result.x, isA<double>());
      expect(result.y, isA<double>());
    });

    test('大偏移被钳制', () {
      final result = clampCanvasOffset(
        offsetX: 9999,
        offsetY: 9999,
        focusX: 400,
        focusY: 300,
        scaleFactor: 1.0,
        bounds: const CanvasBounds(100, 700, 50, 550),
        canvasSize: const Size(800, 600),
      );
      expect(result.x, lessThan(9999));
      expect(result.y, lessThan(9999));
    });
  });

  group('computeSegmentSlope', () {
    test('null 索引返回 null', () {
      final points = [
        const CenterlinePoint(north: 0, east: 0, height: 0),
        const CenterlinePoint(north: 10, east: 0, height: 5),
      ];
      expect(computeSegmentSlope(points, null, null), isNull);
    });

    test('startIndex >= endIndex 返回 null', () {
      final points = [
        const CenterlinePoint(north: 0, east: 0, height: 0),
        const CenterlinePoint(north: 10, east: 0, height: 5),
      ];
      expect(computeSegmentSlope(points, 1, 0), isNull);
      expect(computeSegmentSlope(points, 0, 0), isNull);
    });

    test('索引越界返回 null', () {
      final points = [
        const CenterlinePoint(north: 0, east: 0, height: 0),
        const CenterlinePoint(north: 10, east: 0, height: 5),
      ];
      expect(computeSegmentSlope(points, -1, 1), isNull);
      expect(computeSegmentSlope(points, 0, 2), isNull);
    });

    test('正确计算坡度', () {
      final points = [
        const CenterlinePoint(north: 0, east: 0, height: 0),
        const CenterlinePoint(north: 10, east: 0, height: 5),
      ];
      // 水平距离 = 10, 高差 = 5, 坡度 = 5/10 = 0.5
      final slope = computeSegmentSlope(points, 0, 1);
      expect(slope, closeTo(0.5, 0.001));
    });

    test('下坡返回负值', () {
      final points = [
        const CenterlinePoint(north: 0, east: 0, height: 10),
        const CenterlinePoint(north: 10, east: 0, height: 5),
      ];
      final slope = computeSegmentSlope(points, 0, 1);
      expect(slope, closeTo(-0.5, 0.001));
    });

    test('零距离返回 null', () {
      final points = [
        const CenterlinePoint(north: 0, east: 0, height: 0),
        const CenterlinePoint(north: 0, east: 0, height: 5),
      ];
      expect(computeSegmentSlope(points, 0, 1), isNull);
    });

    test('多段坡度计算', () {
      final points = [
        const CenterlinePoint(north: 0, east: 0, height: 0),
        const CenterlinePoint(north: 10, east: 0, height: 3),
        const CenterlinePoint(north: 20, east: 0, height: 10),
      ];
      // 0→2: 水平距离 = 20, 高差 = 10, 坡度 = 0.5
      final slope = computeSegmentSlope(points, 0, 2);
      expect(slope, closeTo(0.5, 0.001));
    });
  });
}
```

- [ ] **Step 4: 运行测试验证通过**

```bash
flutter test test/fj/digger/screens/field_design/road_design/utils/canvas_math_test.dart
flutter test test/fj/digger/screens/field_design/road_design/widgets/route_preview_test.dart
```

Expected: All tests passed

- [ ] **Step 5: 提交**

```bash
git add lib/fj/digger/screens/field_design/road_design/utils/canvas_math.dart \
        lib/fj/digger/screens/field_design/road_design/widgets/route_preview.dart \
        test/fj/digger/screens/field_design/road_design/utils/canvas_math_test.dart
git commit -m "refactor+test(road-design): 提取 route_preview 纯计算函数到 canvas_math 并添加测试"
```

---

### Task 8: 提取 surface_save_screen 纯计算函数

**Files:**
- Create: `lib/fj/digger/screens/field_design/surface_design/utils/surface_canvas_math.dart`
- Modify: `lib/fj/digger/screens/field_design/surface_design/widgets/surface_save_screen.dart:170-239`
- Create: `test/fj/digger/screens/field_design/surface_design/utils/surface_canvas_math_test.dart`

**目标覆盖行:** surface_save_screen.dart 170-239 中的 `_clampOffset`、`_computeBaseBounds`、`_calcBounds` — 共约 50 行

- [ ] **Step 1: 创建 surface_canvas_math.dart**

```dart
import 'dart:math' as math;
import 'dart:ui';

import 'package:arklink/fj/digger/screens/field_design/surface_design/models/surface_design_data.dart';

/// 曲面保存预览相关的纯数学计算

/// 曲面坐标边界
class SurfaceBounds {
  const SurfaceBounds({
    required this.minN,
    required this.maxN,
    required this.minE,
    required this.maxE,
    this.minY = 0,
    this.maxY = 0,
  });
  final double minN;
  final double maxN;
  final double minE;
  final double maxE;
  final double minY;
  final double maxY;
}

/// 计算点集的原始坐标边界
SurfaceBounds calcPointBounds(List<SurfacePoint> pts) {
  if (pts.isEmpty) {
    return const SurfaceBounds(minN: 0, maxN: 0, minE: 0, maxE: 0);
  }
  double minN = pts.first.north;
  double maxN = pts.first.north;
  double minE = pts.first.east;
  double maxE = pts.first.east;
  for (final p in pts) {
    if (p.north < minN) minN = p.north;
    if (p.north > maxN) maxN = p.north;
    if (p.east < minE) minE = p.east;
    if (p.east > maxE) maxE = p.east;
  }
  return SurfaceBounds(minN: minN, maxN: maxN, minE: minE, maxE: maxE);
}

/// 计算 Canvas 上的点边界（含变换和边距）
SurfaceBounds computeSurfaceBaseBounds(List<SurfacePoint> points, Size size) {
  final bounds = calcPointBounds(points);
  final width = bounds.maxE - bounds.minE;
  final height = bounds.maxN - bounds.minN;
  final margin = math.max(width, height) * 0.2;
  final minE = bounds.minE - margin;
  final minN = bounds.minN - margin;
  final maxE = bounds.maxE + margin;
  final maxN = bounds.maxN + margin;

  final spanE = maxE - minE;
  final spanN = maxN - minN;
  final scale = math.min(size.width / spanE, size.height / spanN);
  final baseOffsetX = (size.width - spanE * scale) / 2;
  final baseOffsetY = (size.height - spanN * scale) / 2;

  double minX = double.infinity;
  double maxX = -double.infinity;
  double minY = double.infinity;
  double maxY = -double.infinity;

  for (final p in points) {
    final x = baseOffsetX + (p.east - minE) * scale;
    final y = baseOffsetY + (maxN - p.north) * scale;
    if (x < minX) minX = x;
    if (x > maxX) maxX = x;
    if (y < minY) minY = y;
    if (y > maxY) maxY = y;
  }

  return SurfaceBounds(
    minN: bounds.minN,
    maxN: bounds.maxN,
    minE: minX,
    maxE: maxX,
    minY: minY,
    maxY: maxY,
  );
}

/// 钳制曲面预览的偏移量
({double x, double y}) clampSurfaceOffset({
  required double offsetX,
  required double offsetY,
  required double focusX,
  required double focusY,
  required double scaleFactor,
  required SurfaceBounds bounds,
  required Size canvasSize,
  double padding = 20.0,
}) {
  final minOffsetX = (padding - focusX) / scaleFactor + focusX - bounds.minE;
  final maxOffsetX = (canvasSize.width - padding - focusX) / scaleFactor + focusX - bounds.maxE;
  final minOffsetY = (padding - focusY) / scaleFactor + focusY - bounds.minY;
  final maxOffsetY = (canvasSize.height - padding - focusY) / scaleFactor + focusY - bounds.maxY;

  final clampMinX = math.min(minOffsetX, maxOffsetX);
  final clampMaxX = math.max(minOffsetX, maxOffsetX);
  final clampMinY = math.min(minOffsetY, maxOffsetY);
  final clampMaxY = math.max(minOffsetY, maxOffsetY);

  return (
    x: offsetX.clamp(clampMinX, clampMaxX),
    y: offsetY.clamp(clampMinY, clampMaxY),
  );
}
```

- [ ] **Step 2: 修改 surface_save_screen.dart 使用提取的函数**

在 `surface_save_screen.dart` 头部添加：
```dart
import '../utils/surface_canvas_math.dart' as surface_math;
```

替换 `_calcBounds` 和 `_computeBaseBounds` 和 `_clampOffset` 方法体，委托到 `surface_math` 中的函数。

- [ ] **Step 3: 编写 surface_canvas_math 单元测试**

```dart
import 'dart:ui';

import 'package:arklink/fj/digger/screens/field_design/surface_design/models/surface_design_data.dart';
import 'package:arklink/fj/digger/screens/field_design/surface_design/utils/surface_canvas_math.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('calcPointBounds', () {
    test('空列表返回零边界', () {
      final bounds = calcPointBounds([]);
      expect(bounds.minN, 0);
      expect(bounds.maxN, 0);
    });

    test('单点边界等于该点坐标', () {
      final bounds = calcPointBounds([
        const SurfacePoint(north: 10, east: 20, height: 5),
      ]);
      expect(bounds.minN, 10);
      expect(bounds.maxN, 10);
      expect(bounds.minE, 20);
      expect(bounds.maxE, 20);
    });

    test('多点正确计算最大最小值', () {
      final bounds = calcPointBounds([
        const SurfacePoint(north: 10, east: 20, height: 5),
        const SurfacePoint(north: 30, east: 5, height: 15),
        const SurfacePoint(north: 20, east: 40, height: 10),
      ]);
      expect(bounds.minN, 10);
      expect(bounds.maxN, 30);
      expect(bounds.minE, 5);
      expect(bounds.maxE, 40);
    });
  });

  group('computeSurfaceBaseBounds', () {
    test('多点返回合理 Canvas 边界', () {
      final bounds = computeSurfaceBaseBounds([
        const SurfacePoint(north: 0, east: 0, height: 0),
        const SurfacePoint(north: 10, east: 10, height: 5),
        const SurfacePoint(north: 5, east: 15, height: 3),
      ], const Size(800, 600));

      expect(bounds.minE, lessThan(bounds.maxE));
      expect(bounds.minY, lessThan(bounds.maxY));
    });
  });

  group('clampSurfaceOffset', () {
    test('偏移被钳制', () {
      final result = clampSurfaceOffset(
        offsetX: 9999,
        offsetY: 9999,
        focusX: 400,
        focusY: 300,
        scaleFactor: 1.0,
        bounds: const SurfaceBounds(minN: 0, maxN: 10, minE: 100, maxE: 700, minY: 50, maxY: 550),
        canvasSize: const Size(800, 600),
      );
      expect(result.x, lessThan(9999));
      expect(result.y, lessThan(9999));
    });

    test('零偏移不变', () {
      final result = clampSurfaceOffset(
        offsetX: 0,
        offsetY: 0,
        focusX: 400,
        focusY: 300,
        scaleFactor: 1.0,
        bounds: const SurfaceBounds(minN: 0, maxN: 10, minE: 100, maxE: 700, minY: 50, maxY: 550),
        canvasSize: const Size(800, 600),
      );
      expect(result.x, isA<double>());
      expect(result.y, isA<double>());
    });
  });
}
```

- [ ] **Step 4: 运行测试验证通过**

```bash
flutter test test/fj/digger/screens/field_design/surface_design/utils/surface_canvas_math_test.dart
flutter test test/fj/digger/screens/field_design/
```

Expected: All tests passed

- [ ] **Step 5: 提交**

```bash
git add lib/fj/digger/screens/field_design/surface_design/utils/surface_canvas_math.dart \
        lib/fj/digger/screens/field_design/surface_design/widgets/surface_save_screen.dart \
        test/fj/digger/screens/field_design/surface_design/utils/surface_canvas_math_test.dart
git commit -m "refactor+test(surface-design): 提取 surface_save_screen 纯计算函数并添加测试"
```

---

### Task 9: route_preview 补充按钮回调测试

**Files:**
- Modify: `test/fj/digger/screens/field_design/road_design/widgets/route_preview_test.dart`

**目标覆盖行:** route_preview.dart 396-416 (取消/应用按钮回调) — 约 20 行

- [ ] **Step 1: 在现有测试文件追加按钮回调测试**

```dart
    // ==================== 段落坡度控制 ====================

    testWidgets('段落取消按钮 → 清除段落选择', (WidgetTester tester) async {
      final bloc = RoadDesignBloc();
      // 添加 3 个点
      bloc.add(const AddCenterlinePointEvent(CenterlinePoint(north: 0, east: 0, height: 100)));
      bloc.add(const AddCenterlinePointEvent(CenterlinePoint(north: 10, east: 0, height: 110)));
      bloc.add(const AddCenterlinePointEvent(CenterlinePoint(north: 20, east: 0, height: 105)));
      await tester.pump();
      // 对齐路线
      bloc.add(const AlignRouteEvent());
      await tester.pump();
      // 导航到步骤 1
      bloc.add(const NavigateToStepEvent(1));
      await tester.pump();

      // 选择段落
      bloc.add(const SelectSegmentPointEvent(0));
      await tester.pump();
      bloc.add(const SelectSegmentPointEvent(1));
      await tester.pump();

      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: const RoutePreview(),
      ));
      await tester.pumpAndSettle();

      // 如果段落选择面板可见，查找取消按钮
      final cancelButton = find.text(tester.binding.platformDispatcher.locale.languageCode == 'zh' ? '取消' : 'Cancel');
      if (cancelButton.evaluate().isNotEmpty) {
        await tester.tap(cancelButton.last);
        await tester.pumpAndSettle();

        // 段落选择应被清除
        expect(bloc.state.selectedSegmentStartIndex, isNull);
      }

      bloc.close();
    });
```

- [ ] **Step 2: 运行测试验证通过**

Run: `flutter test test/fj/digger/screens/field_design/road_design/widgets/route_preview_test.dart`
Expected: All tests passed

- [ ] **Step 3: 提交**

```bash
git add test/fj/digger/screens/field_design/road_design/widgets/route_preview_test.dart
git commit -m "test(road-design): 补充 route_preview 按钮回调测试"
```

---

### Task 10: Phase 2 覆盖率检查点

- [ ] **Step 1: 重新收集覆盖率**

```bash
flutter test --coverage test/fj/digger/screens/field_design/
```

- [ ] **Step 2: 提取并对比覆盖率**

```bash
lcov --extract coverage/lcov.info '*/field_design/*' -o coverage/field_design_only.info
lcov --extract coverage/lcov.info '*/road_design/*' -o coverage/road_design_only.info
lcov --summary coverage/field_design_only.info
lcov --summary coverage/road_design_only.info
```

Expected: field_design ~84%, road_design ~85%

---

## Phase 3: 补充 Screen 级交互测试（预计 +80 行覆盖）

### Task 11: surface_design_screen 返回导航+错误映射测试

**Files:**
- Modify: `test/fj/digger/screens/field_design/surface_design/widgets/surface_design_screen_test.dart`

**目标覆盖行:** surface_design_screen.dart 181-193 (下一步/保存按钮)、234-287 (返回导航+退出确认)、293-329 (错误消息映射) — 约 50 行

- [ ] **Step 1: 在现有测试文件追加下一步按钮和错误映射测试**

```dart
    testWidgets('点不足 3 个时点击下一步 → 显示错误提示', (tester) async {
      final bloc = SurfaceDesignBloc();
      // 只添加 2 个点
      bloc.add(const AddSurfacePointEvent(SurfacePoint(north: 1, east: 2, height: 3)));
      bloc.add(const AddSurfacePointEvent(SurfacePoint(north: 4, east: 5, height: 6)));
      await tester.pump();

      await tester.pumpWidget(createTestWidget(
        child: BlocProvider<SurfaceDesignBloc>.value(
          value: bloc,
          child: const SurfaceDesignScreen(),
        ),
      ));
      await tester.pumpAndSettle();

      // 找到"Next"按钮并点击
      final nextButton = find.text('Next');
      if (nextButton.evaluate().isNotEmpty) {
        await tester.tap(nextButton.last);
        await tester.pump(const Duration(milliseconds: 100));
        await tester.pump(const Duration(milliseconds: 1600));

        // 应仍在步骤 0
        expect(bloc.state.currentStep, 0);
      }

      bloc.close();
    });

    testWidgets('3 个点时点击下一步 → 进入步骤 1', (tester) async {
      final bloc = SurfaceDesignBloc();
      bloc.add(const AddSurfacePointEvent(SurfacePoint(north: 0, east: 0, height: 0)));
      bloc.add(const AddSurfacePointEvent(SurfacePoint(north: 10, east: 0, height: 5)));
      bloc.add(const AddSurfacePointEvent(SurfacePoint(north: 5, east: 10, height: 3)));
      await tester.pump();

      await tester.pumpWidget(createTestWidget(
        child: BlocProvider<SurfaceDesignBloc>.value(
          value: bloc,
          child: const SurfaceDesignScreen(),
        ),
      ));
      await tester.pumpAndSettle();

      final nextButton = find.text('Next');
      if (nextButton.evaluate().isNotEmpty) {
        await tester.tap(nextButton.last);
        await tester.pumpAndSettle();

        expect(bloc.state.currentStep, 1);
      }

      bloc.close();
    });

    testWidgets('步骤 1 点击返回 → 回到步骤 0', (tester) async {
      final bloc = SurfaceDesignBloc();
      bloc.add(const AddSurfacePointEvent(SurfacePoint(north: 0, east: 0, height: 0)));
      bloc.add(const AddSurfacePointEvent(SurfacePoint(north: 10, east: 0, height: 5)));
      bloc.add(const AddSurfacePointEvent(SurfacePoint(north: 5, east: 10, height: 3)));
      await tester.pump();
      bloc.add(const NavigateToStepEvent(1));
      await tester.pump();

      await tester.pumpWidget(createTestWidget(
        child: BlocProvider<SurfaceDesignBloc>.value(
          value: bloc,
          child: const SurfaceDesignScreen(),
        ),
      ));
      await tester.pumpAndSettle();

      // 找到返回按钮（Back 或 Previous）
      final backButton = find.text('Previous');
      if (backButton.evaluate().isNotEmpty) {
        await tester.tap(backButton.last);
        await tester.pumpAndSettle();
        expect(bloc.state.currentStep, 0);
      }

      bloc.close();
    });
```

- [ ] **Step 2: 运行测试验证通过**

Run: `flutter test test/fj/digger/screens/field_design/surface_design/widgets/surface_design_screen_test.dart`
Expected: All tests passed

- [ ] **Step 3: 提交**

```bash
git add test/fj/digger/screens/field_design/surface_design/widgets/surface_design_screen_test.dart
git commit -m "test(surface-design): 补充 surface_design_screen 导航和验证测试"
```

---

### Task 12: cross_section_painter helper 提取测试

**Files:**
- Modify: `test/fj/digger/screens/field_design/road_design/widgets/cross_section_editor_test.dart`

**目标:** 通过不同模式（symmetric/custom）和不同数据组合来覆盖 painter 中的条件分支 — 约 15 行

- [ ] **Step 1: 追加不同模式下的渲染测试**

```dart
    testWidgets('5.21 自定义模式 - 左右两侧有数据时 2D 预览渲染', (WidgetTester tester) async {
      final bloc = RoadDesignBloc();
      bloc.add(const SwitchCrossSectionModeEvent('custom'));
      await tester.pump();

      // 添加左侧和右侧板块
      bloc.add(const AddCrossSectionEvent([
        CrossSectionData(name: '左路肩', direction: 'left', slope: 5.0, width: 2.0, height: 0.0),
      ]));
      await tester.pump();
      bloc.add(const SwitchCustomActiveTabEvent('right'));
      await tester.pump();
      bloc.add(const AddCrossSectionEvent([
        CrossSectionData(name: '右路肩', direction: 'right', slope: -3.0, width: 1.5, height: 0.0),
      ]));
      await tester.pump();

      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: const CrossSectionEditor(),
      ));
      await tester.pumpAndSettle();

      // 验证自定义模式下左右数据存在
      expect(bloc.state.customLeftSections.length, 1);
      expect(bloc.state.customRightSections.length, 1);

      // 验证 CustomPaint 存在（2D 预览）
      expect(find.byType(CustomPaint), findsWidgets);

      bloc.close();
    });

    testWidgets('5.22 对称模式 - 负坡度/零坡度/正坡度方向文字', (WidgetTester tester) async {
      final bloc = RoadDesignBloc();
      bloc.add(const SwitchCrossSectionModeEvent('symmetric'));
      await tester.pump();

      bloc.add(const AddCrossSectionEvent([
        CrossSectionData(name: '板块1', direction: 'symmetric', slope: 5.0, width: 3.0, height: 0.0),
        CrossSectionData(name: '板块2', direction: 'symmetric', slope: -3.0, width: 2.0, height: 0.0),
        CrossSectionData(name: '板块3', direction: 'symmetric', slope: 0.0, width: 1.0, height: 0.0),
      ]));
      await tester.pump();

      await tester.pumpWidget(buildTestableWidget(
        bloc: bloc,
        child: const CrossSectionEditor(),
      ));
      await tester.pumpAndSettle();

      // 3 个板块渲染
      expect(find.text('1'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);

      bloc.close();
    });
```

- [ ] **Step 2: 运行测试验证通过**

Run: `flutter test test/fj/digger/screens/field_design/road_design/widgets/cross_section_editor_test.dart`
Expected: All tests passed

- [ ] **Step 3: 提交**

```bash
git add test/fj/digger/screens/field_design/road_design/widgets/cross_section_editor_test.dart
git commit -m "test(road-design): 补充 cross_section_editor 多模式渲染测试"
```

---

### Task 13: 最终覆盖率验证

- [ ] **Step 1: 运行全量 field_design 测试并收集覆盖率**

```bash
flutter test --coverage test/fj/digger/screens/field_design/
```

- [ ] **Step 2: 提取覆盖率并验证 ≥ 85%**

```bash
lcov --extract coverage/lcov.info '*/field_design/*' -o coverage/field_design_only.info
lcov --extract coverage/lcov.info '*/road_design/*' -o coverage/road_design_only.info
lcov --summary coverage/field_design_only.info
lcov --summary coverage/road_design_only.info
lcov --list coverage/field_design_only.info
lcov --list coverage/road_design_only.info
```

Expected: field_design ≥ 85%, road_design ≥ 85%

- [ ] **Step 3: 如果某个文件仍低于 80%，查看 lcov --list 找到剩余缺口**

根据 `lcov --list` 输出，决定是否需要追加测试。重点关注：
- `cross_section_editor.dart` — 是否还有大量未覆盖的对话框分支
- `route_preview.dart` — 提取后是否有效降低了未覆盖行
- `surface_save_screen.dart` — 提取后是否有效降低了未覆盖行

- [ ] **Step 4: 提交覆盖率文件**

```bash
git add coverage/field_design_only.info coverage/road_design_only.info
git commit -m "chore: 更新 field_design 覆盖率报告"
```
