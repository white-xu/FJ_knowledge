# 播种机作业流与区段控制设计

## 1. 文档目标

本文档用于说明当前播种机项目中，围绕作业状态与区段状态的控制流设计，重点梳理以下几类状态之间的关系：

- VT 作业态
- TC-SC 会话态
- 本地底层作业态
- 手动区段状态
- TC 下发的 setpoint 状态
- 主页面展示的实际区段状态

目标是让维护者和 AI 在不重新通读整套代码的情况下，也能快速理解当前状态机和控制边界。

## 2. 范围

本文档主要覆盖以下代码文件：

- `applications/pdt/isobus_drill/isobus/vt_application.cpp`
- `applications/pdt/isobus_drill/isobus/vt_application.hpp`
- `applications/pdt/isobus_drill/isobus/section_control_implement_sim.cpp`
- `applications/pdt/isobus_drill/drill_isobus.c`

本文档聚焦于作业状态、区段状态以及 TC-SC 控制流，不展开 DDOP 结构细节、对象池页面细节和所有 VT 页面逻辑。

## 3. 三层作业状态模型

当前实现里，明确区分了三种不同含义的“作业中”：

| 层级 | 变量 / 接口 | 含义 | 写入位置 |
|---|---|---|---|
| VT 作业态 | `isVTShowWorking` | VT 界面当前是否处于“作业中”展示状态 | `work_start()`、`work_end()` |
| TC-SC 会话态 | `sectionControl.get_is_working()` | 当前这次 VT 作业是否需要作为 TC-SC 作业会话暴露给 TC | `sync_section_feedback_states()` |
| 本地底层作业态 | `drl_intf_get_work_status()` | 底层控制当前是否真实处于作业中 | `drl_intf_work_begin()`、`drl_intf_work_end()` |

这三层状态有关联，但绝对不能混为一谈。

### 3.1 VT 作业态

`isVTShowWorking` 表示：

- 用户已经从 VT 进入作业
- VT 页面应按“作业中”逻辑刷新
- 作业相关检查和状态刷新继续运行

它不表示：

- TC 当前一定可以应用 setpoint
- 底层控制一定已经开始作业
- 区段当前一定已经打开

### 3.2 TC-SC 会话态

`sectionControl.get_is_working()` 表示：

- 当前这次作业会话需要暴露给 TC-SC
- TC 可以基于这次会话读取作业状态和区段状态

它当前被有意绑定在以下条件上：

- `isVTShowWorking`
- `drl_intf_get_tc_sc_enable()`

它当前不直接绑定以下条件：

- 当前是手动模式还是自动模式
- TC task 当前是否 active
- 底层当前是否已经真实开始作业

### 3.3 本地底层作业态

`drl_intf_get_work_status()` 才是底层最终事实：

- 电机 / 控制环是否已经处于作业中
- 区段输出当前是否具备实际控制意义

这个状态由以下接口驱动：

- `drl_intf_work_begin()`
- `drl_intf_work_end()`

## 4. 相关变量与职责

| 变量 / 接口 | 所属层级 | 含义 | 备注 |
|---|---|---|---|
| `isVTShowWorking` | VT | VT 页面级作业状态 | 面向界面 |
| `sectionControl.get_is_working()` | TC 会话 | 暴露给 TC-SC 的作业会话状态 | 由 `sync_section_feedback_states()` 同步 |
| `sectionControl.get_section_switch_state()` | 本地区段缓存 | 本地/手动区段状态缓存，同时也作为实际区段状态缓存 | 应与底层一致 |
| `sectionControl.get_section_setpoint_state()` | TC 目标缓存 | TC server 下发的区段目标状态 | 只是目标，不是最终展示 |
| `drl_intf_get_work_mode()` | 模式 | 手动 / 自动 | 只决定 TC 是否可接管区段 |
| `drl_intf_get_tc_sc_enable()` | 功能开关 | 是否启用 TC-SC | 决定是否存在 TC-SC 会话 |
| `TCClientInterface.get_is_task_active()` | TC 运行态 | TC task 是否 active | 仅在 TC 自动区段控制路径中有意义 |
| `drl_intf_get_work_status()` | 本地运行态 | 底层是否真实处于作业中 | 用于实际显示与 setpoint 应用判定 |

## 5. 核心设计规则

当前设计遵循以下规则：

1. `sectionControl.get_is_working()` 与 TC-SC 使能和 VT 作业态相关，不与工作模式直接绑定。
2. `drl_intf_get_work_mode()` 只决定 TC 是否允许自动接管区段控制。
3. TC `setpoint` 只有在以下条件全部满足时才允许应用到本地区段：
   - `drl_intf_get_tc_sc_enable() != 0`
   - `isVTShowWorking == true`
   - `sectionControl.get_is_working() == true`
   - `drl_intf_get_work_mode() == DRL_MODE_AUTO`
   - `TCClientInterface.get_is_task_active() == true`
   - `drl_intf_get_work_status() != 0`
4. 当 TC-SC 使能、当前会话处于自动模式、但 TC task 不 active 时，所有区段必须被强制关闭。
5. 在手动模式下，区段状态只能由本地手动操作控制，TC setpoint 不能覆盖手动区段状态。
6. 主页面展示的实际区段状态必须基于本地实际状态，而不是基于 TC 目标状态。

## 6. 同步函数

## 6.1 `sync_section_feedback_states()`

这个函数是 VT / TC 状态与底层状态之间的桥梁。

它主要做三类同步：

1. TC 会话态同步
   - `sectionControl.set_is_working(isVTShowWorking && sectionControl.get_is_tc_sc_enable())`
2. 模式 / boom 作业态同步
   - 通过 `drl_intf_get_work_mode()` 同步 `set_is_mode_auto()`
   - 通过 `drl_intf_get_work_status()` 同步 `set_is_boom_working()`
3. 区段实际缓存同步
   - seed boom 的区段状态来自 `drl_intf_get_seed_sect_status()`
   - fert boom 的区段状态来自 `drl_intf_get_fert_sect_status()`

之所以这次状态机能稳定下来，核心就在于这个函数把以下场景串起来了：

- 开始作业
- 结束作业
- TC 周期刷新
- 主页面刷新
- 作业过程中切换工作模式

## 6.2 `apply_section_setpoints_from_tc()`

这个函数只负责一件事：把 TC 的区段目标状态应用到底层本地区段输出。

它只能在 TC 自动控制路径下执行：

- TC-SC 会话存在
- 当前模式是自动
- TC task active
- 底层本地已经处于作业中

它的输入与输出是：

- 输入：`sectionControl.get_section_setpoint_state()`
- 输出：`drl_intf_ctrl_seed_sect()` / `drl_intf_ctrl_fert_sect()`

应用完成后，会再次调用 `sync_section_feedback_states()`，把底层真实状态同步回缓存。

## 6.3 `close_all_sections_for_tc_inactive()`

这个函数是 setpoint 应用路径的反向控制路径。

它只在以下条件下允许执行：

- TC-SC 会话存在
- 当前模式是自动
- TC task 不 active

它的作用是：

- 保留 VT 当前作业会话
- 保留 TC 会话态
- 但由于 TC 自动控制当前没有有效任务，强制关闭本地全部区段

这个函数绝对不能在手动模式下调用。

## 7. 主作业流程

## 7.1 空闲态

初始预期状态：

- `isVTShowWorking == false`
- 本地底层不作业
- `sectionControl.get_is_working() == false`
- 所有区段关闭

## 7.2 手动模式开始作业

入口条件：

- 用户在 VT 点击开始作业
- `drl_intf_get_work_mode() == DRL_MODE_MANUAL`

流程：

1. `work_start()` 先把 `isVTShowWorking = true`
2. `work_start()` 判断当前是否启用 TC-SC
3. 如果启用了 TC-SC，则设置 `sectionControl.set_is_working(true)`，使当前作业会话暴露给 TC
4. 因为当前是手动模式，直接调用 `drl_intf_work_begin()`
5. 再通过 `sync_section_feedback_states()` 同步：
   - TC 会话态
   - 当前模式
   - 本地作业态
   - 本地区段缓存

结果：

- VT 进入作业中
- 底层真实进入作业中
- 区段仍由手动控制
- 如果 TC-SC 已启用，则 TC 能看到这次作业会话
- 但 TC setpoint 仍然不能覆盖区段

## 7.3 自动模式开始作业且 TC-SC 使能

入口条件：

- 用户在 VT 点击开始作业
- `drl_intf_get_work_mode() == DRL_MODE_AUTO`
- `drl_intf_get_tc_sc_enable() != 0`

流程：

1. `work_start()` 设置 `isVTShowWorking = true`
2. `sectionControl.set_is_working(true)`，建立 TC-SC 作业会话
3. 如果 `TCClientInterface.get_is_task_active()` 为 true，则调用 `drl_intf_work_begin()`
4. 如果 task 不 active，则此时不启动底层作业
5. 最后调用 `sync_section_feedback_states()` 刷新当前缓存

结果：

- VT 进入作业中
- TC-SC 会话已经建立
- 底层是否开始作业取决于 TC task 是否 active

## 7.4 TC 周期更新

入口：

- `DrillVtApplication::update()` 调用 `update_tc()`

`update_tc()` 是当前 TC 侧主状态机。

### 分支 A：TC-SC 未使能

- 清除 TC-SC 暴露作业态
- 直接返回

### 分支 B：TC 已连接且 task active

如果 `is_tc_auto_control_enabled()` 为 true：

1. 如果底层尚未开始作业，则调用 `drl_intf_work_begin()`
2. 然后调用 `apply_section_setpoints_from_tc()`

这意味着：

- 只有自动模式下，TC 才拥有区段输出控制权
- 手动模式下，TC task active 也不会覆盖手动区段状态

### 分支 C：TC 已连接但 task inactive

如果 `should_force_sections_off_for_tc_inactive()` 为 true：

1. 保留 VT 作业态
2. 保留 TC 会话态
3. 强制关闭全部本地区段

这样可以避免两个历史问题：

- 会话其实只是“任务不激活”，却被误判成“作业结束”
- TC 没有任务时，本地区段仍然保持绿色或开启状态

## 7.5 结束作业

入口：

- 用户在 VT 点击结束作业

流程：

1. `work_end()` 先切换 VT softkey 到 stop
2. 设置 `isVTShowWorking = false`
3. 清除 `sectionControl.get_is_working()`
4. 清空 TC setpoint 缓存
5. 清空本地区段缓存
6. 最后调用 `drl_intf_work_end()`

关键点：

- 底层 `drl_intf_work_end()` 后续已经带有关闭所有区段的逻辑
- 因此 `work_end()` 自己的重点是先把 VT / TC / 缓存状态清干净，再结束底层作业

这样的顺序可以避免之前出现过的“刚结束作业，TC 又立即把底层重新唤醒”的问题。

## 7.6 作业中切换工作模式

工作模式切换本身不直接启动或结束作业会话。

当前设计是：

- `sync_section_feedback_states()` 保证 `sectionControl.set_is_mode_auto()` 始终跟随 `drl_intf_get_work_mode()`
- 后续由 `update_tc()` 决定当前 TC 是否可以接管区段

这样处理的原因是：

- 用户可能在已经开始作业之后切换模式
- 模式切换不能破坏已有 VT 会话，也不能丢失 TC-SC 会话语义

## 8. TC Setpoint 流程

TC setpoint 路径被拆成两个阶段。

### 阶段 1：TC 接收目标状态

`SectionControlImplementSimulator::value_command_callback()` 会接收：

- `SetpointCondensedWorkState...`

然后把 TC 目标状态写入：

- `detSections[].setpointState`
- 对外等价接口：`sectionControl.get_section_setpoint_state()`

这一阶段只是在缓存 TC 意图，并不代表本地区段已经发生了实际变化。

### 阶段 2：VT 决定是否落地到底层

随后，`update_tc()` 会根据当前状态机判断，决定是否调用 `apply_section_setpoints_from_tc()`。

只有在满足自动模式和 task active 等条件后，TC 目标才会真正变成底层控制输出。

这个拆分是有意设计的：

- callback 层负责保存 TC 意图
- VT 控制层负责判断这个意图当前是否允许生效

## 9. 手动区段状态与 TC Setpoint 状态

这两类状态职责不同：

| 状态 | 含义 | 使用位置 |
|---|---|---|
| `section switch state` | 本地实际/手动区段状态缓存 | VT 实际显示、实际区段上报 |
| `section setpoint state` | TC 区段目标意图缓存 | 仅在 TC 自动区段控制时使用 |

最重要的规则是：

- 实际显示不能直接由 setpoint 推导

因此当前 `SectionControlImplementSimulator::get_section_actual_state()` 返回的是 `switchState`，而不是 `setpointState`。

## 10. 主页面实际区段显示

主页面区段状态由 `update_IopDM_Main_ActualSectionStatus()` 周期刷新。

当前展示规则：

1. 区段开启且正常：绿色
2. 区段关闭：灰色
3. 堵种：红色
4. 电机断联：红色

实现原则：

1. 先判断底层当前是否真实处于作业中
2. 再判断当前本地区段开关状态是否为开
3. 最后叠加堵种 / 电机断联故障判断

这样可以避免以下错误显示：

- 已经结束作业，但区段仍然显示绿色
- TC task inactive 后，区段仍然沿用之前的绿色状态

## 11. 决策矩阵

| TC-SC 使能 | VT 作业态 | 工作模式 | TC task active | 本地作业态 | 区段控制所有权 |
|---|---|---|---|---|---|
| 否 | false | 手动/自动 | 任意 | false | 无 |
| 否 | true | 手动 | true/false | true | 本地手动 |
| 是 | true | 手动 | true/false | true | 本地手动 |
| 是 | true | 自动 | false | false/true | 强制全关区段 |
| 是 | true | 自动 | true | false | 先启动本地作业，再由 TC 接管 |
| 是 | true | 自动 | true | true | TC setpoint 控制 |

## 12. 关键不变量

后续修改时，必须保持以下不变量不被破坏：

1. `isVTShowWorking` 是 VT/UI 状态，不是底层真实状态。
2. `sectionControl.get_is_working()` 表示 TC-SC 会话暴露态，不等于“当前是自动模式”。
3. `drl_intf_get_work_mode()` 只决定区段控制权归属。
4. `TCClientInterface.get_is_task_active()` 只在 TC 自动控制路径下有意义。
5. `setpointState` 是 TC 目标意图，不是最终实际显示。
6. 主页面区段实际状态必须来自本地实际状态。

## 13. 常见回归模式

### 13.1 结束作业后被立即重新唤醒

错误模式：

- `work_end()` 清状态顺序不对
- TC 周期刷新仍然读到旧的作业会话
- TC task active 分支再次调用 `drl_intf_work_begin()`

### 13.2 手动模式被 TC setpoint 覆盖

错误模式：

- 未检查自动模式就直接应用 setpoint
- 仅因为 TC task active 就让 TC 接管区段

### 13.3 手动开始作业后丢失 TC 会话语义

错误模式：

- 把 `sectionControl.get_is_working()` 绑定到自动模式
- 后续作业中切换到自动模式时，TC-SC 无法正确接续

### 13.4 停止作业后主页面仍然是绿色

错误模式：

- 实际显示直接拿 setpoint 计算
- 忽略 `drl_intf_get_work_status()`

## 14. 后续改动建议阅读顺序

修改这一块逻辑前，建议按以下顺序阅读：

1. `design_overview.md`
2. 本文档
3. `vt_application.hpp` 中状态辅助函数声明
4. `work_start()`
5. `work_end()`
6. `update_tc()`
7. `sync_section_feedback_states()`
8. `apply_section_setpoints_from_tc()`
9. `section_control_implement_sim.cpp` 中 callback 与 actual-state 相关实现

## 15. 总结

理解当前设计的关键在于，把下面几个问题分开：

- VT 作业态回答的是：“用户是否已经进入了一次作业会话？”
- TC-SC 会话态回答的是：“这次作业是否需要暴露给 TC？”
- 本地底层作业态回答的是：“底层现在是否真的在作业？”
- 工作模式回答的是：“当前区段控制权归谁？”
- TC task active 回答的是：“TC 自动控制当前是否可以真正驱动区段？”

只要这些问题始终分层清楚，整个播种机的作业流和区段控制流就会保持可理解、可维护、可扩展。
