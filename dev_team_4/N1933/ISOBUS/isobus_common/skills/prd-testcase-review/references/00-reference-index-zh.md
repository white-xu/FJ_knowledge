# 文档总览与分类说明（中文）

## 1. 目的

本文件用于说明 `prd-testcase-review` Skill 内各类文档的分类、前缀含义和推荐阅读顺序，降低后续维护和查找成本。

## 2. 前缀规则

当前文档按以下前缀分类：

- `00-` 总览与索引
- `10-19` 使用入口与使用示例
- `20-29` 设计说明
- `30-39` 领域建模与机具 profile
- `40-49` 流程与阶段文档
- `50-59` 规范与检查清单
- `90-99` 案例或项目样例

模板文件按以下前缀分类：

- `10-19` 受理与 PRD 审计模板
- `20-29` 追踪矩阵与问题清单模板
- `30-39` 最终报告模板

## 3. references 目录说明

### 3.1 入口类

- `10-usage-examples-zh.md`
  - 常见触发语、输入组合、输出预期

### 3.2 设计类

- `20-design-zh.md`
  - Skill 总体设计、分层原则、后续维护边界

### 3.3 领域类

- `30-domain-isobus-vcu-zh.md`
  - ISOBUS VCU 公共能力层建模说明
- `31-domain-implement-profiles-zh.md`
  - 机具 profile 总说明与扩展原则
- `32-domain-planter-profile-zh.md`
  - planter 专项业务评审重点
- `33-domain-drill-profile-zh.md`
  - drill 专项业务评审重点
- `34-domain-sprayer-profile-zh.md`
  - sprayer 专项业务评审重点

### 3.4 流程类

- `40-process-workflow.md`
  - 总流程参考
- `41-process-phase-00-overview.md`
  - 总览阶段说明
- `42-process-phase-01-intake-and-scope.md`
  - 输入受理与范围锁定
- `43-process-phase-02-prd-audit.md`
  - PRD 审计
- `44-process-phase-03-testcase-coverage-review.md`
  - 测试用例覆盖与缺口审查
- `45-process-phase-04-review-meeting.md`
  - 正式评审会
- `46-process-phase-05-report-and-closure.md`
  - 报告与收尾

### 3.5 规范类

- `50-spec-checklists.md`
  - 通用检查清单
- `51-spec-output-spec.md`
  - 输出字段与交付规范

### 3.6 案例类

- `90-case-precision-planter.md`
  - precision planter 样例输入与关注点

## 4. templates 目录说明

- `10-template-review-intake-checklist.md`
  - 输入受理清单模板
- `11-template-prd-audit-report.md`
  - PRD 审计报告模板
- `20-template-requirement-testcase-matrix.csv`
  - 需求-用例追踪矩阵模板
- `20-template-requirement-testcase-matrix_gb2312.csv`
  - 中文表格工具友好的矩阵模板
- `21-template-review-issue-log.csv`
  - 评审问题清单模板
- `21-template-review-issue-log_gb2312.csv`
  - 中文表格工具友好的问题清单模板
- `30-template-final-review-report.md`
  - 最终评审报告模板

## 5. 推荐阅读顺序

首次接手本 Skill 时，建议按以下顺序阅读：

1. `00-reference-index-zh.md`
2. `10-usage-examples-zh.md`
3. `12-environment-setup-zh.md`
4. `20-design-zh.md`
5. `30-domain-isobus-vcu-zh.md`
6. `31-domain-implement-profiles-zh.md`
7. `40-process-workflow.md`
8. `50-spec-checklists.md`
9. `51-spec-output-spec.md`

如果是具体机具项目：

- planter 项目继续看 `32-domain-planter-profile-zh.md`
- drill 项目继续看 `33-domain-drill-profile-zh.md`
- sprayer 项目继续看 `34-domain-sprayer-profile-zh.md`
- 当前 precision planter 样例可继续看 `90-case-precision-planter.md`

## 6. 维护建议

- 需要新增机具时，优先补 `30-39` 段的领域文档
- 需要改评审方法时，优先改 `20-29` 和 `40-49` 段文档
- 需要改输出格式时，优先改 `50-59` 和 `assets/templates`
- 不建议直接在 `SKILL.md` 中堆积过多细节，尽量让 `SKILL.md` 保持为导航与约束入口