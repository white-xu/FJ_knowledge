# N1933_PRD_ATS_精准喷洒_2.4.x 重点需求重分析

## 1. 需求摘要

本次仅重分析以下三部分，并结合 `prd/精准喷洒V2软件设计文档_0391.md` 中“PWM喷头工作模式”重新输出结论：

1. `PWM喷头作业控制模式`
2. `自动步长`
3. `阀门控制方向 Control direction`

输出目标不是重写整份 PRD，而是给出一份面向当前仓库落地状态的分析结果，明确：

1. PRD 想新增什么
2. 设计文档已经给出什么实现方向
3. 当前仓库代码已经具备什么
4. 还缺什么，缺口在哪里

## 2. 事实来源与范围

### 2.1 架构来源

仓库中未找到 `code/代码说明.md`。本次采用以下已验证来源替代：

1. 仓库目录 `applications/pdt/sprayer`
2. 根目录 `README.md`
3. `prd/N1933_PRD_ATS_精准喷洒_2.4.x.md`
4. `prd/精准喷洒V2软件设计文档_0391.md`

### 2.2 已验证的软件边界

已验证事实：

1. 工程基于 RT-Thread，喷洒应用主模块位于 `applications/pdt/sprayer`。
2. 目标 MCU/板级环境来自当前 BSP：`GD32F450` 系列，根目录 `README.md` 对应 `GD32F450ZKT6`。
3. 喷洒核心模块主要由以下文件组成：
   - 协议：`applications/pdt/sprayer/spr_protocol.c`、`applications/pdt/sprayer/spr_protocol.h`
   - 控制：`applications/pdt/sprayer/spr_ctrl.c`
   - 状态上报：`applications/pdt/sprayer/spr_report.c`
   - 初始化：`applications/pdt/sprayer/spr_init.c`
   - 持久化：`applications/pdt/sprayer/spr_eeprom.h`、`applications/pdt/sprayer/spr_eeprom.c`
   - 阀体/压力适配：`applications/pdt/sprayer/spr_valves.c`

### 2.3 本次分析关注的软件范围

软件范围：

1. PWM 喷头工作模式配置与协议
2. PWM 压力模式控制闭环
3. 比例阀自动控制参数化能力
4. 主阀/区段阀控制方向抽象
5. 状态上报与参数持久化

硬件范围：

1. 主 VCU + 从 VCU 架构
2. H 桥控制总阀、区段阀、比例阀
3. PWM 输出控制喷头
4. 压力传感器、流量计、地轮传感器

## 3. 重新分析结论总览

### 3.1 总结

和旧分析结果相比，当前仓库对 `PWM喷头作业控制模式` 已经不是“纯需求阶段”，而是已经落下了第一版代码基础；但 `自动步长` 与 `阀门控制方向` 仍基本停留在 PRD 定义阶段。

### 3.2 结论分级

1. `PWM喷头作业控制模式`
   - 结论：`压力模式` 已有协议、默认值、边界校验、状态上报和控制逻辑基础，属于“部分已实现，仍需补齐 UI/持久化/完整控制语义”。
2. `自动步长`
   - 结论：PRD 已定义，设计文档已给出协议位，当前代码未形成完整接收、存储、控制闭环，属于“协议预留多于实际实现”。
3. `阀门控制方向 Control direction`
   - 结论：PRD 已细化到主阀/区段阀级别，但当前代码仍以固定正反转逻辑驱动 H 桥，未建立“可配置方向”数据模型，属于“需求未落地”。

## 4. PWM喷头作业控制模式

### 4.1 PRD 要求

`prd/N1933_PRD_ATS_精准喷洒_2.4.x.md` 中，`4.3.2（*2.4.2）喷头控制` 对 PWM 喷头作业控制模式提出：

1. 使用 PWM 喷头时可选不同控制模式，当前仅落地 `压力模式`，默认也是 `压力模式`。
2. 用户输入 `目标喷杆压力`，默认 `40 psi`，范围与压力计正常量程一致。
3. VCU 在作业中先稳压，再通过调整 PWM 占空比满足动态流量。
4. 占空比范围为 `30%~100%`。
5. 当占空比达到极限并持续 5s 仍不能满足目标流量时，需要给出告警。
6. `雾滴模式`、`手动模式` 在 PRD 中已描述，但明确“暂不开发”或“先不做”。

### 4.2 设计文档给出的实现方向

`prd/精准喷洒V2软件设计文档_0391.md` 的“PWM喷头工作模式”部分已经把这件事从 PRD 进一步收敛成了协议和控制框架：

1. 工作模式当前只有 `压力模式`。
2. 新增 `目标压力` 作为 PWM 模式配置参数。
3. 上位机发送各喷头目标流量比例系数，VCU 负责映射到 `30%~100%` 占空比。
4. 控制策略采用“双层控制”：
   - 比例阀主要负责稳压
   - PWM 占空比主要负责调流量
5. 协议已定义：
   - `PF 0x3A`：设置 PWM 工作模式和目标压力
   - `PF 0x3B / 0x3C`：设置各喷头流量比例系数

### 4.3 当前代码现状

已验证事实：

1. 协议 ID 已存在：
   - `applications/pdt/sprayer/spr_protocol.h`
   - `#define ID_PF_SPR_CFG_PWM_PRESSURE (0x3A)`
2. 数据结构已存在：
   - `applications/pdt/sprayer/spr_comm.h`
   - `pwm_work_mode`
   - `pwm_target_pressure`
3. 默认目标压力已存在：
   - `applications/pdt/sprayer/spr_comm.h`
   - `SPR_PWM_TARGET_PRESSURE_DEFAULT = 276`
   - 代码注释明确 `40 psi ~= 275.8 KPa`
4. 初始化已落地：
   - `applications/pdt/sprayer/spr_init.c`
   - `sprayer_info.pwm_target_pressure = SPR_PWM_TARGET_PRESSURE_DEFAULT`
5. PWM 压力模式配置接收已落地：
   - `applications/pdt/sprayer/spr_protocol.c`
   - `spr_rcv_cfg_pwm_pressure_msg()`
   - 已校验：
     - 必须是 `NOZZLE_PULSE`
     - 工作模式必须是 `SPR_PWM_WORK_PRESSURE`
     - 机械压力表 `PRSS_TYPE_M` 禁止配置
     - 目标压力必须落在 `pressure_min ~ pressure_max`
6. 控制环已引用目标压力：
   - `applications/pdt/sprayer/spr_ctrl.c`
   - `spr_get_target_pressure()` 返回 `pwm_target_pressure` 或默认值
7. 占空比边界已与 PRD 对齐：
   - `applications/pdt/sprayer/spr_comm.h`
   - `SPR_NZL_DUTY_MIN = 30`
   - `SPR_NZL_DUTY_MAX = 100`
8. 5 秒饱和告警已落地：
   - `applications/pdt/sprayer/spr_ctrl.c`
   - `spr_update_pwm_flow_warn()`
   - 已支持：
     - `100%` 且流量不足
     - `30%` 且流量过大
     - 持续 `5000ms`
9. 状态上报已落地：
   - `applications/pdt/sprayer/spr_report.c`
   - `spr_report_target()` 把 `pwm_target_pressure` 放在 `ID_PS_SPR_TARGET` 后 4 字节
   - `spr_report_status()` 把 `pwm_flow_warn_status` 放入 `ID_PS_SPR_STATUS` 的 bit4~5

### 4.4 与 PRD/设计文档仍存在的差异

1. 工作模式虽有 `pwm_work_mode` 字段，但代码只支持 `压力模式=0`。
2. `雾滴模式`、`手动模式` 没有协议闭环，也没有控制分支。
3. PRD 要求的是 UI toast 文案，当前代码只上报 `warn_status`，真正 toast 仍依赖上位机解释。
4. 设计文档强调“上位机发送各喷头比例系数，VCU按比例映射并统一缩放”，仓库虽已有 `0x3B/0x3C` 协议定义，但本次用户关注的“压力模式”已经落地，而“完整按比例映射算法”仍需结合上位机和控制链路继续核实。
5. 参数未持久化：
   - `applications/pdt/sprayer/spr_eeprom.h` 中 `SPR_EEPROM_CFG_S` 当前只保存 `fm_factor`
   - `pwm_work_mode`、`pwm_target_pressure` 不会掉电保存

### 4.5 重新分析结论

重新结论：

1. 这部分不应再被描述成“待实现的纯新需求”。
2. 当前仓库已经具备第一阶段实现基础，重点应转为：
   - UI 配置接入
   - 目标压力读写闭环验证
   - 告警文案映射
   - 掉电持久化是否需要
3. 若后续继续扩展 `雾滴模式/手动模式`，应复用当前 `0x3A + pwm_work_mode + pwm_target_pressure` 框架，而不是重新开新协议。

## 5. 自动步长

### 5.1 PRD 要求

PRD 在 `4.3.1 阀门设置 -> 阀体控制 -> 调压比例阀` 下新增了进阶参数：

1. `自动步长`
   - 下拉挡位：`精准 / 中等 / 快`
   - 默认：`中等`
   - 含义：比例阀自动控制时的调整幅度
2. `允许误差 Deadband`
   - 范围：`1% ~ 5%`
   - 默认：`2%`
3. `最小步长 Minimum step`
   - 范围：`10 ~ 20ms`
   - 默认：`10ms`

### 5.2 设计文档给出的实现方向

设计文档已把这组三元参数映射到协议：

1. `PF 0x40`
2. 字节定义：
   - byte0：调整步长，`0精准 / 1中等 / 2快`
   - byte1：允许误差
   - byte2：最小步长

这说明设计层已经把 `自动步长` 归入 VCU 可配置控制参数，而不是单纯 UI 参数。

### 5.3 当前代码现状

已验证事实：

1. `applications/pdt/sprayer/spr_protocol.h` 中已定义 `ID_PF_SPR_PVALVE_PARAM (0x40)`。
2. 但在 `applications/pdt/sprayer/spr_protocol.c` 中，没有找到对应 `PF 0x40` 的完整接收处理入口。
3. `applications/pdt/sprayer/spr_comm.h` 中也没有新增以下持久字段：
   - 自动步长挡位
   - Deadband
   - Minimum step
4. 现有自动控制仍是固定策略：
   - `applications/pdt/sprayer/spr_ctrl.c`
   - 比例阀命令结构 `CMD_PVALVE_CTRL_S` 只有 `action + duration`
   - `duration < 20` 时会被钳到 `20ms`
5. 也就是说，代码中只看到了“执行层面的最小时长保护”，没有看到“上位机可配置的自动步长/Deadband/最小步长”。

### 5.4 重新分析结论

重新结论：

1. `自动步长` 当前仍属于“PRD 已定义、设计已给协议、代码未真正打通”的状态。
2. 这部分不能和 `PWM压力模式` 一样认定为“已实现基础能力”。
3. 当前仓库对这组参数的支撑程度只有：
   - 协议号预留
   - 控制执行层存在固定最小时长逻辑
4. 真正缺失的内容是：
   - 配置数据模型
   - PF 0x40 接收处理
   - 参数校验
   - 进入控制环的生效逻辑
   - 掉电保存

### 5.5 对后续实现的影响

影响模块：

1. `applications/pdt/sprayer/spr_protocol.h`
2. `applications/pdt/sprayer/spr_protocol.c`
3. `applications/pdt/sprayer/spr_comm.h`
4. `applications/pdt/sprayer/spr_ctrl.c`
5. `applications/pdt/sprayer/spr_eeprom.h`
6. `applications/pdt/sprayer/spr_eeprom.c`

实现建议：

1. `自动步长` 应映射成离散挡位，而不是直接传毫秒。
2. `Deadband` 和 `Minimum step` 应保持整数化，避免 MCU 端引入浮点配置比较。
3. 若本期只做最小闭环，可先不做 EEPROM 持久化，但必须明确“上电恢复默认值”。

## 6. 阀门控制方向 Control direction

### 6.1 PRD 要求

PRD 对 `阀门控制方向` 的定义已经很具体：

1. 主阀和区段阀需要分别配置。
2. 方向枚举：
   - `标准 Standard`
   - `反向 Reversed`
3. 默认值和阀体类型关联。
4. 用户修改后需要保存。

这说明它不是“硬件固化常量”，而是产品级配置项。

### 6.2 设计文档现状

设计文档 `精准喷洒V2软件设计文档_0391.md` 并没有把这项能力完整收敛成协议与数据模型。当前文档里最接近的字段是：

1. `PF 0x20` byte7 bit4~5：主阀电气类型
2. `PF 0x20` byte7 bit6~7：比例阀电气类型

注意：

1. 这是 `电气类型`，不是 PRD 所说的 `控制方向`。
2. 设计文档没有给出“区段阀控制方向”的协议承载方式。
3. 设计文档也没有给出“主阀方向/区段阀方向”独立持久化方案。

因此，PRD 与设计文档在这一点上并未真正闭合。

### 6.3 当前代码现状

已验证事实：

1. `applications/pdt/sprayer/spr_protocol.c` 在 `spr_rcv_set_mode_msg()` 中只解析了：
   - 工作模式
   - 喷头类型
   - 喷头间距
   - 阀体类型
   - 2线/3线
   - bypass
   - auto main valve
   - flow meter type
2. 没有解析“主阀方向”或“区段阀方向”。
3. `applications/pdt/sprayer/spr_comm.h` 中没有“主阀方向/区段阀方向”字段。
4. `applications/pdt/sprayer/spr_ctrl.c` 中主阀、区段阀开关动作仍是固定正反转：
   - 开阀使用 `HBRG_ROTATE_FORE`
   - 关阀使用 `HBRG_ROTATE_BACK`
5. `board/board_def_comm.h` 也只是定义了：
   - `HBRG_ROTATE_BACK`
   - `HBRG_ROTATE_FORE`
6. 当前代码没有建立“按阀体或用户配置反转控制方向”的抽象层。

### 6.4 重新分析结论

重新结论：

1. 这部分目前不能判定为“已有实现基础”，因为代码层连配置字段都没有。
2. 设计文档也没有真正把它转成完整协议方案。
3. 因此它属于本次三项中需求闭合度最低的一项。

### 6.5 主要缺口

1. 数据模型缺失：
   - 主阀方向
   - 区段阀方向
2. 协议缺失：
   - 目前没有明确 PGN/字节承载这两个方向值
3. 控制适配缺失：
   - 主阀开关方向需要经过映射后再输出 H 桥动作
   - 区段阀开关同理
4. 持久化缺失：
   - 用户修改后需要保存，但 EEPROM 结构当前不支持

## 7. 需求到模块到测试的追踪

| 需求项 | 设计文档状态 | 代码状态 | 受影响模块 | 主要验证项 |
| --- | --- | --- | --- | --- |
| PWM喷头作业控制模式-压力模式 | 已定义协议与控制思路 | 已部分实现 | `spr_protocol.*` `spr_ctrl.c` `spr_report.c` `spr_init.c` | 40psi 默认值、目标压力校验、30~100% duty、5s 饱和告警 |
| PWM喷头作业控制模式-雾滴/手动模式 | PRD 已描述 | 未实现 | `spr_protocol.*` `spr_ctrl.c` | 模式切换、手动 duty、稳压逻辑 |
| 自动步长 | 已定义 PF 0x40 | 仅协议号预留 | `spr_protocol.*` `spr_comm.h` `spr_ctrl.c` `spr_eeprom.*` | 挡位生效、Deadband、生效最小步长 |
| 阀门控制方向 | PRD 已明确 | 未实现 | `spr_protocol.*` `spr_comm.h` `spr_ctrl.c` `spr_eeprom.*` | 主阀/区段阀正反向开关正确性 |

## 8. 风险、歧义点与待确认问题

### 8.1 已验证事实

1. `PWM压力模式` 当前代码已具备最小闭环基础。
2. `自动步长` 当前只有协议号层面的预留。
3. `阀门控制方向` 当前在代码中没有数据模型与控制抽象。

### 8.2 未闭合需求缺口

1. `自动步长` 的三个挡位究竟对应多少毫秒，PRD 明确要求“研发确认”，目前仓库中没有统一表。
2. `阀门控制方向` 需要主阀和区段阀分别配置，但协议尚未定义承载格式。
3. `PWM压力模式` 的告警在 VCU 端当前是状态位，上位机是否必须转为 toast，需要产品/APP 再确认。
4. `PWM目标压力` 是否需要掉电保存，PRD 没写死，当前仓库也未持久化。

### 8.3 工程风险

1. 若把 `阀门控制方向` 强行塞入现有 `PF 0x20`，容易与已有“电气类型”定义冲突。
2. 若 `自动步长` 在控制环中直接引入过多离散规则，可能和现有固定比例阀控制逻辑耦合，增加回归风险。
3. 若 `PWM工作模式` 后续扩展到 `雾滴模式/手动模式`，建议保留当前 `0x3A` 为统一入口，避免协议重复。

## 9. 最终结论

本次重新分析后，三部分的真实状态应重新表述为：

1. `PWM喷头作业控制模式`
   - 当前仓库已经实现了“压力模式”的核心基础能力，不应再按“纯新增需求”看待。
   - 后续重点是补 UI、持久化和扩展模式，而不是重新设计底层框架。
2. `自动步长`
   - 仍是典型的“PRD/设计先行、代码未落地”项。
   - 当前最多只能说协议有预留，不能说功能已具备。
3. `阀门控制方向 Control direction`
   - 是当前闭合度最低的需求点。
   - PRD 已经细化，但设计文档和代码都还没有形成真正可实施的数据契约。

