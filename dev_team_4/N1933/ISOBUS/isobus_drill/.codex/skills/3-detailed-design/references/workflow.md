# 详细设计工作流

## 1. 输入

主输入：

- `WORKFLOW/PLAN/编号-描述.md`

辅助输入：

- `WORKFLOW/ANALYSIS/编号-描述.md`
- `code/代码说明.md`
- `REFERENCE/project-docs/*.md`
- `REFERENCE/project-skills/*`

## 2. 先做改动分类

先判断需求属于哪一类：

- VT 页面 / 事件 / 单位刷新
- TC / DDOP / DDI / 区段同步
- 配置链路 / EEPROM
- 报警 / 总量 / 状态显示
- 控制流 / 作业状态 / 区段控制
- 构建 / 工程 / 编译脚本

不同类别优先参考不同资料：

- VT：`design_VTObjectPool.md`、`add-vt-page`
- TC：`design_TCDDOP.md`、`extend-tc-ddop`
- 配置：`design_overview.md`、`change-config-pipeline`
- 报警 / 总量：`design_control.md`、`add-alarm-or-total`

## 3. 本阶段必须写清的内容

### 3.1 文件级设计

至少列出：

- 必改文件
- 可选改文件
- 明确不改文件

### 3.2 函数级设计

对于每个关键文件，至少说明：

- 新增 / 修改哪些函数
- 每个函数负责什么
- 调用链如何接上

### 3.3 状态与时序

若需求涉及以下内容，必须单独写状态或时序：

- 作业开始 / 结束
- VT 页面跳转与保存
- TC task active / inactive
- 自动 / 手动模式切换
- 报警触发 / 确认 / 恢复

### 3.4 单位与持久化

凡是涉及数值变化，至少写清：

- UI 输入单位
- 内部计算单位
- EEPROM 保存单位
- VT 显示单位
- TC 暴露单位

### 3.5 验证点

详细设计里要预埋后续编码和 review 的检查项，例如：

- 页面是否补齐 `update/save/units`
- DDOP 是否需要重发
- EEPROM 默认值和校验是否补齐
- review 时重点看哪些风险

## 4. 推荐输出结构

建议至少包含：

1. 设计目标与范围
2. 现有实现对照
3. 详细设计方案
4. 文件与函数变更表
5. 状态 / 时序 / 接口 / 单位设计
6. 风险与回归点
7. 编码前检查清单

## 5. 输出位置

输出到：

- `WORKFLOW/DETAILDESIGN/`

文件名：

- 与输入概要设计同名
