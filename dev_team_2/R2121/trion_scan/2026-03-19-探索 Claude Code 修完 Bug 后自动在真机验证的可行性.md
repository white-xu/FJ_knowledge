# 探索 Claude Code 修完 Bug 后自动在真机验证的可行性

**日期：** 2026-03-19
**目标：** 探索 Claude Code 修完 Bug 后自动在真机验证的可行性

---

## 一、研究过程

### 阶段 1：截图工作流打通

**目标：** 让 Claude Code 能对已运行的 iOS 真机截图，用于 UI 验证。

**工具链探索：**

| 工具 | 结果 | 原因 |
|------|------|------|
| `flutter screenshot` | ❌ 不支持 | Flutter 官方明确禁用物理 iOS 设备截图 |
| `idevicescreenshot` | ❌ 失败 | iOS 17+ 需要挂载 Developer Disk，否则报 `InvalidServiceError` |
| `xcrun devicectl` | ❌ 无截图子命令 | Apple 新工具缺少该功能 |
| `pymobiledevice3 developer dvt screenshot` | ✅ 成功 | 需要先在 Terminal 执行 `sudo python3 -m pymobiledevice3 remote tunneld`，信任设备后可用 |

**最终方案：**
```bash
# 步骤 1（Terminal 手动执行一次，保持后台运行）
sudo python3 -m pymobiledevice3 remote tunneld

# 步骤 2（Claude Code 调用）
python3 -m pymobiledevice3 developer dvt screenshot \
  --udid 00008130-001A2C690C92001C /tmp/screenshot.png
```

---

### 阶段 2：集成测试 Skill 设计

创建了项目级 Skill：`.claude/skills/integration-test/SKILL.md`

**设计流程：**
```
编写集成测试脚本 → 检测连接设备 → 运行真机 → 汇报 PASS/FAIL
```

**中途调整：** 最初设计含截图步骤，经讨论后删除——集成测试本身能给出 PASS/FAIL 结论，截图是多余的（WebView 内部内容除外）。

---

### 阶段 3：修复 R2121-5417 并进行完整集成测试流程演练

**Bug：** 部分 CORS 账号"应用"后列表无对勾（`check_rounded` 图标不显示）

**根因分析：**
`phone_scan_rtk_station_add_page.dart` 的 `_onSave` / `_onApply` 每次都调用 `createIdByTime()` 生成全新 id，编辑现有账号时产生 id 不一致：

```
列表中账号 id: "OLD"          ← 来自原始保存
ntripManager.account.id: "NEW" ← 每次 apply 新生成
↓
isConnected = ntripManager?.account.id == model.id → false → 无对勾
```

**修复（2 行）：**
```dart
// 修复前
id: createIdByTime(),

// 修复后（_onSave 和 _onApply 各改一处）
id: widget.args.model?.id ?? createIdByTime(),
```

---

### 阶段 4：集成测试实战

#### 4.1 第一版：伪集成测试（纯单元逻辑）

只测了 `NtripAccountModel` 的 JSON 序列化和 id 保留逻辑，**未真正启动 App、未导航页面**。
用户指出这本质是单元测试，不是集成测试。

#### 4.2 第二版：真正启动 App

调用 `app.main()` 在真机上运行 App，导航到 CORS 账号页完成新增流程。

**遇到的障碍：**

| 障碍 | 原因 | 解决方案 |
|------|------|----------|
| `flutter test --flavor china` 失败 | iOS 不支持 `--flavor` 选项 | 去掉 `--flavor` |
| `Binding already initialized` 冲突 | 项目根目录 `flutter_test_config.dart` 调用 `TestWidgetsFlutterBinding.ensureInitialized()` 与集成测试冲突 | 在 `integration_test/` 目录新增 `flutter_test_config.dart` 覆盖根配置 |
| Umeng APM SDK 与集成测试 binding 冲突 | `ApmWidgetsFlutterBinding.ensureInitialized()` 在 `IntegrationTestWidgetsFlutterBinding` 已初始化后再次初始化，断言失败 | 运行时加 `--dart-define=ENABLE_UMENG_SDK=false` 禁用 Umeng |
| "移动站设置"找不到 | 页面内容在视口之外，需要滚动 | 加 `ensureVisible()` |

**最终运行命令：**
```bash
fvm flutter test integration_test/cors_account_checkmark_test.dart \
  -d 00008130-001A2C690C92001C \
  --dart-define=ENABLE_UMENG_SDK=false
```

**当前进度：** 成功导航至 RTK 设置页，正在调试"移动站设置"滚动问题。

---

## 二、阶段性成果

| 成果 | 状态 |
|------|------|
| iOS 真机截图工作流（pymobiledevice3） | ✅ 已打通 |
| 集成测试 Skill（`.claude/skills/integration-test/`） | ✅ 已创建 |
| 项目集成测试基础设施（`integration_test/` 目录、binding 冲突解决方案） | ✅ 已搭建 |
| Umeng SDK 与集成测试冲突解决方案 | ✅ 已解决 |
| R2121-5417 Bug 修复（CORS 账号 id 保留） | ✅ 已完成 |
| App 在集成测试中完整启动 | ✅ 已验证 |
| 集成测试完整导航验证（新增账号全流程） | 🚧 进行中（滚动定位问题待解决） |

---

## 三、优缺点分析

### 截图验证方案

| 维度 | 评价 |
|------|------|
| **适用场景** | UI 外观验证、布局检查、无法自动化的交互（WebView 内部） |
| **优点** | 直观，Claude 可视觉分析截图内容 |
| **缺点** | 需要手动保持 `tunneld` 在后台运行；截图只是时间点快照，无法验证动态行为；需要人工判断截图内容 |

### 集成测试方案

| 维度 | 评价 |
|------|------|
| **适用场景** | Flutter 层面的 UI 导航、表单交互、状态验证 |
| **优点** | 自动化程度高，PASS/FAIL 结论明确，可重复执行 |
| **缺点** | **每次运行需重新编译安装（iOS 约 2~3 分钟）**；WebView 内部内容不可感知；依赖真实硬件（BLE 设备、NTRIP 服务器）的功能无法自动验证；调试成本高（出错需反复安装） |

### 两种方案对比

| | 截图 | 集成测试 |
|---|---|---|
| 反馈速度 | 快（30秒内） | 慢（2~3分钟） |
| 验证深度 | 浅（视觉） | 深（交互逻辑） |
| 维护成本 | 低 | 高 |
| WebView 内容 | ✅ 可验证 | ❌ 无法感知 |
| 适合频率 | 每次修完即用 | 关键功能 / CI |

---

## 四、总结

### 核心结论

1. **Claude Code 可以做真机截图验证**，但需要用户提前在 Terminal 启动 `tunneld`，门槛不高，实用性较好。

2. **集成测试可以运行**，但对于这个项目存在两个现实限制：
   - **Umeng APM SDK 冲突**：必须加 `--dart-define=ENABLE_UMENG_SDK=false`，意味着测试环境与生产环境有差异
   - **安装耗时**：iOS 每次运行需要 2~3 分钟重新编译安装，不适合高频使用

3. **这个项目最合适的自测方案**：
   - **逻辑 Bug**（如本次 id 保留问题）→ 单元测试，快速、准确
   - **UI 交互 Bug**（如全屏视频不刷新）→ 截图，Claude 目视分析
   - **完整业务流程验证**→ 集成测试，但建议放到 CI 或 release 前执行，不做日常自测

### 后续可做的事

- [ ] 完成集成测试滚动定位问题，跑通新增账号完整流程
- [ ] 在 `integration-test` Skill 中补充 Umeng 冲突的解决方案和运行命令
- [ ] 考虑用 Android 设备跑集成测试（安装更快，无 Umeng binding 问题）
- [ ] 评估是否值得投入时间建设完整的集成测试套件
