# N1933 ISOBUS Drill 工作流包

本目录是面向 `ISOBUS VCU / isobus_drill` 业务的本地工作流包，用于把需求分析、概要设计与开发计划、详细设计、编码、代码评审、编译与构建问题处理串成一条稳定流程。

工作流适配对象：

- 代码仓库：`D:\AAAWorkSpace\n1933_isobus_vcu_src_planter222`
- 核心业务目录：`applications/pdt/isobus_drill`
- 公共设计资料来源：
  - `D:\AIAgentsSkills\knowledge-base\dev_team_4\N1933\ISOBUS\isobus_common`
  - `D:\AIAgentsSkills\knowledge-base\dev_team_4\N1933\ISOBUS\isobus_drill`

## 目录结构

```text
isobus_drill/
├── .codex/skills/              六个阶段技能
├── code/代码说明.md             代码结构与构建入口摘要
├── DOCUMENT/                   PRD、通用软件设计、UI 规范、测试用例
├── REFERENCE/
│   ├── global-skills/          全局技能镜像
│   ├── project-docs/           isobus_drill 设计文档镜像
│   └── project-skills/         isobus_drill 项目级技能镜像
└── WORKFLOW/
    ├── PRD/                    原始需求或需求拆分
    ├── ANALYSIS/               需求分析与准入报告
    ├── PLAN/                   概要设计与开发计划
    ├── DETAILDESIGN/           详细软件设计
    ├── MODIFY/                 代码落地说明
    ├── REVIEW/                 code review 报告
    └── BUILD/                  编译与构建问题处理记录
```

## 阶段技能

| 阶段 | 技能 | 主要输出 |
|---|---|---|
| 1 | `$1-prd-analysis` | `WORKFLOW/ANALYSIS/*.md` |
| 2 | `$2-plan-execution` | `WORKFLOW/PLAN/*.md` |
| 3 | `$3-detailed-design` | `WORKFLOW/DETAILDESIGN/*.md` |
| 4 | `$4-code-implementation` | `WORKFLOW/MODIFY/*.md` |
| 5 | `$5-code-review` | `WORKFLOW/REVIEW/*.md` |
| 6 | `$6-build-bugfix` | `WORKFLOW/BUILD/*.md` |

## 核心适配点

- 需求分析阶段显式复用 `prd-quality-auditor` 的准入审计思路，但补充 `isobus_drill` 特有的 VT、TC、区段控制、EEPROM、单位换算与构建影响检查。
- 概要设计与开发计划阶段参考 `plan-execution` 的“可执行计划”要求，但当前阶段不直接改代码，而是输出可落地的方案与里程碑。
- 详细设计阶段优先复用 `REFERENCE/project-docs` 与 `REFERENCE/project-skills`，按 VT、TC/DDOP、配置链路、报警/总量四类改动建立函数级设计。
- 编码阶段允许按需调用项目级 skill：
  - `add-vt-page`
  - `extend-tc-ddop`
  - `change-config-pipeline`
  - `add-alarm-or-total`
- 代码评审阶段兼容“无 PR 的本地 review”场景，主要依据 `MODIFY`、`DETAILDESIGN` 和本地 diff 输出结论。
- 编译与构建阶段适配 `n1933_isobus_vcu_src_planter222` 的 RT-Thread MCU 工程，优先沿当前构建系统闭环处理问题。

## 使用方式

建议在本目录下打开 Codex，再按 [WORKFLOW/README.md](WORKFLOW/README.md) 的阶段顺序推进。
