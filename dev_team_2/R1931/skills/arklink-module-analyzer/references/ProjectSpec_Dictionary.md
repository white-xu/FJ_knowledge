# ProjectSpec.json 字段说明字典 (Dictionary)

本文件按照 `ProjectSpec.json` 的结构，逐层介绍每个字段的业务含义与开发要求。

---

## 1. 顶层根目录 (Root)

| 字段名 | 类型 | 说明/备注 |
| :--- | :--- | :--- |
| `meta` | Object | 项目基础元数据，定义项目身份。 |
| `tech_stack` | Object | 技术栈强制约束锁，确保生成代码风格统一。 |
| `global_ui` | Object | 全局设计规范，定义 Design Tokens。 |
| `logging_spec` | Object | 可观测性规范，定义日志结构与采集策略。 |
| `modules` | Array | 业务模块定义池，是增量生成的最小单元。 |
| `api_spec` | Object | 后台接口契约，定义 API 路径与模型。 |
| `algo_spec` | Object | 原生算法/硬件通信契约，定义 MethodChannel。 |
| `data_models` | Object | 全局数据模型定义，供 API 与 Algo 共享。 |
| `knowledge_spec` | Object | 资产输出索引，用于 FAE Agent 自动分析。 |

---

## 2. 详细子结构

### 2.1 `meta` (项目信息)
*   **projectName**: 项目名称。
*   **version**: 当前 Spec 协议版本。
*   **targetPlatforms**: 目标平台（Android/iOS）。
*   **description**: 项目简述。

### 2.2 `tech_stack` (技术约束)
*   **architecture**: 架构方案（如 `clean_architecture`）。
*   **state_management**: 状态管理（如 `riverpod`）。
*   **network**: 网络库插件（如 `dio`）。
*   **folder_structure**: 目录组织规则（如 `feature_first`）。

### 2.3 `global_ui` (UI 规范)
*   **design_token**: 核心视觉令牌（`primary_color`, `font_size_base` 等）。
*   **theme_mode**: 支持的主题模式（`light`/`dark`）。

### 2.4 `logging_spec` (日志规范)
*   **required_fields**: 每条结构化日志必须包含的字段（用于大数据分析）。
*   **storage_policy**: 本地日志分片与存储限制。
*   **upload_strategy**: 日志上传触发器（如 `auto_on_error`）。

### 2.5 `modules` -> `features` (模块功能)
*   **moduleId**: 模块唯一标识。
*   **featureId**: 功能唯一标识（作为路由与日志的 key）。
*   **business_flow**: 业务流文字描述（Agent 理解业务的来源）。
*   **states**: 状态机定义（Idle, Loading, Success 等）。
*   **ui_spec**: **UI 生成源**，包含页面名称与 JSON 格式的 `layout_tree`。
*   **api_dependencies**: 声明该功能关联的 API 列表。
*   **test_spec**: 自动生成的测试脚本类型。

### 2.6 `api_spec` (接口契约)
*   **base_url**: 请求域名根地址。
*   **endpoints**: API 集合。
    *   **apiId**: 接口内部 ID。
    *   **path**: URL 路径。
    *   **method**: HTTP 动词 (GET/POST/PUT)。
    *   **request/response**: 模型契约定义。

### 2.7 `algo_spec` (原生算法契约)
基于 `AI-Native 算法库接口规范-统一版` 构建，定义 Flutter 与 C++/Native 算法层的通信标准。
*   **version**: 算法接口规范版本（当前 2.0.0）。
*   **library_name**: 原生算法库名称。
*   **compliance**: 合规级别（如 `STRICT` 表示强制执行 Schema 校验）。
*   **global_definitions**: 全局业务环境定义。
    *   **units**: 强制单位字典，定义角度、长度、时间等的标准符号。
    *   **coordinate_systems**: 坐标系拓扑定义，如 `NEH` (地理系) 与 `BODY` (车体系) 的轴向说明。
    *   **data_preprocessing**: 数据预处理钩子，定义进入算法前的物理量转换规则（如 IMU 符号翻转 `imu_reversal`）。
*   **interfaces**: 算法接口集合。
    *   **method_name**: Flutter MethodChannel 调用名。
    *   **category**: 接口分类（`COMPUTATION` 计算 / `CALIBRATION` 校准 / `QUERY` 查询）。
    *   **request_schema**: **输入约束集**，严格定义参数类型、必填项及物理单位。
    *   **response_schema**: **结果约束集**，强制包含 `success` 与 `error_code`，定义输出数据模型。
    *   **execution_constraints**: 运行时约束，控制 Agent 生成代码时是否强制 Schema 验证及禁止单位隐式转换。

### 2.8 `data_models` (共享模型)
*   定义系统中通用的模型。
*   **fields**: 包含 `type`, `unit`, `scale` 等属性，指导代码生成时的精度转换。

### 2.9 `knowledge_spec` (资产沉淀)
*   **output_docs**: 每次生成代码后需同步产出的元数据文件名称。
