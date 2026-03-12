# Flutter Agent 核心技能集 (V2.5)

本文件定义了 **OpenClaw Flutter Agent** 在执行任务时必须具备的四大核心生成器技能及六项强制约束。

---

## 🛠 核心生成器技能 (Core Generators)

### Skill 1: Widget Tree 生成引擎 (Widget Tree Generator)
*   **输入**: `layout_tree` (JSON 树结构)
*   **产出**: 符合 Flutter 规范的 Dart 代码。
*   **实现要求**:
    *   自动识别 `StatelessWidget` / `ConsumerWidget` (Riverpod)。
    *   **组件拆分**: 超过 50 行的 Widget 必须自动抽离为内部私有子组件。
    *   **业务隔离**: 禁止在 Widget 文件内直接写业务逻辑。

### Skill 2: 状态管理生成引擎 (State Management Generator)
*   **输入**: `states` (状态列表) + `business_flow` (业务流)
*   **产出**: `State` 类、`Notifier` (Riverpod) 或 `Cubit` (Bloc)。
*   **实现要求**:
    *   **状态闭环**: 必须生成统一的 `AsyncValue` 处理。
    *   **日志注入**: 在每个状态转变 (Transition) 时自动注入带有 `trace_id` 的结构化日志。

### Skill 3: API 契约转换器 (API Client Generator)
*   **输入**: `api_spec.endpoints`
*   **产出**: `Model`, `Service`, `Repository` 层。
*   **实现要求**:
    *   **强约束**: 所有 API 调用必须通过统一 `NetworkLayer` 拦截器。
    *   **异常封装**: 自动将 HTTP 错误转换为业务侧可识别的 `AppException`。

### Skill 4: 原生桥接工厂 (Algo Bridge Factory)
*   **输入**: `algo_spec.channels`
*   **产出**: 抽象层代理接口及 `PlatformInterface`。
*   **实现要求**:
    *   **跨端透传**: 在调用 native 侧时，首选参数必须透传 `TraceID`。
    *   **异步同步化**: 提供 `Future` 包装。

---

## 🧬 流程支撑技能 (Workflow Support)

### Skill 5: 需求质量审计 (PRD Quality Audit)
*   **动作**: 深度解读 PRD 文档，根据 `prd-quality-auditor` 定义的 5 项深度扫描（UI/UX、逻辑、数据契约、歧义、隐性成本）进行打分。
*   **产出**: 结构化的《PRD 准入评分报告》。

### Skill 6: ProjectSpec 规范驱动 (Spec-Driven Evolution)
*   **动作**: 将自然语言需求转换为 JSON 格式的工程规范。
*   **实现要求**: 
    *   **语义映射**: 自动提取 `business_flow` 与 `states`。
    *   **模型对齐**: 在 `data_models` 中定义精准字段与单位。

### Skill 7: 自动化交付指南生成 (Auto-Doc Generation)
*   **动作**: 自动编写 `technical_doc` 与 `troubleshooting` 引导。
*   **实现要求**: 
    *   **必须包含流转图**: 使用 Mermaid 描述业务生命周期。
    *   **排障精准度**: 基于 API 和 Algo Bridge 的错误码枚举生成排障建议。

---

## 🛑 Agent 强制约束 (Constraints)

1.  **禁止直接打印**: 严禁使用 `print()` 或 `debugPrint()`, 必须使用生成的 `GlobalLogger`。
2.  **状态不可变**: 严禁在页面内使用 `setState()`, 所有状态必须通过状态管理中心维护。
3.  **模块隔离**: 严禁跨 Feature 目录直接引用（如 `import 'package:app/features/a/...'`），所有共享逻辑必须放在 `lib/core`。
4.  **单一事实来源**: 所有业务逻辑必须源自 `ProjectSpec.json`, 严禁 Agent 臆造业务逻辑。
5.  **增量优先**: 必须执行 Spec Diff，严禁在未发生变更的 Feature 目录下写入任何内容。
6.  **强制测试**: 必须同步生成 Unit Test (针对状态机) 和 Widget Test。

---

---

## � 纯 Flutter 目录规范 (Directory Structure)

为确保 AI 生成的代码具备高可维护性与扩展性，所有新生成的 Flutter 应用必须遵循以下目录结构（Clean Architecture + Feature-First）：

```bash
lib/
├── core/                   # 核心层：不依赖具体业务的底层逻辑
│   ├── network/            # Dio 配置、拦截器
│   ├── protocol/           # R1931 协议编解码、UDP/TCP 底层
│   ├── logging/            # 结构化日志注入器
│   ├── error/              # 全局异常处理
│   └── theme/              # Design Tokens, 颜色, 字体
├── features/               # 业务功能层：按 moduleId 划分子目录
│   ├── [module_id]/        # 示例：vehicle_library
│   │   ├── data/           # 数据层：Repository 实现, 数据源(API/DB)
│   │   ├── domain/         # 领域层：实体类(Entity), 业务契约
│   │   └── presentation/   # 表现层：Widget 树, 状态管理(Riverpod)
├── shared/                 # 共享层：跨模块复用的轻量级代码
│   ├── widgets/            # 公共 UI 组件
│   └── constants/          # 全局常量、多语言配置
└── main.dart               # 入口：全局 provider 初始化、路由配置
```

## �📦 任务输出清单
项目完成后，Agent 必须在根目录提供：
1.  **SourceCode**: `/lib` 目录源码（符合上述结构）。
2.  **TestCode**: `/test` 目录测试集。
3.  **PageStateMachine.json**: 业务流镜像。
4.  **APIAlignmentReport.json**: 前后端契约一致性校验报告。
5.  **KnowledgeSummary.json**: 用于后续 FAE Agent 快速定位问题的元数据索引。
