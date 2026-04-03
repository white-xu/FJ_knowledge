# ISOBUS VT 对象池与页面交互设计

## 1. 文档目标与范围

本文档描述 `applications/pdt/isobus_drill/isobus/vt_application.*` 中 VT 工作集的页面组织、对象命名、事件入口、页面刷新、保存链路和新增页面时必须同步的代码点。

本文档重点不是解释对象池二进制文件本身，而是说明：

- 对象池导出的对象 ID 在业务代码中如何被驱动
- 新增/修改页面时，哪些函数必须同步改
- VT 页面和控制层、存储层、TC 层如何联动

不展开：

- `isobus/objectpool/` 内 `.iop/.c.h/.iop.h` 的生成过程
- 图形对象的逐个像素布局

相关文档：

- `applications/pdt/isobus_drill/doc/design_overview.md`
- `applications/pdt/isobus_drill/doc/design_change_map.md`
- `applications/pdt/isobus_drill/doc/add_new_VT_page.txt`

## 2. 模块定位

核心类：

- `DrillVtApplication`

位置：

- `applications/pdt/isobus_drill/isobus/vt_application.hpp`
- `applications/pdt/isobus_drill/isobus/vt_application.cpp`

职责：

1. 注册 VT 对象池和语言包
2. 初始化 `VirtualTerminalClient`
3. 初始化 `VirtualTerminalClientUpdateHelper`
4. 定义页面刷新函数、保存函数、单位刷新函数
5. 处理按钮、软键、数字输入、字符串输入
6. 维护页面历史、参数变更标志、报警显示
7. 与 TC 客户端共享运行态并做周期性同步

## 3. 对象命名规则

对象池采用模板式前缀命名。阅读代码时可以通过前缀快速判断对象类型。

| TypeName | 前缀模板 | ID 起始 | 说明 |
|---|---|---:|---|
| WorkingSet | `IopWS_%ld` | 0 | 工作集 |
| DataMask | `IopDM_%ld` | 1000 | 数据页 |
| AlarmMask | `IopAM_%ld` | 2000 | 报警页 |
| Container | `IopCO_%ld` | 3000 | 容器 |
| SoftKeyMask | `IopSM_%ld` | 4000 | 软键掩码 |
| SoftKey | `IopSK_%ld` | 5000 | 软键 |
| Button | `IopBU_%ld` | 6000 | 按钮 |
| InputBoolean | `IopIB_%ld` | 7000 | 布尔输入 |
| InputString | `IopIS_%ld` | 8000 | 字符串输入 |
| InputNumber | `IopIN_%ld` | 9000 | 数字输入 |
| InputList | `IopIL_%ld` | 10000 | 输入列表 |
| OutputString | `IopOS_%ld` | 11000 | 字符串输出 |
| OutputNumber | `IopON_%ld` | 12000 | 数字输出 |
| OutputList | `IopOL_%ld` | 37000 | 输出列表 |
| NumberVariable | `IopNV_%ld` | 21000 | 数值变量 |
| StringVariable | `IopSV_%ld` | 22000 | 字符串变量 |
| ObjectPointer | `IopOP_%ld` | 27000 | 对象指针 |
| WindowMask | `IopWM_%ld` | 34000 | 窗口页 |
| KeyGroup | `IopKG_%ld` | 35000 | 按键组 |
| GraphicsContext | `IopGC_%ld` | 36000 | 图形上下文 |
| AuxFunction2 | `IopF2_%ld` | 31000 | AUX 功能 |
| AuxInput2 | `IopI2_%ld` | 32000 | AUX 输入 |
| AuxObjectPointer | `IopAP_%ld` | 33000 | AUX 对象指针 |
| FontAttributes | `IopFA_%ld` | 23000 | 字体属性 |
| LineAttributes | `IopLA_%ld` | 24000 | 线属性 |
| FillAttributes | `IopFL_%ld` | 25000 | 填充属性 |
| InputAttributes | `IopIA_%ld` | 26000 | 输入属性 |
| ExtendedInputAttributes | `IopEI_%ld` | 38000 | 扩展输入属性 |
| Line | `IopLI_%ld` | 13000 | 线 |
| Rectangle | `IopRE_%ld` | 14000 | 矩形 |
| Ellipse | `IopEL_%ld` | 15000 | 椭圆 |
| Polygon | `IopPO_%ld` | 16000 | 多边形 |
| Meter | `IopMO_%ld` | 17000 | 仪表 |
| LinearBargraph | `IopBG_%ld` | 18000 | 线性条图 |
| ArchedBargraph | `IopAB_%ld` | 19000 | 弧形条图 |
| PictureGraphic | `[File Name]_%ld` | 20000 | 图片 |
| ColorMap | `IopCM_%ld` | 39000 | 色图 |
| Macro | `IopMA_%ld` | 0 | 宏 |

在本项目中最常用的对象前缀是：

- 页面：`IopWS_`, `IopDM_`, `IopAM_`
- 导航：`IopCO_`, `IopSM_`, `IopSK_`, `IopBU_`
- 输入输出：`IopIN_`, `IopIS_`, `IopIB_`, `IopON_`, `IopOS_`
- 变量与状态：`IopNV_`, `IopOP_`

## 4. 页面体系

### 4.1 顶层页面分组

当前页面大致可分为：

| 页面分组 | 代表页面 | 作用 |
|---|---|---|
| 工作首页 | `IopDM_Main` | 工作状态、速率、区段、报警入口 |
| 过渡页 | `IopDM_Loading` | 刷新或语言包切换时的过渡页 |
| 设置入口 | `IopDM_SetHome` | 各配置子系统入口 |
| 参数编辑页 | `IopDM_SetSection`、`IopDM_SetSeedEdit` 等 | 读写参数 |
| 系统页 | `IopDM_SetVersion`、`IopDM_SetTotals` 等 | 版本、总量、硬件状态 |
| 提示/报警页 | `IopDM_ConfigTips`、`IopDM_ReqTips`、`IopAM_*` | 确认、告警、任务提示 |

### 4.2 当前主要 DataMask

业务代码已实现或显式声明的核心页面：

- `IopDM_Main`
- `IopDM_Loading`
- `IopDM_SetHome`
- `IopDM_SetSection`
- `IopDM_SetMotor`
- `IopDM_SetMotorSeeder`
- `IopDM_SetMotorFertilizer`
- `IopDM_SetMotorSeedDebug`
- `IopDM_SetMotorFertDebug`
- `IopDM_SetMotorCalc1`
- `IopDM_SetMotorCalc2`
- `IopDM_SetMotorCalc3`
- `IopDM_SetSeed`
- `IopDM_SetSeedEdit`
- `IopDM_SetSeedSCRate`
- `IopDM_SetFertilizer`
- `IopDM_SetFertilizerEdit`
- `IopDM_SetHopper`
- `IopDM_SetHopperSeeder`
- `IopDM_SetHopperFertilizer1`
- `IopDM_SetHopperFertilizer2`
- `IopDM_SetGeometry`
- `IopDM_SetGeometrySeed`
- `IopDM_SetGeometryFert`
- `IopDM_SetSystem`
- `IopDM_SetVersion`
- `IopDM_SetTotals`
- `IopDM_SetSpeedSource`
- `IopDM_SetUnit`
- `IopDM_HardwareStatus`
- `IopDM_Diagnostics`
- `IopDM_SetDemoMode`
- `IopDM_SetFeatLicense`
- `IopDM_SetOther`

### 4.3 页面导航骨架

```text
IopDM_Main
`- IopDM_SetHome
   |- IopDM_SetSection
   |- IopDM_SetMotor
   |  |- IopDM_SetMotorSeeder
   |  |  |- IopDM_SetMotorSeedDebug
   |  |  `- IopDM_SetMotorCalc1/2/3
   |  `- IopDM_SetMotorFertilizer
   |     |- IopDM_SetMotorFertDebug
   |     `- IopDM_SetMotorCalc1/2/3
   |- IopDM_SetSeed
   |  |- IopDM_SetSeedEdit
   |  `- IopDM_SetSeedSCRate
   |- IopDM_SetFertilizer
   |  `- IopDM_SetFertilizerEdit
   |- IopDM_SetHopper
   |  |- IopDM_SetHopperSeeder
   |  |- IopDM_SetHopperFertilizer1
   |  `- IopDM_SetHopperFertilizer2
   |- IopDM_SetGeometry
   |  |- IopDM_SetGeometrySeed
   |  `- IopDM_SetGeometryFert
   `- IopDM_SetSystem
      |- IopDM_SetVersion
      |- IopDM_SetTotals
      |- IopDM_SetSpeedSource
      |- IopDM_SetUnit
      |- IopDM_HardwareStatus
      |- IopDM_Diagnostics
      |- IopDM_SetDemoMode
      |- IopDM_SetFeatLicense
      `- IopDM_SetOther
```

## 5. 初始化与状态机

### 5.1 初始化路径

入口：

- `DrillVtApplication::initialize()`

关键步骤：

1. 计算对象池 hash
2. 注册对象池数据块回调
3. 设置对象池缩放
4. 注册 VT 事件监听器
5. `VTClientInterface->initialize(true)`
6. `VTClientUpdateHelper_tracked_init()`
7. `VTClientUpdateHelper.initialize()`
8. 初始化速度消息接口
9. 创建 DDOP 并初始化 TCClient

### 5.2 `VTClientUpdateHelper_tracked_init()` 的意义

它不是简单“注册一下 tracked 对象”，而是定义了：

- 哪些页面使用哪个软键掩码
- 后续页面切换时，哪些对象可以安全地被 `VTClientUpdateHelper` 控制

因此新增页面若缺少 tracked 注册，经常会导致：

- 页面软键不显示
- 页面切换后对象更新无效
- 返回逻辑异常

## 6. 周期刷新逻辑

### 6.1 总入口

`DrillVtApplication::update()` 内部拆成两条循环：

- `update_vt()`
- `update_tc()`

这里不要混淆：

- 页面对象刷新主要在 `update_vt()`
- 与 TC 任务状态、DDOP 重发、区段同步相关主要在 `update_tc()`

### 6.2 `update_vt()` 负责什么

高频职责：

- 首页实时数据刷新
- 电机调试页刷新
- 标定页面状态刷新
- 速度消息处理
- 报警更新
- 总量页刷新
- 语言包切换
- 首次进入 VT 的整页初始化刷新

### 6.3 刷新频率分层

`update_vt()` 内部不是所有对象每周期都刷，而是分层：

- 约 1s：慢速刷新，首页数值、标定状态、调试状态、速度源处理
- 约 2s：报警与硬件/总量页刷新
- 每次循环：区段状态、语言命令变更检查

这意味着新增实时对象时要先判断：

- 是不是必须每周期刷新
- 是不是放在当前 active mask 下才刷新
- 是不是应该挂到当前慢速刷新分支

## 7. 事件入口与职责分配

### 7.1 按钮/软键事件

入口：

- `handle_vt_key_events()`

职责：

- 页面切换
- 软键行为
- 配方切换
- 区段开关
- 预加载、标定、清仓等动作
- 保存与恢复

新增页面时，如果页面有按钮或软键，几乎一定要在这里加 case。

### 7.2 数值输入事件

入口：

- `handle_numeric_value_events()`

职责：

- 输入联动
- 单位换算联动
- 页面局部刷新
- 标记参数变更

典型联动：

- 播种率 `<->` 株距
- 区段数量变化 `<->` 动态区段组刷新
- 挂接类型变化 `<->` 几何页对象显示状态

### 7.3 字符串输入事件

入口：

- `handle_string_value_events()`

当前主要处理：

- 种子配方名
- 肥料配方名

虽然逻辑简单，但如果新增字符串输入，仍要明确在这里设置 `set_param_changes(...)`。

## 8. 页面实现契约

每个可编辑页面通常至少对应三类函数：

| 类别 | 函数命名 | 作用 |
|---|---|---|
| 页面刷新 | `update_IopDM_xxx_objects()` | 从配置/缓存/运行态刷新对象 |
| 参数保存 | `saveParam_IopDM_xxx()` | 将 VT 输入写回底层 |
| 单位刷新 | `update_units_IopDM_xxx()` | 根据语言命令刷新单位与标签 |

此外通常还要接入三处统一分发：

- `update_DataMask(maskId, ...)`
- `saveParam_DataMask(maskId)`
- `update_units(maskId)`

如果少了其中一处，常见后果分别是：

- 页面进入后空白或对象未初始化
- 保存键无效
- 单位标签不更新

## 9. 页面保存链路

标准路径：

```text
IopIN / IopIS / IopOP
  -> saveParam_IopDM_xxx()
  -> 组装 ISO_DRILL_CFG_xxx_S
  -> drl_intf_set_xxx()
  -> g_drl_info / EEPROM 镜像
  -> drl_eeprom_save_xxx()
```

典型页面到结构体的映射：

| 页面 | 结构体 | 接口 |
|---|---|---|
| `IopDM_SetSection` | `ISO_DRILL_CFG_SECTION_S` | `drl_intf_set_sect_cfg()` |
| `IopDM_SetMotorSeeder` | `ISO_DRILL_CFG_MOTOR_SEEDER_S` | `drl_intf_set_motor_seed_cfg()` |
| `IopDM_SetMotorFertilizer` | `ISO_DRILL_CFG_MOTOR_FERTILIZER_S` 或拆分结构 | `drl_intf_set_motor_fert_cfg()` / `drl_intf_set_fert0_cfg()` / `drl_intf_set_fert1_cfg()` |
| `IopDM_SetSeedEdit` | `ISO_DRILL_CFG_PLANTER_SEED_S` | `drl_intf_set_seed_profile()` |
| `IopDM_SetFertilizerEdit` | `ISO_DRILL_CFG_FERTILIZER_S` | `drl_intf_set_fert_profile()` |
| `IopDM_SetGeometrySeed/Fert` | `ISO_DRILL_CFG_GEOMETRY_S` | `drl_intf_set_geometry_cfg()` |
| `IopDM_SetSpeedSource` | `ISO_DRILL_CFG_SPEED_SOURCE_S` | `drl_intf_set_speed_source()` |
| `IopDM_SetOther` | `ISO_DRILL_CFG_OTHER_S` | `drl_intf_set_other_cfg()` |

## 10. 新增或修改页面时必须同步的代码点

这是本项目里最容易漏的部分。若新增一个 `IopDM_SetXxx` 页面，建议按下面顺序检查。

### 10.1 先选模板页

优先找复杂度最接近的现有页面做模板，通常从：

- `IopDM_SetSection`
- `IopDM_SetSeedEdit`
- `IopDM_SetFertilizerEdit`
- `IopDM_SetGeometrySeed`

中选一个参考。

### 10.2 头文件声明

位置：

- `vt_application.hpp`

至少补：

- `saveParam_IopDM_SetXxx()`
- `update_IopDM_SetXxx_objects()`
- `update_units_IopDM_SetXxx()`

如果页面还有局部辅助函数，也在这里声明。

### 10.3 tracked 与软键掩码

位置：

- `VTClientUpdateHelper_tracked_init()`

至少考虑：

- 是否需要 `add_tracked_soft_key_mask`
- 页面上的核心对象是否要跟踪

### 10.4 页面分发

位置：

- `update_DataMask()`
- `saveParam_DataMask()`
- `update_units()`

三处都要补对应 case。

### 10.5 导航与输入事件

位置：

- `handle_vt_key_events()`
- `handle_numeric_value_events()`
- `handle_string_value_events()`

至少考虑：

- 从哪里进入
- 保存/返回/取消怎么走
- 是否需要动态联动
- 是否需要 `set_param_changes(true, ...)`

### 10.6 页面实现

位置：

- `update_IopDM_SetXxx_objects()`
- `saveParam_IopDM_SetXxx()`
- `update_units_IopDM_SetXxx()`

建议职责：

- `update_IopDM_*` 只负责读取现有配置和刷新显示
- `saveParam_IopDM_*` 只负责回写
- `update_units_IopDM_*` 只负责单位与标签

### 10.7 最后核对标签与功能重复

重点检查：

- 新增的软键/按钮是否与已有对象功能重复
- object pointer/soft key mask 是否指向错误的容器
- 同一个对象是否被多个 case 重复处理

## 11. 页面类型与实现策略

### 11.1 入口页

特征：

- 主要是导航
- 可能没有保存函数
- 多为容器/按钮跳转

例如：

- `IopDM_SetHome`
- `IopDM_SetSystem`

### 11.2 编辑页

特征：

- 有多个 `IopIN_*` / `IopIS_*`
- 要配 `saveParam_IopDM_*`
- 常需要单位刷新

例如：

- `IopDM_SetSeedEdit`
- `IopDM_SetGeometrySeed`

### 11.3 调试页

特征：

- 读多写少
- 运行态刷新较多
- 经常与电机/标定状态绑定

例如：

- `IopDM_SetMotorSeedDebug`
- `IopDM_SetMotorCalc2`

## 12. 常见坑

### 12.1 页面对象能显示，但保存无效

通常是以下任意一处遗漏：

- `saveParam_DataMask()` 没加 case
- 没调用 `set_param_changes`
- 保存后没有落到底层 `drl_intf_set_*`

### 12.2 页面进入正常，但单位不对

通常是：

- `update_units(maskId)` 没加分发
- `update_units_IopDM_*()` 缺失
- 页面中混用了 `IopIN` 和 `IopNV`，但单位标签只更新了一半

### 12.3 页面刷新覆盖了用户输入

常见原因：

- 正在编辑时错误调用了 `update_DataMask(..., FromConfig)`
- 周期刷新里对当前 active page 做了全页重刷

### 12.4 页面逻辑只改了 VT，没改底层

如果页面参数需要真正生效，通常还要同步改：

- `drill_isobus.*`
- `drill_eeprom.*`
- `drill_ctrl.*`

## 13. 验证清单

新增页面后至少验证：

1. 能从预期入口进入页面
2. 返回路径正确
3. 软键掩码正确
4. 页面对象初始值正确
5. 数值/字符串输入会设置变更标志
6. Save 能真正生效
7. Resume/Cancel 行为符合预期
8. 单位切换或语言切换后标签正确
9. 不会覆盖其他页面的对象或功能标签

## 14. 结论

在本项目里，VT 页面不是“单独一个函数”，而是一个固定实现契约：

- 头文件声明
- tracked 注册
- 页面刷新
- 保存分发
- 单位分发
- 按键/输入事件

只要按这套契约补齐，新页面的接入会比较稳定；少改任意一个分发点，问题通常都会在运行时才暴露。
