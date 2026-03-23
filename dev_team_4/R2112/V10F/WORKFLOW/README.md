# WORKFLOW开发流程说明

1. 明确 [DOCUMENT/R2112_V10F_需求规格说明书.md](DOCUMENT/R2112_V10F_需求规格说明书.md) 中需要开发的需求。
2. 将待开发需求做详细描述后，以 `编号-描述.txt` 格式命名，并放到 `WORKFLOW/PRD` 目录下。
3. 在 `V10F` 目录下打开 `codex --auto-full`，并按如下提示词触发 plan 计划生成。

示例：`$1-prd-analysis WORKFLOW/PRD/编号-描述.txt 帮我分析这个需求`

4. 前面步骤审核没有问题后，按如下提示词触发代码落地修改。

示例：`$2-plan-execution WORKFLOW/PLAN/C.4.g-支持算法板安全关机功能.md 请执行plan`

输出：1）文件修改说明 WORKFLOW/MODIFY/C.4.g-支持算法板安全关机功能.md
     2）单元测试用例 WORKFLOW/UNITTEST/C.4.g-支持算法板安全关机功能.md

5. 代码修改完成后，按如下提示词触发版本构建。

示例：`$3-project-compile WORKFLOW/MODIFY/C.4.g-支持算法板安全关机功能.md 请按照代码修改情况做版本编译，并按要求输出调试软件包`

6. 版本构建成功后，按如下提示词触发版本更新。

场景一：全量软件升级
示例：`$4-update-sw WORKFLOW/UNITTEST/C.4.g-支持算法板安全关机功能.md 按照文件说明，进行版本全量升级，接口板wifi名称：GNSS2600001`

场景二：增量软件升级
示例：`$4-update-sw WORKFLOW/UNITTEST/C.4.g-支持算法板安全关机功能.md 按照文件说明，进行版本增量升级，接口板wifi名称：GNSS2600001`

提示词：常用提示词
示例：`按 4-update-sw 把当前编译的产物下发到设备做升级`

7. 版本更新成功后，按如下提示词进行版本验证。

示例：`$5-unit-test WORKFLOW/UNITTEST/C.4.g-支持算法板安全关机功能.md 按照测试用例说明进行版本自动化验证，接口板wifi名称：GNSS2600001`
     `$5-unit-test WORKFLOW/UNITTEST/C.4.g-支持算法板安全关机功能.md 我给设备升级了固件包，然后手动长按电源按键做了一次重启操作，请确认修改是否生效，接口板wifi名称：GNSS2600001`

8. 功能验证结束后，按如下提示词进行软件上库。

示例：