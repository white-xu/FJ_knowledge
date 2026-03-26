# ISOBUS 播种机变更地图

## 1. 文档目标

本文档提供“按变更类型找代码”的快速地图，帮助维护者或 AI 在不全量重扫代码的前提下，快速定位需要联动修改的模块、函数和验证点。

建议与以下文档配合阅读：

- `design_overview.md`：整体架构、数据流、所有权边界
- `design_VTObjectPool.md`：VT 页面、对象命名、事件与刷新链路
- `design_TCDDOP.md`：TC/DDOP 建模、DDI、回调和同步链路

## 2. 先判断你在改哪一类问题

| 变更类型 | 先看文件 | 核心函数/区域 | 常见漏改点 |
|---|---|---|---|
| 新增或改 VT 页面 | `isobus/vt_application.hpp/.cpp` | `VTClientUpdateHelper_tracked_init`、`handle_vt_key_events`、`handle_numeric_value_events`、`handle_string_value_events`、`update_DataMask`、`saveParam_DataMask`、`update_units` | 只改页面刷新，漏掉保存、单位刷新、事件分发、页面切换 |
| 新增配置项 | `drill_comm.*`、`drill_isobus.*`、`drill_eeprom.*`、`isobus/vt_application.cpp` | `DRILL_CFG_DFV_TYPE_E`、`drill_cfg_dfv[]`、`drl_intf_get/set_*`、`drl_eeprom_init_default_*`、`drl_eeprom_value_check` | 默认值和范围有了，但 EEPROM、界面保存或接口层没补齐 |
| 新增 DDOP/DDI/TC 变量 | `isobus/section_control_implement_sim.hpp/.cpp`、`isobus/vt_application.cpp` | `ddop_param_init`、`create_ddop`、`request_value_command_callback`、`value_command_callback`、`update_tc`、`update_tc_totals` | 只建 DDOP，不补请求/写入回调；或运行期改了但 DDOP 未标记重发 |
| 新增报警或总量 | `drill_ctrl.c`、`drill_report.c`、`drill_monitor.c`、`drill_isobus.c`、`isobus/vt_application.cpp` | `update_alarms`、`check_if_alert_*`、`update_units_IopDM_SetTotals_*`、`update_tc_totals`、`drl_intf_get_work_*`、`drl_intf_get_life_*` | 只在 VT 上显示，漏掉数据源、持久化或 TC 暴露 |
| 调整区段控制/目标速率 | `drill_ctrl.c`、`drill_isobus.c`、`isobus/vt_application.cpp`、`isobus/section_control_implement_sim.cpp` | `drl_intf_ctrl_seed_sect`、`drl_intf_ctrl_fert_sect`、`apply_section_setpoints_from_tc`、`sync_section_switch_states_to_tc`、`set_target_rateTC` | VT、TC、控制层三端状态不一致 |
| 调整作业统计/生命周期累计 | `drill_ctrl.c`、`drill_eeprom.c`、`drill_isobus.c`、`isobus/vt_application.cpp`、`isobus/section_control_implement_sim.cpp` | `drl_ctrl_work_begin`、`drl_ctrl_work_end`、`drl_eeprom_save_work`、`update_tc_totals` | 任务累计和生命周期累计单位不一致 |

## 3. 高价值入口函数

下列函数几乎覆盖了大部分业务变更入口。

### 3.1 VT 入口

- `DrillVtApplication::VTClientUpdateHelper_tracked_init()`
  - 注册页面与软键掩码的跟踪关系
- `DrillVtApplication::handle_vt_key_events()`
  - 页面导航、按钮行为、保存触发、软键操作
- `DrillVtApplication::handle_numeric_value_events()`
  - 数值输入对象事件
- `DrillVtApplication::handle_string_value_events()`
  - 文本输入对象事件
- `DrillVtApplication::update_DataMask()`
  - 按页面刷新对象值
- `DrillVtApplication::saveParam_DataMask()`
  - 按页面保存当前输入
- `DrillVtApplication::update_units()`
  - 按页面刷新单位相关对象

### 3.2 TC 入口

- `SectionControlImplementSimulator::ddop_param_init()`
  - 从底层配置拉取区段、料箱、几何参数
- `SectionControlImplementSimulator::create_ddop()`
  - 真正构建 DDOP 结构
- `SectionControlImplementSimulator::request_value_command_callback()`
  - TC 读值回调
- `SectionControlImplementSimulator::value_command_callback()`
  - TC 写值回调
- `DrillVtApplication::update_tc()`
  - VT/TC 运行期同步中心
- `DrillVtApplication::update_tc_totals()`
  - TC 任务累计/生命周期累计回写

### 3.3 配置与持久化入口

- `drill_comm.c -> drill_cfg_dfv[]`
  - 默认值、最小值、最大值
- `drill_eeprom.c -> drl_eeprom_init_default_*()`
  - EEPROM 默认镜像
- `drill_eeprom.c -> drl_eeprom_value_check()`
  - 越界修正
- `drill_isobus.c -> drl_intf_get/set_*()`
  - 跨层稳定接口

## 4. 变更配方一：新增 VT 页面

参考模板：

- 首选 `IopDM_SetSection`
- 其次选择业务最接近的 `IopDM_SetSeed`、`IopDM_SetFertilizer`、`IopDM_SetGeometry`

操作顺序：

1. 先确认对象池已经生成页面、对象 ID 和宏定义。
2. 在 `vt_application.hpp` 声明该页面对应的刷新、保存、单位刷新函数。
3. 在 `VTClientUpdateHelper_tracked_init()` 中注册该页面与软键掩码的跟踪关系。
4. 在 `handle_vt_key_events()` 中接入页面跳转、确认、返回、增减等按钮逻辑。
5. 在 `handle_numeric_value_events()` 和 `handle_string_value_events()` 中接入页面输入事件。
6. 在 `update_DataMask()` 中把新页面分发到 `update_IopDM_xxx_objects()`。
7. 在 `saveParam_DataMask()` 中把新页面分发到 `saveParam_IopDM_xxx()`。
8. 在 `update_units()` 中把新页面分发到 `update_units_IopDM_xxx()`。
9. 实现 `update_IopDM_xxx_objects()`，从 `drl_intf_get_*` 或缓存对象读取数据并刷新对象值。
10. 实现 `saveParam_IopDM_xxx()`，把输入值写入 `drl_intf_set_*`，必要时触发 EEPROM 保存。
11. 实现 `update_units_IopDM_xxx()`，同步单位文本、比例、显示格式。
12. 检查功能标签、页面枚举、对象跳转是否有重复或遗漏。

最容易漏掉的点：

- 新页面能打开，但保存后不落到 EEPROM
- 页面切回后值被旧缓存覆盖
- 修改单位页面后，新页面不刷新单位
- 同一个对象 ID 在多个事件分支被重复处理

## 5. 变更配方二：新增配置项

先判断配置所有权：

- 是否属于 `profile_common`
- 是否属于 seed/fert profile
- 是否属于 section 配置
- 是否属于 hopper、geometry、speed source、other、license
- 是否仅运行期有效，不需要持久化

推荐顺序：

1. 在 `drill_comm.h/c` 增加枚举、默认值和范围。
2. 在 `drill_isobus.h` 的 `ISO_DRILL_CFG_*` 结构中增加字段。
3. 在 `drill_isobus.c` 增加 `drl_intf_get_*` / `drl_intf_set_*`。
4. 在 `drill_eeprom.h/c` 增加镜像字段、默认初始化、越界检查、保存函数。
5. 在 `vt_application.cpp` 对应页面补充读写和单位刷新。
6. 如果该配置直接影响控制行为，再补 `drill_ctrl.c` 或 `drill_report.c` 的实际消费逻辑。
7. 如果该配置影响 DDOP 几何、区段或 DDI，则继续补 TC 同步逻辑。

最容易漏掉的点：

- 只改接口结构，不改 EEPROM 校验
- 默认值在 `drill_cfg_dfv[]` 和 EEPROM 默认初始化中不一致
- VT 显示值使用一种单位，控制层消费的是另一种单位
- 某个 profile 切换后旧值被沿用

## 6. 变更配方三：新增 DDOP/DDI/TC 交互

先判断是哪种改动：

- 仅新增运行期值
- 新增结构元素，例如 Device、Boom、Section、Bin
- 新增 DDI 映射
- 调整自动区段控制行为

推荐顺序：

1. 在 `section_control_implement_sim.hpp` 增加运行模型字段。
2. 在 `ddop_param_init()` 中从 `drl_intf_get_*` 拉配置，补齐宽度、偏移、目标、累计初值。
3. 在 `create_ddop()` 中补 Device Element、Process Data 或 Property。
4. 在 `request_value_command_callback()` 中增加读值逻辑。
5. 在 `value_command_callback()` 中增加 TC 写值逻辑。
6. 如果写值需要真正落到底层控制，则补 `DrillVtApplication::update_tc()` 及相关同步函数。
7. 如果新增的是总量、目标速率或区段目标，检查 `update_tc_totals()`、`set_target_rateTC()`、`apply_section_setpoints_from_tc()`。
8. 如果 DDOP 结构变化，检查是否需要拉起 `tcDDOPNeedResend` 触发重发。

最容易漏掉的点：

- DDOP 建模和运行期缓存不一致
- TC 可以写，但 VT 未读取同一份状态
- 区段数量、料箱数量或几何改变后，旧 DDOP 仍在使用
- DDI 单位和 VT 单位不一致

## 7. 变更配方四：新增报警、状态或总量

先分类：

- VT 纯显示状态
- VT 报警
- VT + EEPROM 生命周期总量
- VT + TC 暴露总量

推荐顺序：

1. 确认数据生产者在 `drill_ctrl.c`、`drill_report.c`、`drill_monitor.c` 还是电机模块。
2. 如果需要跨层暴露，先补 `drill_isobus.c` 的 getter。
3. 如果要持久化生命周期值，补 `drill_eeprom.c` 保存逻辑。
4. 如果是 VT 报警，补 `AlarmType`、报警对象构造、`check_if_alert_*()`、`update_alarms()`、相关显示对象。
5. 如果是 VT 总量，补 `update_IopDM_SetTotals_*()` 和单位刷新。
6. 如果要暴露给 TC，补 `update_tc_totals()` 和 DDOP 对应 DDI。

最容易漏掉的点：

- 运行期统计有了，但生命周期累计没保存
- 报警使能配置存在，但 `update_alarms()` 未启用
- 总量单位在 VT 和 TC 间不一致
- 只刷新数值，不刷新单位标签和格式

## 8. 变更配方五：修改区段控制或目标速率

这类改动通常跨 VT、TC、控制层三端，不要局部修改。

最小检查路径：

1. 底层控制目标值来源是否变化
2. `drl_intf_ctrl_seed_sect()` / `drl_intf_ctrl_fert_sect()` 是否仍为唯一执行入口
3. `apply_section_setpoints_from_tc()` 是否需要调整
4. `sync_section_switch_states_to_tc()` 是否仍能正确回传状态
5. VT 主页面和设置页面是否显示同一份状态
6. 自动/手动模式切换时是否存在旧目标残留

## 9. 最小验证清单

任何业务改动完成后，至少做下面的核查：

1. 启动初始化链路是否能把默认值装载到 `g_drl_info.eeprom`
2. VT 页面打开时是否能显示正确值
3. VT 保存后重新进入页面，值是否保持
4. 断电重启后需要持久化的值是否仍在
5. 单位切换后所有相关页面是否同步刷新
6. 若涉及 TC，TC 读值、写值、状态回传是否一致
7. 若涉及区段或总量，运行 1 个完整作业周期后累计量是否增长正确
8. 若涉及报警，报警触发、确认、恢复三态是否正确

## 10. AI 执行建议

AI 在接到需求后，建议先完成这四步：

1. 用本文件把需求归类到一种变更模板。
2. 再读对应专题文档：VT 读 `design_VTObjectPool.md`，TC 读 `design_TCDDOP.md`。
3. 搜相似实现，优先复用现有页面或已有 DDI 的写法，不重新发明模式。
4. 输出修改方案时按“数据源 -> 接口层 -> 页面/TC -> 持久化 -> 单位 -> 验证”顺序检查，避免局部补丁。
