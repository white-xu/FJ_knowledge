---
name: add-alarm-or-total
description: Add or modify alarms, status indicators, task totals, lifetime totals, or reporting paths in `applications/pdt/isobus_drill`. Use when the task touches `AlarmType`, `update_alarms`, `check_if_alert_*`, hopper or blockage status, task or lifetime counters, `drl_intf_get_work_*`, `drl_intf_get_life_*`, VT totals pages, or TC total synchronization.
---

# Add Alarm Or Total

先读：

- `references/workflow.md`
- `../../design_overview.md`
- `../../design_change_map.md`
- 需要 VT 时补读 `../../design_VTObjectPool.md`
- 需要 TC 时补读 `../../design_TCDDOP.md`

按下面的规则执行：

1. 先分类：VT 状态、VT 报警、任务总量、生命周期总量、VT+TC 共享总量。
2. 先定位数据生产者，再决定是否需要 `drill_isobus` 接口、EEPROM 持久化和 TC 暴露。
3. VT 报警必须同时检查报警使能、触发条件、显示对象和确认/恢复流程。
4. 总量类改动必须同时核对任务累计、生命周期累计和单位显示。
5. 完成后给出最小验证结果，至少覆盖：触发、显示、恢复、持久化或 TC 同步。

交付物必须包含：

- 数据生产者与消费者说明
- VT 或 TC 暴露路径
- 持久化判断
- 单位和缩放说明
- 最小验证结论
