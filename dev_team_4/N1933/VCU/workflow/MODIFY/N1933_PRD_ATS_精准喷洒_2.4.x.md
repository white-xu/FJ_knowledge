# 修改说明

## Plan

- 对应 plan 文件：[N1933_PRD_ATS_精准喷洒_2.4.x.md](D:/gerrit/vcu_spr/workflow/plan/N1933_PRD_ATS_精准喷洒_2.4.x.md)
- `code/代码说明.md` 未找到，本次按现有喷洒模块代码结构和 plan 约束落地。
- 用户补充约束：本次新增参数不保存，只在运行时生效。

## 本次完成

- 复用并延续工作区内已有的 PWM 喷头压力模式基础能力：
  - `PWM喷头作业控制模式` 增加目标压力运行时配置。
  - 默认目标压力为 `276 KPa`，默认工作模式为压力模式。
  - PWM 占空比下限保持 `30%`，上限扩展到 `100%`。
  - 极限占空比持续 `5s` 的流量饱和告警继续保留并上报。
  - 新增 `ID_PF_SPR_PWM_DUTY_RATIO0/1(0x3B/0x3C)` 接收处理，用于下发喷头流量比例系数。
  - 按设计文档要求，依据“已打开喷头”的比例系数生成基础占空比分配，并以当前全局 duty 做统一缩放。
  - 主 VCU 收到系数后会同步转发给从 VCU，从 VCU本地按同一规则计算喷头 duty。
- 新增 `自动步长` 运行时控制参数：
  - 自动步长档位 `精准/中/快`
  - Deadband `1%~5%`
  - 最小步长 `10~20ms`
- 新增 `ID_PF_SPR_PVALVE_PARAM(0x40)` 接收处理，参数合法时仅写入 RAM，不写 EEPROM。
- 将比例阀自动调节逻辑接入上述运行时参数：
  - 自动步长影响比例阀动作延时缩放。
  - Deadband 影响流量闭环进入“不调节区间”的判定。
  - 最小步长限制比例阀最短动作时间。

## 本次未做

- 未实现 `阀门控制方向 Control direction`。
  - 当前 PRD/协议/数据结构没有闭环到可安全落地的程度。
  - 代码中也没有现成方向配置通路可直接复用。
- 未做参数持久化。
  - `pwm_target_pressure`
  - `pvalve_auto_step`
  - `pvalve_deadband`
  - `pvalve_min_step`
  - 上述参数上电后恢复默认值，符合“刚才的参数不需要保存”的要求。
- 未实现雾滴模式和手动模式，仅实现了设计文档中当前要求落地的压力模式及其喷头比例系数分配。

## 涉及文件

- [spr_comm.h](D:/gerrit/vcu_spr/applications/pdt/sprayer/spr_comm.h)
  - 新增 PWM 压力模式默认值、比例阀自动步长/Deadband/最小步长常量与运行时字段。
  - 新增喷头流量比例系数和基础 duty 运行时缓存。
- [spr_init.c](D:/gerrit/vcu_spr/applications/pdt/sprayer/spr_init.c)
  - 初始化 PWM 压力模式默认值、比例阀运行时默认参数和喷头比例系数默认值。
- [spr_ctrl.h](D:/gerrit/vcu_spr/applications/pdt/sprayer/spr_ctrl.h)
  - 暴露喷头比例系数初始化、更新和 duty 应用接口。
- [spr_protocol.h](D:/gerrit/vcu_spr/applications/pdt/sprayer/spr_protocol.h)
  - 增加 PWM 压力模式与比例阀参数配置 PF 定义。
- [spr_protocol.c](D:/gerrit/vcu_spr/applications/pdt/sprayer/spr_protocol.c)
  - 增加 PWM 目标压力配置接收。
  - 增加 `0x3B/0x3C` 喷头流量比例系数接收，以及主 VCU向从 VCU转发。
  - 增加比例阀参数配置接收与范围校验。
- [spr_ctrl.c](D:/gerrit/vcu_spr/applications/pdt/sprayer/spr_ctrl.c)
  - 压力闭环改为跟踪运行时目标压力。
  - 直行/转弯流量控制接入 `30%~100%` 占空比边界。
  - 增加喷头比例系数到基础占空比的映射，以及基础 duty 的统一缩放下发。
  - 比例阀流量调节接入自动步长、Deadband、最小步长。
  - 保留并上报 PWM 极限占空比 5s 饱和告警。
- [spr_report.c](D:/gerrit/vcu_spr/applications/pdt/sprayer/spr_report.c)
  - 广播目标压力和 PWM 饱和告警状态。

## 验证

- 已检查代码 diff，确认本次新增主要集中在喷洒模块目标文件。
- 已确认本次没有把新增参数写入 EEPROM。
- 尝试构建：
  - `scons -j2`
- 结果：
  - 当前环境没有 `scons` 命令，无法完成本地编译验证。
  - 额外确认 `python` 可用，但未安装 `SCons` 模块。

## 风险与说明

- 喷头流量比例系数当前按单个 VCU 本地喷头集合计算基础 duty，依赖主 VCU将 `0x3B/0x3C` 同步给从 VCU。
- `spr_ctrl_pressure()` 仍保留现有固定 `PRESSURE_MARGIN` 压力窗口，未把 Deadband 直接用于压力闭环，避免影响 PWM 压力模式稳定性。
- `ID_PS_SPR_STATUS.data[7]` 的 `bit4~bit5` 已用于 PWM 饱和告警，需要联调确认上位机对新增状态位的兼容性。
- `阀门控制方向 Control direction` 仍需先补齐协议语义、适用阀型和控制对象后再落代码。
