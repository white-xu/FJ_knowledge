# WORKFLOW开发流程说明

1. 明确 [DOCUMENT/R2112_V10F_需求规格说明书.md](DOCUMENT/R2112_V10F_需求规格说明书.md) 中需要开发的需求。
2. 将待开发需求做详细描述后，以 `编号-描述.txt` 格式命名，并放到 `WORKFLOW/PRD` 目录下。
3. 在 `V10F` 目录下打开 `codex --auto-full`，并按如下提示词触发 plan 计划生成。

示例：`$prd-requirement-analysis @WORKFLOW/PRD/编号-描述.txt 帮我分析这个需求`

4. 前面步骤审核没有问题后，按如下提示词触发代码落地修改。

示例：`$plan-execution @WORKFLOW/PLAN/C.4.g-支持算法板安全关机功能.md 请按照plan说明修改代码`

5. 代码修改完成后，按如下提示词触发版本编译。

示例：`$project-compile @WORKFLOW/MODIFY/C.4.g-支持算法板安全关机功能.md 请按照代码修改情况做版本编译，并按要求输出调试软件包`
