# 本地 Code Review 工作流

## 1. 输入

主输入：

- `WORKFLOW/MODIFY/编号-描述.md`

辅助输入：

- `WORKFLOW/DETAILDESIGN/编号-描述.md`
- `WORKFLOW/PLAN/编号-描述.md`
- `WORKFLOW/ANALYSIS/编号-描述.md`
- 当前本地 diff 或指定修改文件
- `REFERENCE/project-docs/*.md`

## 2. 与全局 code-review 的关系

优先继承以下审查维度：

- guideline compliance
- obvious bugs
- historical context
- prior comments / local note context
- code comments

但在本工作流里，需要额外强调：

- 与详细设计是否一致
- VT / TC / EEPROM / 单位链路是否闭环
- 是否漏掉关键入口函数
- 是否存在明显构建风险

## 3. 无 PR 场景的做法

如果没有 PR：

1. 先从 `WORKFLOW/MODIFY/*` 获取本次实际修改文件
2. 再结合本地 `git diff` 或用户指定文件做 review
3. 只报告本次改动引入的问题，不追究与本次无关的旧问题

## 4. 本项目高价值审查点

### 4.1 VT 页面类

检查是否漏改：

- `tracked_init`
- `update_DataMask`
- `saveParam_DataMask`
- `update_units`
- 事件分发

### 4.2 TC / DDOP 类

检查是否漏改：

- `create_ddop`
- request/value callback
- `update_tc`
- DDOP resend 条件

### 4.3 配置类

检查是否漏改：

- 默认值
- getter/setter
- EEPROM 初始化与校验
- VT 保存路径

### 4.4 作业流 / 区段控制

检查是否破坏：

- VT 作业态
- TC-SC 会话态
- 本地底层作业态
- 手动 / 自动控制权边界

## 5. 输出位置

输出到：

- `WORKFLOW/REVIEW/`

文件名：

- 与输入修改说明同名

## 6. 输出建议

先写 findings，再写简短总结。

若无高置信问题，要明确写：

- 未发现高置信问题
- 仍建议关注的残余风险
