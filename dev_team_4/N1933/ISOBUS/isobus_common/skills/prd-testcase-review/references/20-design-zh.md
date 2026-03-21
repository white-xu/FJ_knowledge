# Skill 设计说明（中文）

## 1. 设计目标

本 Skill 用于沉淀一套可复用的“PRD + 测试用例联合评审”能力，而不是为单一机具项目定制一次性的评审脚本。

设计目标如下：

- 面向 PRD 与测试用例的联合评审，而不是测试执行
- 支持跨项目、跨机具类型复用
- 支持 ISOBUS VCU 控制器产品线的公共基础能力评审
- 支持不同机具业务逻辑的差异化评审
- 输出标准化、中文化、可交付的评审产物
- 便于后续继续扩展新的机具类型、能力模块与输出模板

## 2. 适用范围

当前设计面向以下场景：

- ISOBUS VCU 控制器相关产品需求评审
- 测试用例完整性、有效性、覆盖性评审
- PRD 与测试用例的一致性核查
- 冒烟集设计与评审结论输出

当前明确支持的产品族思路包括：

- planter
- drill
- sprayer

但 Skill 主体不把这些机具硬编码为固定前提，而是将其作为“机具业务层”的扩展实例。

## 3. 分层设计

Skill 采用三层结构。

### 3.1 核心评审层

这一层与具体机具无关，负责稳定的评审方法论：

- 输入受理
- PRD 审计
- 需求拆解
- 需求-用例双向映射
- 缺口分类
- 冒烟集建议
- 最终报告输出

这一层应尽量稳定，后续迭代时优先保持兼容。

### 3.2 ISOBUS VCU 公共能力层

这一层描述同一产品线内多个机具共享的基础软件与公共能力。典型例子：

- OTA
- 语言与 VT 显示
- 软件版本与身份信息
- SN / 品牌 / 型号信息
- 诊断与告警
- 配置持久化
- 通信链路健康
- 基础参数管理
- 通用设置页或系统页

这一层的作用是避免在 planter、drill、sprayer 三类机具中重复定义同一类评审逻辑。

### 3.3 机具业务层

这一层承载不同机具类型独有或差异明显的业务逻辑，例如：

- planter 的播种控制、排种、电机、料箱、株距/粒数统计等
- drill 的条播控制、开沟器/播量相关逻辑、作业状态判断等
- sprayer 的喷洒控制、分段、压力/流量、药液箱、喷杆状态等

这一层允许不同机具采用不同的需求拆解方法、不同的重点风险项和不同的冒烟优先级。

## 4. 为什么要这样分层

如果不分层，Skill 很快会出现两个问题：

- 把某一机具当前项目细节写死在主流程里，导致其他机具难复用
- 把 OTA、语言、版本信息等公共能力重复写进每一种机具评审说明里，导致维护成本不断升高

分层后，主 Skill 可以长期稳定，变化主要集中在公共能力层和机具业务层。

## 5. 当前目录职责建议

- `SKILL.md`
  - 保留触发条件、主流程、强约束规则
- `references/00-reference-index-zh.md`
  - 保留总览索引与阅读顺序
- `references/40-process-workflow.md`
  - 保留阶段流程和进入/退出条件
- `references/51-spec-output-spec.md`
  - 保留输出物字段和交付规则
- `references/50-spec-checklists.md`
  - 保留通用检查清单
- `references/20-design-zh.md`
  - 保留本设计说明，服务后续维护者
- `references/30-domain-isobus-vcu-zh.md`
  - 保留公共能力层建模与评审视角
- `references/31-domain-implement-profiles-zh.md`
  - 保留机具差异化扩展总说明
- `references/32-domain-planter-profile-zh.md`
  - 保留 planter 专项业务评审点
- `references/33-domain-drill-profile-zh.md`
  - 保留 drill 专项业务评审点
- `references/34-domain-sprayer-profile-zh.md`
  - 保留 sprayer 专项业务评审点
- `references/10-usage-examples-zh.md`
  - 保留常见触发语、输入组合与输出预期
- `scripts/convert_chinese_tabular_encoding.py`
  - 保留中文表格交付编码转换能力

## 6. 后续扩展原则

### 6.1 新增机具类型时

优先只修改或新增机具业务层说明，不要直接改核心评审层。

例如新增：

- spreader
- baler
- mower

推荐做法：

- 先在 `references/31-domain-implement-profiles-zh.md` 中新增该机具的业务维度与风险项
- 如确有独立性很强的业务模型，再拆成单独 reference 文件
- 仅当核心评审方法发生变化时，才修改 `SKILL.md`

### 6.2 新增公共基础能力时

如果某一能力会出现在多个机具产品中，应优先归入公共能力层，而不是写到某个机具 profile 中。

例如：

- 新的远程诊断能力
- 新的升级回退能力
- 通用权限模型
- 通用日志导出能力

推荐修改位置：

- `references/30-domain-isobus-vcu-zh.md`
- 必要时同步更新 `references/50-spec-checklists.md`

### 6.3 调整输出物时

如果只是字段调整或模板变化，优先修改：

- `references/51-spec-output-spec.md`
- `prd-testcase-review/assets/templates/`

不要把字段定义直接写死进 `SKILL.md` 正文。

## 7. 维护建议

每次修改 Skill 时，建议检查以下几点：

- 触发描述是否仍然覆盖真实使用场景
- 主流程是否仍然保持“先审 PRD，后审用例”
- 公共能力与机具业务能力是否被混写
- 新增规则是否应进入 checklist 或 output spec，而不是进入主流程正文
- 中文 CSV/TSV 交付是否仍然要求 `GB2312`

## 8. 推荐演进方向

后续可以沿以下方向继续增强：

- 为更多机具建立独立 profile reference
- 增加更多面向具体机具类型的使用入口示例
- 补充“公共基础能力 -> 机具业务能力”的映射模板
- 增加风险评分与优先级规则
- 增加面向会议纪要与行动项跟踪的结构化模板
- 增加对 `.xlsx` 测试用例集的字段标准化脚本

## 9. 修改本 Skill 的安全边界

以下情况通常不需要改动 `SKILL.md`：

- 只新增某一机具的业务评审点
- 只新增某个公共能力模块
- 只新增某个输出模板字段

以下情况才建议修改 `SKILL.md`：

- 触发场景发生变化
- 主流程步骤发生变化
- 强制依赖技能发生变化
- 输出物集合发生变化

这样可以让 Skill 主体保持稳定，把变化控制在可维护的 reference 层。