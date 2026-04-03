# ISOBUS 播种机软件总体设计

## 1. 文档目标与范围

本文档面向后续维护者和 AI 编码代理，目的是在不重新全量扫代码的前提下，快速理解 `applications/pdt/isobus_drill` 目录的架构、数据流、线程模型、配置落点和高频改动入口。

本文档覆盖：

- ISOBUS 基础层
- VT 业务层
- TC/DDOP 业务层
- 配置接口层
- 控制层
- 存储层
- 电机、监测、报表、初始化模块

本文档刻意忽略：

- `applications/pdt/isobus_drill/isobus/objectpool/` 内的对象池二进制与导出文件细节
- 第三方 ISOBUS 协议栈内部实现

相关文档：

- `applications/pdt/isobus_drill/doc/design_VTObjectPool.md`
- `applications/pdt/isobus_drill/doc/design_TCDDOP.md`
- `applications/pdt/isobus_drill/doc/design_change_map.md`

## 2. 目录与模块一览

### 2.1 目录层次

```text
applications/pdt/isobus_drill
├─ isobus/                      ISOBUS C++ 业务层
│  ├─ app_isobus.*             ISOBUS 生命周期 C 接口封装
│  ├─ isobusmain.*             CAN/ECU/VT/TC 初始化入口
│  ├─ vt_application.*         VT 工作集、页面、交互、报警、总量
│  ├─ section_control_implement_sim.*  DDOP 与 TC 回调
│  └─ objectpool/              VT 对象池导出文件，文档不展开
├─ drill_comm.*                枚举、默认值、范围、通用常量
├─ drill_isobus.*              C 接口桥接层
├─ drill_ctrl.*                全局运行态、区段与速率控制
├─ drill_eeprom.*              EEPROM 布局、读取、保存、默认值
├─ drill_init.*                板级与业务初始化
├─ drill_monitor.*             漏播/堵塞监测
├─ drill_motor_drv.*           电机底层驱动
├─ drill_motor.*               电机业务控制、预加载、标定、测试
├─ drill_report.*              周期刷新、地轮速度、料箱余量、延迟保存
└─ doc/                        设计文档与项目内 skill
```

### 2.2 按职责分层

| 层级 | 核心文件 | 主要职责 |
|---|---|---|
| ISOBUS 入口层 | `app_isobus.*`, `isobusmain.*` | 创建 CAN 硬件接口、ECU NAME、Diagnostic、VTClient、TCClient |
| VT 业务层 | `vt_application.*` | 页面刷新、导航、输入处理、保存、报警、总量展示 |
| TC 业务层 | `section_control_implement_sim.*` | DDOP 构建、TC Request/Value 回调、区段与总量建模 |
| 适配接口层 | `drill_isobus.*` | 将 C++ VT/TC 与 C 控制/存储层解耦 |
| 控制层 | `drill_ctrl.*` | 工作状态机、区段控制、速率计算、统计累加 |
| 存储层 | `drill_eeprom.*` | 默认值、EEPROM 镜像、校验、保存 |
| 驱动与监测层 | `drill_motor.*`, `drill_motor_drv.*`, `drill_monitor.*` | 电机驱动、标定、预加载、堵塞漏播检测 |
| 周期刷新层 | `drill_report.*` | 地轮速度计算、料箱余量、延迟保存触发 |

## 3. AI 快速入口

### 3.1 按任务找文件

| 任务 | 优先查看文件 | 关键函数 |
|---|---|---|
| 新增/修改 VT 页面 | `isobus/vt_application.hpp`, `isobus/vt_application.cpp` | `VTClientUpdateHelper_tracked_init`, `handle_vt_key_events`, `handle_numeric_value_events`, `handle_string_value_events`, `update_DataMask`, `saveParam_DataMask`, `update_units` |
| 新增 DDOP 元素或 DDI | `isobus/section_control_implement_sim.hpp`, `isobus/section_control_implement_sim.cpp`, `isobus/vt_application.cpp` | `ddop_param_init`, `create_ddop`, `request_value_command_callback`, `value_command_callback`, `update_tc`, `update_tc_totals` |
| 新增配置项 | `drill_comm.*`, `drill_isobus.*`, `drill_eeprom.*`, `isobus/vt_application.cpp` | `DRILL_CFG_DFV_TYPE_E`, `drill_cfg_dfv`, `ISO_DRILL_CFG_*`, `drl_intf_set_*`, `saveParam_IopDM_*`, `update_IopDM_*` |
| 新增作业总量/生命周期统计 | `drill_ctrl.c`, `drill_eeprom.c`, `drill_isobus.c`, `isobus/vt_application.cpp`, `isobus/section_control_implement_sim.cpp` | `drl_ctrl_work_begin/end`, `drl_eeprom_save_work`, `drl_intf_get_work_*`, `drl_intf_get_life_*`, `update_IopDM_SetTotals_*`, `update_tc_totals` |
| 新增报警或状态图标 | `isobus/vt_application.hpp/cpp`, `drill_isobus.c`, `drill_monitor.c`, `drill_ctrl.c` | `AlarmType`, `update_alarms`, `check_if_alert_*`, `update_IopDM_Main_*` |
| 修改速率或区段控制逻辑 | `drill_ctrl.c`, `drill_isobus.c`, `isobus/vt_application.cpp`, `isobus/section_control_implement_sim.cpp` | `drl_ctrl_seed_rate`, `drl_ctrl_fert_rate`, `drl_seed_sect_ctrl_mask`, `drl_fert_sect_ctrl_mask`, `apply_section_setpoints_from_tc` |

### 3.2 最核心的全局状态

绝大多数运行态都集中在：

- `drill_ctrl.c` 中的 `DRL_INFO_S g_drl_info`

理解这个结构，基本就能理解：

- 当前是否作业
- 当前目标速率/倍率
- 区段开关状态
- 电机实时速度
- 作业统计
- EEPROM 镜像配置

## 4. 关键数据结构与所有权

### 4.1 运行态：`DRL_INFO_S`

位置：

- `applications/pdt/isobus_drill/drill_ctrl.h`

主要字段归类：

| 分类 | 代表字段 | 说明 |
|---|---|---|
| 工作状态 | `work_mode`, `work_status`, `work_begin_ts` | 控制作业启停与自动/手动模式 |
| 目标状态 | `seed_target_pct`, `seed_target_select`, `fert_target_pct`, `fert_target_select` | 当前目标档位与倍率 |
| 区段状态 | `seed_sect_mask`, `seed_sect_status`, `fert_sect_mask`, `fert_sect_status` | 当前区段配置与实时开关 |
| 电机统计 | `seed_motor_rate[]`, `fert_motor_rate[]` | 各电机最近几次速度/重量采样 |
| 作业统计 | `work_distance`, `work_seed_size`, `work_weight[]`, `work_seed_amount` | 任务总量来源 |
| 地轮速度 | `drive`, `wheel_speed` | 车速输入与轮速计算 |
| 持久化镜像 | `eeprom` | 当前 EEPROM 镜像 |

### 4.2 配置结构：`ISO_DRILL_CFG_*`

位置：

- `applications/pdt/isobus_drill/drill_isobus.h`

这些结构是 VT/TC 与底层 C 层之间的“稳定接口层”，典型包括：

- `ISO_DRILL_CFG_SECTION_S`
- `ISO_DRILL_CFG_MOTOR_SEEDER_S`
- `ISO_DRILL_CFG_MOTOR_FERTILIZER_S`
- `ISO_DRILL_CFG_PLANTER_SEED_S`
- `ISO_DRILL_CFG_FERTILIZER_S`
- `ISO_DRILL_CFG_HOPPER_S`
- `ISO_DRILL_CFG_GEOMETRY_S`
- `ISO_DRILL_CFG_SPEED_SOURCE_S`
- `ISO_DRILL_CFG_FEATLICENSE_S`

只要新增配置要跨层传递，通常都需要先考虑是否应该进入这里。

### 4.3 默认值表：`drill_cfg_dfv[]`

位置：

- `applications/pdt/isobus_drill/drill_comm.h`
- `applications/pdt/isobus_drill/drill_comm.c`

它负责三件事：

- 默认值
- 最小值
- 最大值

新增 VT 输入项时，如果需要统一范围与默认值，通常先改：

- `DRILL_CFG_DFV_TYPE_E`
- `drill_cfg_dfv[]`

### 4.4 EEPROM 镜像：`DRL_EEPROM_S`

位置：

- `applications/pdt/isobus_drill/drill_eeprom.h`

它是 `g_drl_info.eeprom` 的类型，包含：

- profile common
- implement profile
- section config
- seed/fert profile
- hopper
- lifetime work totals
- isobus active

这意味着：

- VT 页面读配置时本质上是读 `g_drl_info.eeprom`
- 保存时通常是先改镜像再触发 `drl_eeprom_save_*`

## 5. 初始化流程

### 5.1 板级预初始化

入口：

- `drill_init.c -> drill_pre_init()`

职责：

1. 注册 CAN 波特率
2. 配置 DO/DI/TMR 功能
3. 注册电机 CAN 报文解析

### 5.2 业务初始化

入口：

- `drill_init.c -> drill_post_init()`

顺序：

1. `drill_info_init()`
2. `app_can0_init()`
3. `app_can1_init()`
4. `drl_motor_init()`
5. `drill_monitor_init()`
6. `drl_report_init()`
7. `drl_ctrl_init()`
8. `isobus_comm_init()`

其中 `drill_info_init()` 会：

- 清零 `g_drl_info`
- 调 `drl_eeprom_init()`
- 做 `drl_eeprom_value_check()`
- 初始化默认档位、倍率与区段掩码

### 5.3 ISOBUS 初始化

入口：

- `app_isobus_init()`
- `Isobusmain::initialize()`

主要步骤：

1. 准备设备序列号、厂商码、ECU Identification
2. 初始化 CANHardwareInterface
3. 创建内部 ECU NAME
4. 创建 VT 和 TC partner control function
5. 初始化 DiagnosticProtocol
6. 创建并初始化 `DrillVtApplication`

## 6. 线程与周期任务

### 6.1 控制线程

入口：

- `drl_ctrl_init() -> drl_ctrl_thread()`

周期：

- 约 10 ms

职责：

- `drl_ctrl_work()`
- `drl_motor_process()`
- `drl_calib_timeout()`
- `drl_preload_timeout()`

这是底层控制的核心循环。

### 6.2 报表线程

入口：

- `drl_report_init() -> drl_report_thread()`

周期：

- 约 100 ms

职责：

- `drl_update_hopper()`
- `drl_eeprom_do_save()`
- `drl_wheel_process()`

### 6.3 ISOBUS 更新循环

入口：

- `app_isobus_update()`
- `Isobusmain::update()`
- `DrillVtApplication::update()`

VT 与 TC 在同一个 C++ 更新周期中分成两部分：

- `update_vt()`
- `update_tc()`

这一点非常重要，因为很多跨 VT/TC 的一致性逻辑都在这里做，而不是在单个页面函数中做。

## 7. 核心业务数据流

### 7.1 配置数据流

```text
drill_comm 默认值/范围
  -> drill_eeprom 默认镜像/持久化
  -> g_drl_info.eeprom
  -> drill_isobus 接口层
  -> VT/TC 页面与协议对象
```

### 7.2 VT 输入数据流

```text
VT 输入对象(IopIN/IopIS/IopOP)
  -> handle_numeric_value_events / handle_string_value_events / handle_vt_key_events
  -> saveParam_IopDM_xxx()
  -> drl_intf_set_xxx()
  -> 修改 g_drl_info / eeprom 镜像
  -> drl_eeprom_save_xxx()
```

### 7.3 TC 指令数据流

```text
TC Value Command
  -> SectionControlImplementSimulator::value_command_callback()
  -> 更新 TC 目标状态/总量/自动模式
  -> DrillVtApplication::update_tc()
  -> apply_section_setpoints_from_tc()
  -> drl_intf_ctrl_seed_sect / drl_intf_ctrl_fert_sect
  -> drill_ctrl 实际执行
```

### 7.4 运行统计数据流

```text
车速/电机/区段状态
  -> drill_ctrl 周期计算
  -> work_* 运行态累计
  -> drl_eeprom_save_work() 生命周期累计
  -> drl_intf_get_work_* / drl_intf_get_life_*
  -> VT 总量页 / TC 总量回调
```

## 8. VT 与 TC 的职责边界

### 8.1 VT 负责什么

- 页面展示
- 页面导航
- 用户输入
- 参数保存
- 报警显示
- 本地运行态可视化

### 8.2 TC 负责什么

- DDOP 结构
- TC 标准 DDI 建模
- 自动区段状态接收与回传
- TC 总量同步
- 目标速率/处方控制接收

### 8.3 控制层负责什么

- 真正的区段开关
- 目标速率计算
- 电机控制
- 作业统计

VT 和 TC 都不直接操作电机，它们都通过 `drill_isobus` 接口层间接控制。

## 9. 单位与换算约定

这个项目的一个难点不是“功能复杂”，而是“单位不统一”。AI 修改代码时必须先确认单位。

### 9.1 常见单位

| 含义 | 典型接口单位 | 代码内部常见单位 |
|---|---|---|
| 区段宽度 | mm | mm |
| 车速 | mm/s | mm/s |
| 作业距离 | `drl_intf_get_work_distance()` 返回 0.01 km | `g_drl_info.work_distance` 用 mm |
| 作业面积 | `drl_intf_get_work_area()` 返回 0.01 ha | `g_drl_info.work_seed_size` 用 dm² |
| 作业时间 | `drl_intf_get_work_duration()` 返回 min | tick 或 s |
| 播种目标率 | 0.01 s/ha | 通过株距/空间参与控制 |
| 施肥目标率 | 0.01 kg/ha | `fert_target_use` 常用 g/ha 等近似内部值 |
| 施肥重量 | getter 常见 g | `work_weight[]` 常为 0.1 g |
| 生命周期面积 | getter 常见 0.01 ha | EEPROM 中常按 m² 或 dm² 累积 |

### 9.2 改代码时的最低要求

每次新增或修改统计/配置字段，至少要回答：

1. UI 输入单位是什么
2. `drl_intf_*` 对外单位是什么
3. `g_drl_info` 内部累计单位是什么
4. EEPROM 持久化单位是什么
5. VT 显示单位与 TC DDI 单位是否一致

## 10. 高频改动入口

### 10.1 新增 VT 页面

必查：

- `vt_application.hpp`
- `vt_application.cpp`
- `doc/add_new_VT_page.txt`
- `doc/design_VTObjectPool.md`

一般至少要改：

- `VTClientUpdateHelper_tracked_init`
- `update_DataMask`
- `saveParam_DataMask`
- `update_units`
- 页面导航相关的 `handle_vt_key_events`
- 数值或字符串输入事件处理
- `update_IopDM_xxx_objects`
- `saveParam_IopDM_xxx`
- `update_units_IopDM_xxx`

### 10.2 新增配置项

最常见路径：

1. `drill_comm.h/c` 增加 DFV 与默认值
2. `drill_isobus.h` 增加配置结构字段
3. `drill_isobus.c` 增加 `drl_intf_get/set_*`
4. `drill_eeprom.h/c` 增加镜像/默认值/校验/保存
5. `vt_application.cpp` 增加页面读写

### 10.3 新增 TC/DDOP 内容

最常见路径：

1. `section_control_implement_sim.hpp` 增加模型字段
2. `ddop_param_init()` 拉底层配置
3. `create_ddop()` 加元素或 DPD
4. `request_value_command_callback()` 回读值
5. `value_command_callback()` 接收 TC 命令
6. `vt_application.cpp -> update_tc()` 做运行期同步

## 11. 风险点与常见坑

### 11.1 看起来是一个字段，实际上是多层一致性问题

例如改一个“区段宽度”或“目标速率”：

- VT 页面要改
- 控制层要改
- EEPROM 默认值要改
- TC DDOP/回调可能也要改

### 11.2 运行时与持久化不要混淆

很多 getter 读的是运行时统计，很多 setter 改的是 EEPROM 镜像。不要把“当前值”误认为“已持久化值”。

### 11.3 VT 页面改完不代表 TC 自动一致

如果改动影响：

- 区段数
- 料箱数
- 几何参数
- DDI 展示单位

通常还要考虑 `tcDDOPNeedResend` 与 DDOP 重构。

### 11.4 单位转换最容易出错

特别是：

- 0.01 ha
- dm²
- mm
- 0.01 km
- g 与 0.1 g
- 0.01 s/ha
- 0.01 kg/ha

## 12. 建议的阅读顺序

首次接手这个目录时，推荐顺序：

1. `doc/design_change_map.md`
2. `doc/design_overview.md`
3. `doc/design_VTObjectPool.md`
4. `doc/design_TCDDOP.md`
5. `drill_ctrl.h`
6. `drill_isobus.h`
7. `vt_application.hpp`
8. 具体任务对应的 `.cpp`

## 13. 结论

这个工程的核心不是“某个页面”或“某个 DDI”，而是三条稳定主线：

- `g_drl_info` 作为运行态核心
- `drill_isobus` 作为跨层接口边界
- `DrillVtApplication::update()` 作为 VT/TC 运行期同步中枢

后续无论是加页面、加总量、加报警、加 DDOP 字段，基本都可以沿这三条主线定位改动范围。
## AI Quick Start: Work And Section Control

If you only need to understand the current drill work-state / section-state flow, read this section first, then read `applications/pdt/isobus_drill/doc/design_control.md`.

### Core state model

The current implementation intentionally separates three different "working" concepts:

| Layer | Variable / API | Meaning | Owner |
|---|---|---|---|
| VT work state | `isVTShowWorking` | Whether the VT UI is currently showing "working" | `DrillVtApplication` |
| TC-SC session state | `sectionControl.get_is_working()` | Whether the current VT work session should be exposed to TC Section Control | `DrillVtApplication::sync_section_feedback_states()` |
| Local work state | `drl_intf_get_work_status()` | Whether the bottom control layer is actually in work | `drl_ctrl` / `drl_intf_work_begin()` / `drl_intf_work_end()` |

These three states must not be mixed together.

### Current control rules

1. `sectionControl.get_is_working()` is tied to `isVTShowWorking && drl_intf_get_tc_sc_enable()`.
2. `drl_intf_get_work_mode()` only determines whether TC is allowed to control sections automatically.
3. TC `setpoint` is applied only when all of the following are true:
   - TC-SC is enabled
   - VT is in working state
   - `sectionControl.get_is_working()` is true
   - work mode is `DRL_MODE_AUTO`
   - `TCClientInterface.get_is_task_active()` is true
   - local bottom layer is already in work
4. If TC-SC is enabled, VT is working, work mode is auto, but TC task is not active, then all sections must be forced closed.
5. In manual mode, section state is controlled only by local manual operations. TC `setpoint` must not overwrite manual section state.

### Key code entry points

| Area | File | Key functions |
|---|---|---|
| VT/local work flow | `applications/pdt/isobus_drill/isobus/vt_application.cpp` | `work_start()`, `work_end()`, `work_check()` |
| TC state machine | `applications/pdt/isobus_drill/isobus/vt_application.cpp` | `update_tc()`, `sync_section_feedback_states()`, `apply_section_setpoints_from_tc()` |
| TC section model | `applications/pdt/isobus_drill/isobus/section_control_implement_sim.cpp` | `value_command_callback()`, `get_section_actual_state()`, `set_section_switch_state()` |
| Bottom work control | `applications/pdt/isobus_drill/drill_isobus.c` | `drl_intf_work_begin()`, `drl_intf_work_end()`, `drl_intf_get_work_status()` |

### Practical reading order

1. Read `design_control.md` sections "Three-layer state model" and "Main work flows".
2. Read `DrillVtApplication::work_start()`, `work_end()`, `update_tc()`.
3. Read `sync_section_feedback_states()` to understand how VT/TC/local state is synchronized.
4. Read `SectionControlImplementSimulator::value_command_callback()` to understand where TC setpoint enters the system.
5. Read `update_IopDM_Main_ActualSectionStatus()` to understand how the main page renders actual section status.

### Most important invariant

`setpoint` is a TC target, not the final displayed actual state. The actual section state shown on VT and reported by the simulator tracks local section switch / actual feedback, not TC target intent.
