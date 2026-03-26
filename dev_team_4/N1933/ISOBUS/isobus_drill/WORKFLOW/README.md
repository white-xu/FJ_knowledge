# ISOBUS Drill 工作流说明

本工作流面向 `N1933 ISOBUS VCU` 的 `isobus_drill` 业务开发，目标是把需求到构建闭环拆成稳定的六步。

## 0. 准备输入

1. 把待开发需求整理成 `编号-描述.md` 或 `编号-描述.txt`。
2. 放到 `WORKFLOW/PRD/`。
3. 如该需求是对现有 PRD 的增量补充，建议在文件开头写清：
   - 背景
   - 目标
   - 不做什么
   - 涉及页面 / 配置 / TC / 控制 / 存储 / 构建

## 1. 需求分析

使用技能：

- `$1-prd-analysis`

示例：

```text
$1-prd-analysis WORKFLOW/PRD/需求编号-需求描述.md 请分析这个需求并生成准入报告
```

输出：

- `WORKFLOW/ANALYSIS/需求编号-需求描述.md`

## 2. 概要设计与开发计划

使用技能：

- `$2-plan-execution`

示例：

```text
$2-plan-execution WORKFLOW/ANALYSIS/需求编号-需求描述.md 基于审核结论编写概要设计和开发计划
```

输出：

- `WORKFLOW/PLAN/需求编号-需求描述.md`

## 3. 详细软件设计

使用技能：

- `$3-detailed-design`

示例：

```text
$3-detailed-design WORKFLOW/PLAN/需求编号-需求描述.md 编写详细软件设计
```

输出：

- `WORKFLOW/DETAILDESIGN/需求编号-需求描述.md`

## 4. 编码实现

使用技能：

- `$4-code-implementation`

示例：

```text
$4-code-implementation WORKFLOW/DETAILDESIGN/需求编号-需求描述.md 按详细设计修改代码
```

输出：

- `WORKFLOW/MODIFY/需求编号-需求描述.md`

说明：

- 编码阶段会按改动类型自动参考 `REFERENCE/project-skills/` 里的项目级 skill。
- 如果设计信息不足，不应直接跳过设计硬改代码。

## 5. Code Review

使用技能：

- `$5-code-review`

示例：

```text
$5-code-review WORKFLOW/MODIFY/需求编号-需求描述.md 请对本次改动做本地 code review
```

输出：

- `WORKFLOW/REVIEW/需求编号-需求描述.md`

## 6. 编译及构建问题处理

使用技能：

- `$6-build-bugfix`

示例：

```text
$6-build-bugfix WORKFLOW/MODIFY/需求编号-需求描述.md 请执行编译并处理构建问题
```

或：

```text
$6-build-bugfix WORKFLOW/REVIEW/需求编号-需求描述.md 按 review 结果继续编译并修复问题
```

输出：

- `WORKFLOW/BUILD/需求编号-需求描述.md`

## 阶段依赖关系

推荐顺序：

1. `PRD -> ANALYSIS`
2. `ANALYSIS -> PLAN`
3. `PLAN -> DETAILDESIGN`
4. `DETAILDESIGN -> MODIFY`
5. `MODIFY -> REVIEW`
6. `MODIFY/REVIEW -> BUILD`

允许跳步的情况：

- 纯编译故障修复，可以直接从 `MODIFY` 或用户提供的错误日志进入 `BUILD`
- 纯 review 请求，可以直接对 `MODIFY` 或当前 diff 执行 `REVIEW`

## 本工作流与资料的关系

- 业务 PRD 与通用软件设计在 `DOCUMENT/`
- `isobus_drill` 设计文档镜像在 `REFERENCE/project-docs/`
- `isobus_drill` 项目级 skill 镜像在 `REFERENCE/project-skills/`
- 全局技能镜像在 `REFERENCE/global-skills/`
- 代码和构建入口摘要在 `code/代码说明.md`
