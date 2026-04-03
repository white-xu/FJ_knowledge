# ISOBUS TC DDOP 与任务控制设计

## 1. 文档目标与范围

本文档面向 TC/DDOP 相关改动，说明：

- `section_control_implement_sim.*` 如何建模设备、Boom、Bin、Section
- DDOP 由哪些底层配置驱动生成
- TC Request/Value 回调如何与本地控制层和统计层联动
- 运行期 `update_tc()` 如何处理任务状态、DDOP 重发、区段同步和总量同步

相关文档：

- `applications/pdt/isobus_drill/doc/design_overview.md`
- `applications/pdt/isobus_drill/doc/design_change_map.md`
- `applications/pdt/isobus_drill/doc/design_VTObjectPool.md`

## 2. 核心文件与职责

| 文件 | 职责 |
|---|---|
| `isobus/section_control_implement_sim.hpp` | TC 模型定义、API 声明、DDI/总量类型 |
| `isobus/section_control_implement_sim.cpp` | DDOP 构建、回调实现、运行态字段维护 |
| `isobus/vt_application.hpp` | `update_tc()` 等 TC 同步入口声明 |
| `isobus/vt_application.cpp` | DDOP 初始化、TC 状态机、区段与总量同步 |
| `drill_isobus.h/c` | TC 与控制层/EEPROM 的桥接接口 |
| `drill_ctrl.c` | 作业状态、区段控制、统计值来源 |

## 3. DDOP 业务定位

本项目中 TC 相关实现的核心类是：

- `SectionControlImplementSimulator`

它承担的职责不是“模拟一台设备”这么简单，而是四层合一：

1. 设备结构建模器
2. DDOP 生成器
3. TC 回调处理器
4. 本地状态缓存器

因此任何 DDOP 相关改动，基本都要先判断它属于以下哪一类：

- 结构变化
  - 例如新增 Boom、Bin、Section、DPD、属性对象
- 配置变化
  - 例如区段数、区段宽度、几何参数
- 运行值变化
  - 例如实际速率、目标速率、总量、开关状态
- TC 命令变化
  - 例如新增 Value Command / Request Value 的 DDI

## 4. DDOP 总体结构

### 4.1 设备拓扑

当前项目采用：

- 1 个 Device
- 1 个 Connector
- 最多 2 个 Function/Boom
- 每个 Boom 1 个 Bin
- 播种 Boom 最多 16 个 Section
- 施肥 Boom 通常为 2 个 Section

逻辑拓扑：

```text
DVC Precision Planter
|- CNN Connector
|- FUN-1 Seeding
|  |- BIN-1 Seed
|  `- SCT-1 ... SCT-N
`- FUN-2 Fertilizing
   |- BIN-2 Fertilizer
   `- SCT-1 ... SCT-M
```

### 4.2 数量来源

`ddop_param_init()` 会从底层读取：

- 播种区段数：`drl_intf_get_sect_num()`
- 施肥功能是否存在：`drl_intf_get_num_of_fert()`
- 施肥区段数：当前直接使用 `drl_intf_get_num_of_fert()`

### 4.3 结构上限

来自 `section_control_implement_sim.hpp`：

- 屏幕层最大 Boom：2
- 屏幕层最大 Section：16
- 服务器能力上限：通过 `configure_server_settings()` 动态裁剪

## 5. 运行时数据模型

### 5.1 核心结构

`SectionControlImplementSimulator` 内部主要结构：

| 结构 | 关键字段 | 作用 |
|---|---|---|
| `ConnectorData` | type, offsetX, offsetY | 连接器几何 |
| `TotalData` | time, area, distance, value | 任务总量/生命周期总量 |
| `SectionData` | elementNumber, objectId, width, setpointState, switchState | 区段建模 |
| `BinDDIAndUnitsData` | 各类应用率 DDI、总量 DDI、unit object id | 播种/施肥 Bin 的 DDI 策略 |
| `BinData` | 目标率、实际率、处方控制、延迟、totals | 料箱状态 |
| `BoomData` | bins, sections, acws, scws, offset, turn on/off time, selected_bin | 功能/Boom 状态 |

### 5.2 与底层控制层的对应

DDOP 层不直接控制电机，不直接访问 EEPROM，而是通过 `drl_intf_*` 获取：

- 区段数量与宽度
- 几何参数
- 当前区段状态
- 当前目标率与实际率
- 工作总量与生命周期总量

## 6. DDOP 参数初始化

### 6.1 入口

函数：

- `SectionControlImplementSimulator::ddop_param_init()`

职责：

1. 从底层读取当前整机配置
2. 初始化 boom/bin/section 数量
3. 初始化几何与挂接参数
4. 初始化 section width
5. 初始化每个 bin 的 DDI 策略
6. 清理 ACWS/SCWS 等缓存

### 6.2 几何映射

几何参数来源：

- `drl_intf_get_geometry_cfg()`

经过 `update_geometry_with_offsets()` 转换后写入 DDOP：

- Connector Offset Y = `param_a - 100000`
- Boom Offset X = `param_b - 100000`
- Drawbar 模式下 Connector Offset X = `param_c - 100000`
- 其他挂接模式下 Connector Offset X = 0

这说明：

- VT/EEPROM 中的几何参数是“有偏移量的无符号值”
- DDOP 对外上报的是“还原后的带符号几何值”

### 6.3 区段宽度

当前实现中：

- 播种区段宽度直接来自 `drl_intf_get_sect_space(sectionIndex)`
- 施肥区段宽度按“播种总宽 / 施肥区段数”均分

这是一处很重要的业务假设：施肥区段目前没有独立宽度配置。

## 7. DDOP 构建流程

### 7.1 入口

函数：

- `SectionControlImplementSimulator::create_ddop()`

### 7.2 构建顺序

按代码顺序大致是：

1. Device element
2. Device 级 DPD/属性
3. Connector element
4. Function/Boom element
5. Bin element 与其 DPD/属性
6. Section element 与其属性
7. Presentation objects

### 7.3 Section 元素属性

每个 Section 当前至少包含：

- `DDI 67` Actual Working Width
- `DDI 134` Device Element Offset X
- `DDI 135` Device Element Offset Y

### 7.4 Bin 元素属性/过程数据

每个 Bin 根据播种/施肥类型挂不同 DDI，但共同包含：

- 目标应用率 DDI
- 实际应用率 DDI
- 任务总量 DDI
- 生命周期总量 DDI
- Prescription Control State
- Physical Setpoint Time Latency
- Actual Cultural Practice

## 8. DDI 策略

### 8.1 Device 层 DDI

当前 Device 层核心处理：

- `DDI 116` Total Area
- `DDI 117` Effective Total Distance
- `DDI 119` Effective Total Time
- `DDI 31` Actual Work State

### 8.2 Function/Boom 层 DDI

每个 Boom/FUN 层主要支持：

- `DDI 31` Actual Work State
- `DDI 67` Actual Working Width
- `DDI 160` Section Control State
- `DDI 205` SC Turn On Time
- `DDI 206` SC Turn Off Time
- `DDI 161~176` Actual Condensed Work State
- `DDI 290~305` Setpoint Condensed Work State
- `DDI 134/135` Offset

### 8.3 播种 Bin DDI

当前播种 Bin 使用：

- `DDI 11` Setpoint Count Per Area Application Rate
- `DDI 12` Actual Count Per Area Application Rate
- `DDI 82` Application Total Count
- `DDI 267` Lifetime Application Total Count
- `DDI 179` Actual Cultural Practice = 2

### 8.4 施肥 Bin DDI

当前施肥 Bin 使用：

- `DDI 6` Setpoint Mass Per Area Application Rate
- `DDI 7` Actual Mass Per Area Application Rate
- `DDI 81` Application Total Mass
- `DDI 266` Lifetime Application Total Mass
- `DDI 179` Actual Cultural Practice = 1

## 9. 回调设计

### 9.1 Default Process Data Request

函数：

- `default_process_data_request_callback()`

作用：

- 告诉 TC 某个 DDI 的默认过程数据设置
- 决定某些值能否作为 default set 被请求

### 9.2 Request Value

函数：

- `request_value_command_callback()`

作用：

- 将本地缓存或底层接口返回值按 DDI 回传给 TC

它按元素类型分发：

- Device
- Function/Boom
- Bin
- Section

### 9.3 Value Command

函数：

- `value_command_callback()`

作用：

- 接收 TC 下发的控制命令
- 更新本地 TC 状态缓存
- 必要时把命令转换为本地执行目标

## 10. `value_command_callback()` 的关键行为

### 10.1 Device 命令

处理：

- 任务总面积
- 任务总距离
- 任务总时间

这些值写入 DDOP 层的 `dvc_totals`。

### 10.2 Function/Boom 命令

处理：

- `SectionControlState`
  - 控制自动/手动模式
- `SCTurnOnTime`
- `SCTurnOffTime`
- `SetpointCondensedWorkState`
  - 解包每个区段的 setpointState

### 10.3 Bin 命令

处理：

- `PrescriptionControlState`
- `PhysicalSetpointTimeLatency`
- 目标应用率 DDI
- 任务总量 DDI
- 生命周期总量 DDI

这里有几个实现特征：

1. 目标率先写到 `targetRateTC`
2. 只有 TC-GEO 可用、且处方控制启用时，才进一步写到运行目标率
3. 总量只有在工作中才接受更新

## 11. 运行期 TC 状态机

### 11.1 入口

位置：

- `vt_application.cpp -> update_tc()`

这不是 DDOP 文件本身的一部分，但它决定了 DDOP 何时重建、何时同步区段、何时同步总量，因此必须一并理解。

### 11.2 `update_tc()` 负责什么

主要职责：

1. 根据许可位启停 TC-SC
2. 保持 `sectionControl` 中的许可和工作状态一致
3. 处理 DDOP 重发
4. 将本地区段状态同步到 TC 缓存
5. 将 TC setpoint 应用到本地区段
6. 根据任务状态更新 totals 与 ActualWorkState

### 11.3 DDOP 重发触发源

`tcDDOPNeedResend` 可能由以下场景触发：

- 语言/单位格式变化
- 服务器支持能力变化
- 区段结构变化
- 几何配置变化

一旦需要重发：

1. 调 `configure_server_settings()`
2. 调 `ddop_param_init()`
3. 重新 new `DeviceDescriptorObjectPool`
4. 重新 `create_ddop()`
5. 调 `TCClientInterface.reupload_device_descriptor_object_pool(ddop)`

### 11.4 区段同步

本地到 TC：

- `sync_section_switch_states_to_tc()`

TC 到本地：

- `apply_section_setpoints_from_tc()`

这说明：

- `SectionControlImplementSimulator` 只保存 TC 侧状态
- 真正的区段执行仍在 `drl_intf_ctrl_seed_sect()` / `drl_intf_ctrl_fert_sect()`

## 12. 总量同步设计

### 12.1 VT/TC 共同依赖的底层接口

任务总量：

- `drl_intf_get_work_duration()`
- `drl_intf_get_work_area()`
- `drl_intf_get_work_distance()`
- `drl_intf_get_work_seed_amount()`
- `drl_intf_get_work_fert_weight()`

生命周期总量：

- `drl_intf_get_life_duration()`
- `drl_intf_get_life_area()`
- `drl_intf_get_life_distance()`
- `drl_intf_get_life_seed_count()`
- `drl_intf_get_life_fert_weight()`

### 12.2 `update_tc_totals()`

位置：

- `vt_application.cpp`

作用：

- 将底层运行态和生命周期统计转换为 TC 期望基准单位
- 回写到 `SectionControlImplementSimulator`
- 必要时触发 TC 过程数据变化通知

关键换算：

- Area：`0.01 ha -> m²`
- Distance：`0.01 km -> mm`
- Time：`min/h -> s`
- Seed Count：`k -> count`
- Fert Weight：`g -> kg`

这部分极易出错，因为 TC 需要的单位和 VT 页面显示单位不完全一致。

## 13. 与控制层的边界

### 13.1 DDOP 层不做什么

不负责：

- 直接发电机控制命令
- 直接操作 EEPROM
- 直接计算电机目标转速

### 13.2 DDOP 层负责什么

负责：

- 维护 TC 逻辑视图
- 把 TC 命令翻译成区段/目标率/总量状态
- 把本地状态翻译成标准 DDI

### 13.3 控制层负责什么

由 `drill_ctrl.c` 负责：

- 区段真实开关
- 播种/施肥目标率计算
- 作业统计与累加

## 14. 扩展 DDOP 时的必查清单

新增 DDI、Section、Bin、Boom 或总量时，按以下顺序检查：

1. 是否只是运行值变化，还是 DDOP 结构变化
2. 是否需要修改 `SectionControlImplementSimulator` 数据结构
3. 是否需要修改 `ddop_param_init()`
4. 是否需要修改 `create_ddop()`
5. 是否需要修改 `request_value_command_callback()`
6. 是否需要修改 `value_command_callback()`
7. 是否需要修改 `update_tc()` 或 `update_tc_totals()`
8. 是否需要补 `drl_intf_get/set_*`
9. 是否需要同步 VT 页面显示或配置页

## 15. 常见坑

### 15.1 DDOP 结构改了，但没触发重发

结果通常是：

- TC 还在用旧结构
- 本地回调已经按新结构工作
- 表现为 TC 读值错位或收不到新 DDI

### 15.2 只改了 DDOP，没改底层接口

例如新增总量 DDI：

- DDOP 有了
- 回调有了
- 但底层 `drl_intf_get_*` 没有

最终会得到静态 0 或错误单位。

### 15.3 区段数和 ACWS/SCWS 没同步

如果改了区段数：

- DDOP 构建
- `sync_section_switch_states_to_tc()`
- `apply_section_setpoints_from_tc()`
- VT 首页区段图

都要一起看。

## 16. 验证清单

TC/DDOP 改动后建议至少验证：

1. DDOP 能成功创建
2. DDOP 能成功上传或重上传
3. TC 能读到新/修改后的 DDI
4. TC 下发命令后本地区段或目标值会变化
5. Task active / stop 时总量和工作状态通知正确
6. VT 与 TC 对同一状态的显示/控制不冲突

## 17. 结论

本项目的 TC 设计可以总结成一句话：

`SectionControlImplementSimulator` 维护 TC 视图，`DrillVtApplication::update_tc()` 负责与真实运行态同步。

后续任何 DDOP 相关改动，都不要只看 `create_ddop()`；真正决定行为正确性的，通常是：

- `ddop_param_init()`
- 三个回调
- `update_tc()`
- `update_tc_totals()`
