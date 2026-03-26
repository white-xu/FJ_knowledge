# 编码实现工作流

## 1. 输入

主输入：

- `WORKFLOW/DETAILDESIGN/编号-描述.md`

辅助输入：

- `WORKFLOW/PLAN/编号-描述.md`
- `WORKFLOW/ANALYSIS/编号-描述.md`
- `code/代码说明.md`
- `REFERENCE/project-docs/*.md`
- `REFERENCE/project-skills/*`

实际源码仓库：

- `D:\AAAWorkSpace\n1933_isobus_vcu_src_planter222`

## 2. 先选改动模板

按需求类型选择优先参考资料：

- 新增 VT 页面：`REFERENCE/project-skills/add-vt-page`
- 新增 DDOP / DDI / TC 交互：`REFERENCE/project-skills/extend-tc-ddop`
- 新增配置项 / EEPROM 链路：`REFERENCE/project-skills/change-config-pipeline`
- 新增报警 / 总量 / 状态：`REFERENCE/project-skills/add-alarm-or-total`

如果不属于以上四类，再回到：

- `REFERENCE/project-docs/design_change_map.md`
- `REFERENCE/project-docs/design_control.md`

## 3. 实施原则

- 先理解详细设计，再改代码
- 优先复用现有模式
- 保持最小改动
- 不顺手重构无关逻辑
- 对象池导出目录默认只读，除非任务明确要求改对象池源

## 4. 编码检查点

### 4.1 VT 类改动

至少检查：

- `tracked_init`
- `handle_vt_key_events`
- `handle_numeric_value_events`
- `handle_string_value_events`
- `update_DataMask`
- `saveParam_DataMask`
- `update_units`

### 4.2 TC / DDOP 类改动

至少检查：

- `ddop_param_init`
- `create_ddop`
- `request_value_command_callback`
- `value_command_callback`
- `update_tc`
- `update_tc_totals`

### 4.3 配置类改动

至少检查：

- `drill_comm`
- `drill_isobus`
- `drill_eeprom`
- 对应 VT 页面

### 4.4 报警 / 总量类改动

至少检查：

- 数据生产者
- `drill_isobus` getter
- VT 显示
- 生命周期保存
- TC 同步

## 5. 修改说明输出

输出到：

- `WORKFLOW/MODIFY/`

至少写清：

1. 对应的详细设计文件
2. 实际修改文件
3. 修改目的
4. 复用的现有模式
5. 已执行验证
6. 未完成项与风险

## 6. 后续衔接

编码完成后，默认继续进入：

- `5-code-review`
- `6-build-bugfix`
