# TC/DDOP 扩展工作流

## 1. 适用范围

用于新增或调整以下内容：

- DDOP 结构元素
- DDI 映射
- TC 读值/写值回调
- 目标速率、总量、区段控制同步
- 几何参数、料箱、区段数量变化

## 2. 关键代码入口

- `isobus/section_control_implement_sim.cpp:108` `ddop_param_init()`
- `isobus/section_control_implement_sim.cpp:211` `update_geometry_with_offsets()`
- `isobus/section_control_implement_sim.cpp:590` `set_target_rateTC()`
- `isobus/section_control_implement_sim.cpp:997` `set_totals()`
- `isobus/section_control_implement_sim.cpp:1240` `create_ddop()`
- `isobus/section_control_implement_sim.cpp:1948` `default_process_data_request_callback()`
- `isobus/section_control_implement_sim.cpp:2106` `request_value_command_callback()`
- `isobus/section_control_implement_sim.cpp:2438` `value_command_callback()`
- `isobus/vt_application.cpp:2719` `update_tc()`
- `isobus/vt_application.cpp:2964` `sync_section_switch_states_to_tc()`
- `isobus/vt_application.cpp:2981` `apply_section_setpoints_from_tc()`
- `isobus/vt_application.cpp:3042` `update_tc_totals()`

## 3. 固定改动顺序

1. 先确认新增的是结构、属性还是运行期过程数据。
2. 在 `section_control_implement_sim.hpp` 补模型字段或缓存。
3. 在 `ddop_param_init()` 从 `drl_intf_get_*` 拉取底层配置。
4. 在 `create_ddop()` 补 Device、Boom、Section、Bin、Property 或 Process Data。
5. 在 `request_value_command_callback()` 中补读值逻辑。
6. 在 `value_command_callback()` 中补写值逻辑。
7. 写值如果要驱动真实控制，继续补 `update_tc()` 或相关同步函数。
8. 如果涉及总量或目标速率，补 `set_totals()` / `set_target_rateTC()` / `update_tc_totals()`。
9. 评估 DDOP 结构是否变化，必要时触发重发。

## 4. 结构变化与运行值变化的区别

结构变化通常包括：

- 区段数、料箱数变化
- 几何尺寸变化
- 新增 DDI 节点或新的元素层级

这类变化通常要求重新构建 DDOP，并检查旧缓存是否失效。

运行值变化通常包括：

- 当前目标速率
- 当前区段开关
- 当前总量累计

这类变化通常只要更新回调与运行时同步，不一定重建 DDOP。

## 5. 回调实现约束

- `request_value_command_callback()` 返回的值必须来自当前运行态或持久态的唯一来源。
- `value_command_callback()` 写入后不能只改模拟缓存，必须确认是否要落到 `drill_isobus` 接口和底层控制。
- 如果 TC 写入的值会反映到 VT，必须在 `update_tc()` 周期内让 VT 能读回同一份状态。

## 6. 常见漏改

- `create_ddop()` 增了元素，但 `request_value_command_callback()` 没有读值
- TC 可以写目标速率，但底层控制没有消费这个值
- VT 与 TC 使用不同单位或不同缩放比例
- 区段状态回传漏掉 `sync_section_switch_states_to_tc()`
- 改了几何参数但没有触发 DDOP 重建

## 7. 最小验证

1. TC 能读取新增值
2. TC 写入后底层状态确实变化
3. VT 页面能看到同一份变化
4. 涉及区段时，回传状态与实际状态一致
5. 涉及总量时，任务累计和生命周期累计都符合预期
6. 涉及结构变化时，重连或重发后 DDOP 正确更新
