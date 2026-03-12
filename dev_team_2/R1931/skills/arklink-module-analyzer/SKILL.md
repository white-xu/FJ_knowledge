---
name: arklink-module-analyzer
description: 用于深度剖析 ArkLink 项目特定模块的功能点。该技能可识别模块关联的所有类、合理规划模块化结构，并按照 OpenClaw 规范更新 `.refactoring/arklink-project-spec.json` 协议文件，确保代码生成的高准确性。
---

# ArkLink 模块功能梳理专家 (ArkLink Module Analyzer)

## 概述 (Overview)

本技能旨在帮助开发者通过静态分析（代码审计）或需求分析（PRD 审计），精准地梳理当前项目的模块功能点。它不仅能识别功能表面，还能深入挖掘与其关联的模型类、服务类、算法接口等，并将其转化为结构化的 `ProjectSpec.json` 定义。

## 核心工作流 (Core Workflow)

### 1. 模块分拆与定位 (Modular Split & Localization)
- **读取路径**: 优先读取 `d:\work\fjdrobot-arklink\.refactoring\arklink-project-spec.json` 中的 `modules` 索引。
- **文件检查**: 
    - 检查该模块是否已存在于 `.refactoring\modules\[module_id].json`。
    - 如果不存在，基于模板创建该模块的独立规范文件。
    - 在主索引文件中通过 `spec_ref` 建立关联链接。

### 2. 功能点深度梳理 (Feature-Level Deep Dive)
- **分析项**:
    - **Classes Scan**: 深度识别 Dart/Java 关联类。
    - **Models & Logic**: 在子文件内定义该模块专属的 `features`、`states` 和业务流。
    - **Cross-Module Link**: 如果涉及全局共用的 `data_models`（如 `User`），则更新到主索引文件的 `data_models` 池。

### 3. Spec 自动对齐 (Spec Auto-Alignment)
- **子文件输出**: `d:\work\fjdrobot-arklink\.refactoring\modules\[module_name].json`
- **主文件同步**: 仅在主文件中保留 `moduleId`, `moduleName`, `description` 和 `spec_ref`。
- **验证机制**: 确保所有子模块的路由和 API 定义不冲突。

## 使用场景示例 (Examples)

### 场景 A：分析新模块
**用户**: "分析一下车辆库模块的功能。"
**技能触发**: 
1. 查找 `vehicle_library` 相关代码（`CarportActivity.java`, `VehicleOperator.java` 等）。
2. 分析业务流程（车辆录入、校准、属具管理）。
3. 构建 `ExcaVehicle`, `Bucket` 等数据模型。
4. 在 `.refactoring/arklink-project-spec.json` 中定义 `vehicle_library` 模块及其 features。

### 场景 B：优化现有模块以适配 OpenClaw
**用户**: "梳理 ECU 通讯模块，使其可以直接被 OpenClaw 生成代码。"
**技能触发**:
1. 检查 `ecu_interface` 的协议定义（UDP, R1931）。
2. 在 `algo_spec` 中精确定义二进制协议数据结构和偏移量。
3. 规划 `IMU_DATA_UPLOAD` 等接口的 `request_schema` 和 `response_schema`。
4. 更新到 Spec 文件。

## 注意事项 (Important Rules)

1. **禁止模糊描述**: 业务流程必须具体（如 "点击按钮" -> "显示弹窗" 而非 "处理登录"）。
2. **单位必须明确**: 涉及硬件采集的数据必须标注单位（`degree`, `meter`, etc.）。
3. **结构树对齐**: `layout_tree` 必须尽可能反映真实的 UI 层级。
4. **增量优先**: 仅修改目标模块内容，严禁随意更动不相关的 `tech_stack` 或 `global_ui`。

---

## 资源 (Resources)

### references/
- [ProjectSpec_Dictionary.md](./references/ProjectSpec_Dictionary.md): 字段定义字典参考。
- [AgentRules.md](./references/AgentRules.md): 代码生成约束规范。
- [Flutter_Agent_Skills.md](./references/Flutter_Agent_Skills.md): 核心技能集描述。

### assets/
- [ProjectSpec_Template.json](./assets/ProjectSpec_Template.json): 标准模板，用于结构对齐。
