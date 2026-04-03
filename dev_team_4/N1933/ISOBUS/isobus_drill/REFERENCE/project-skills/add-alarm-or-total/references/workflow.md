# 报警与总量扩展工作流

## 1. 适用范围

用于新增或调整以下内容：

- VT 报警
- 主页面状态图标或状态值
- 任务总量
- 生命周期总量
- 需要同步到 TC 的累计值

## 2. 关键代码入口

### 2.1 报警

- `isobus/vt_application.cpp:205` 附近的 `alarms[...] = Alarm(...)`
- `isobus/vt_application.cpp:6319` `update_alarms()`
- `isobus/vt_application.cpp:6408` 到 `6463` 的 `check_if_alert_*()`
- `isobus/vt_application.cpp:753` `alarms_acknowledge()`

### 2.2 总量

- `drill_ctrl.c:955` `drl_ctrl_work_begin()`
- `drill_ctrl.c:1030` `drl_ctrl_work_end()`
- `drill_isobus.c` 中 `drl_intf_get_work_*` / `drl_intf_get_life_*`
- `isobus/vt_application.cpp:6780` `update_units_IopDM_SetTotals_TaskTotals()`
- `isobus/vt_application.cpp:6796` `update_units_IopDM_SetTotals_LifeTimeTotals()`
- `isobus/vt_application.cpp:6912` 到 `6929` 的 VT 总量刷新
- `isobus/vt_application.cpp:3042` `update_tc_totals()`

### 2.3 生产者

- `drill_ctrl.c`：作业开始/结束、面积、距离、播种量、肥量累计
- `drill_report.c`：料箱余量、轮速、定时保存
- `drill_monitor.c`：漏播、堵塞、从机状态

## 3. 固定改动顺序

1. 先判断这是状态、报警还是累计量。
2. 确认真实数据源位于哪个模块。
3. 如果需要跨层访问，先补 `drill_isobus.c` getter。
4. 如果需要生命周期持久化，补 `drill_eeprom.c`。
5. 如果是 VT 报警，补 `AlarmType`、报警构造、`check_if_alert_*()`、`update_alarms()` 和显示对象。
6. 如果是 VT 总量，补 totals 页面刷新和单位函数。
7. 如果需要同步到 TC，补 `update_tc_totals()` 以及 DDOP/DDI 映射。

## 4. 报警实现约束

- 每个报警都要明确触发条件、使能条件、显示对象和恢复条件。
- 报警不是单纯的布尔灯，需要区分未确认、已确认、已恢复。
- 如果用户可配置报警开关，要核对该开关是否真的驱动 `Alarm::set_enabled()`。

## 5. 总量实现约束

- 任务累计一般在当前作业周期内清零并重新累计。
- 生命周期累计一般通过 EEPROM 保存，不在作业开始时清零。
- 同一总量如果同时显示在 VT 和 TC，单位必须统一。

## 6. 常见漏改

- VT 页面对象刷新了，但底层 getter 没有真实数据
- 报警已定义，但没有加入 `update_alarms()`
- 生命周期累计只在内存里增长，未保存 EEPROM
- TC 总量有值，但 VT totals 页面没同步
- 单位标签和数值缩放不一致

## 7. 最小验证

1. 人工制造触发条件，确认状态或报警能出现
2. 报警确认后 UI 状态符合预期
3. 触发消失后报警能恢复
4. 总量在一次完整作业中能增长
5. 断电重启后生命周期总量仍在
6. 若同步 TC，TC 读到的值与 VT 一致
