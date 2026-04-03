# 技能清单

本目录提供面向 `isobus_drill` 的六阶段工作流技能。

## 阶段映射

| 技能 | 阶段 | 主要职责 | 主要输出 |
|---|---|---|---|
| `1-prd-analysis` | 需求分析 | 审核需求质量、补齐缺口、判断是否可进入设计 | `WORKFLOW/ANALYSIS/` |
| `2-plan-execution` | 概要设计与开发计划 | 写概要方案、影响范围、开发顺序、验证计划 | `WORKFLOW/PLAN/` |
| `3-detailed-design` | 详细设计 | 写到文件、函数、状态、接口、单位、回调级别 | `WORKFLOW/DETAILDESIGN/` |
| `4-code-implementation` | 编码 | 按详细设计改代码，并产出修改说明 | `WORKFLOW/MODIFY/` |
| `5-code-review` | Code Review | 对本地改动做设计一致性和风险审查 | `WORKFLOW/REVIEW/` |
| `6-build-bugfix` | 编译与构建问题处理 | 走构建闭环并处理 MCU / 构建问题 | `WORKFLOW/BUILD/` |

## 与全局技能的关系

本目录是项目化封装，不替代全局技能。

对应关系如下：

- `1-prd-analysis` 复用 `prd-quality-auditor`
- `2-plan-execution` 参考 `plan-execution` 的可执行计划标准
- `4-code-implementation` 参考 `plan-execution` 的最小改动落地原则
- `5-code-review` 复用 `code-review` 的审查方法
- `6-build-bugfix` 复用 `mcu-bugfix` 的构建闭环方法

## 与项目级 skill 的关系

编码和详细设计阶段可继续调用：

- `REFERENCE/project-skills/add-vt-page`
- `REFERENCE/project-skills/extend-tc-ddop`
- `REFERENCE/project-skills/change-config-pipeline`
- `REFERENCE/project-skills/add-alarm-or-total`

这样可以把通用阶段流程和 `isobus_drill` 专项知识拆开，既稳定又容易扩展。
