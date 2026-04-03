# REQ-TEST-002 技术方案（v1.0）

## 1. 需求概述

| 字段 | 内容 |
|------|------|
| 需求ID | REQ-TEST-002 |
| 功能名称 | APP显示X5板卡接收机的质量指示信息 |
| 目标版本 | V2.1.8-X5 |
| 分析日期 | 2026-03-24 |

### 1.1 需求摘要

APP 需要实时显示 X5 板卡的 6 项质量指示信息，刷新频率为 1Hz。嵌入式侧需要从 X5 的 `QualityInd` SBF block 中解析质量状态，缓存最近一次有效结果，并通过 socket 协议向 APP 提供开关控制与主动上报能力。

### 1.2 嵌入式侧职责边界

嵌入式侧职责：

- 配置 X5 输出 `QualityInd` 数据。
- 从 `QualityInd` 中解析并保存质量指示字段。
- 新增 socket 设置/上报指令，完成 APP 与 fjservice 的交互。
- 在 X5 场景下按 1Hz 向 APP 上报质量数据，或响应 APP 查询/开启动作。
- 做好断连、未解析到有效数据、非 X5 板卡场景下的兼容处理。

嵌入式侧非职责：

- APP 页面布局、图标、颜色规则、文案展示。
- 历史数据存储、统计分析、告警。
- 引入 `RFStatus` 作为本需求的数据源。

## 2. 变更分析

### 2.1 变更类型判定

| 维度 | 判定 | 说明 |
|------|------|------|
| 新增CMD | 是 | 以用户补充的最新 socket 协议为准，新增 `0x0153` 开关控制和 `0x0370` 主动上报 |
| 修改现有模块 | 是 | 涉及 `fj_api.c/h`、`gnss/fj_x5.c`、`common/sbf2asc/sbf2asc.c/h`，以及必要的 GNSS 公共结构 |
| 新增模块 | 否 | 不需要新增源文件，复用现有 X5 驱动与协议框架 |
| 硬件/传感器交互 | 是 | 涉及 X5 板卡 COM3 SBF 数据输出与解析 |
| 协议设计 | 是 | 需要定义 `0x0153/0x0370` payload，并同步项目协议文档/规格 |

### 2.2 现状结论

1. 项目流程约束明确要求：X5 质量指示需求默认仅使用 `QualityInd`，不得为本需求额外引入 `RFStatus`。
2. 知识库 `ProjectSpec_02_commands.json` 已登记 `0x0267 DEV_X5_QUALITY_IND_REQ`，但当前 `fj_api.h` 中未定义该枚举，协议文档中也未见对应章节，说明该命令仍停留在规格层，未完整落地。
3. 当前 `gnss/fj_x5.c` 的 `setSBFOutput` 配置仅输出 `Meas3+DOP`，未开启 `QualityInd`。
4. 当前 `common/sbf2asc/sbf2asc.c` 仅处理 `MeasEpoch` 和 `ExtEventPVTGeodetic`，未解析 `QualityInd` 并保存到可上报结构。

### 2.3 协议口径判定

本方案按以下优先级执行：

1. 以用户本轮补充的 socket 指令为准：
   - `0x0153`：是否开启 X5 板块质量信息上报，参数 `0` 关闭、`1` 打开。
   - `0x0370`：X5 板块质量信息上报内容。
2. 将知识库中已有但未落地的 `0x0267` 视为历史规格残留，不作为本次实现目标。
3. 后续需要同步更新 `ProjectSpec_02_commands.json`、`ProjectSpec_SUMMARY.md` 和正式协议文档，消除 `0x0267` 与 `0x0153/0x0370` 的冲突。

### 2.4 涉及的现有代码

| 文件 | 修改类型 | 修改内容概述 |
|------|----------|-------------|
| `fj_api.h` | 修改 | 新增 `0x0153`、`0x0370` 枚举、payload 结构声明、上报控制状态 |
| `fj_api.c` | 修改 | 新增 `0x0153` 处理分支、`0x0370` 打包发送函数、X5质量上报调度 |
| `gnss/fj_x5.c` | 修改 | 在现有 `setSBFOutput` 指令中追加 `QualityInd` block 输出，不新增新的 `setSBFOutput` 命令类别 |
| `gnss/fj_gnss.h` | 修改 | 增加 X5 质量缓存结构与时间戳/有效位定义 |
| `common/sbf2asc/sbf2asc.h` | 修改 | 暴露 X5 质量结构或解析接口声明 |
| `common/sbf2asc/sbf2asc.c` | 修改 | 新增 `QualityInd` block 解析逻辑，并写入全局缓存 |

## 3. 协议设计

### 3.1 CMD分配

| 协议名 | FIRST_CMD | SECOND_CMD | 方向 | 用途 |
|--------|-----------|------------|------|------|
| SET_X5_QUALITY_REPORT_ENABLE | 0x01 | 0x53 | APP→嵌软 | 控制是否开启 X5 质量信息主动上报 |
| REPORT_X5_QUALITY_INFO | 0x03 | 0x70 | 嵌软→APP | 上报 X5 质量指示内容 |

### 3.2 `0x0153` Payload定义

请求 payload：

| 字节偏移 | 长度 | 类型 | 字段 | 说明 |
|----------|------|------|------|------|
| 0 | 1 | u1 | enable | `0` 关闭上报，`1` 开启上报 |

响应策略：

- 复用现有设置类 ACK/NACK 框架。
- `enable` 非 `0/1` 时返回 NACK。
- 当前非 X5 板卡时返回 NACK，避免 APP 在非目标机型错误开启。

### 3.3 `0x0370` Payload定义

建议 payload：

| 字节偏移 | 长度 | 类型 | 字段 | 说明 |
|----------|------|------|------|------|
| 0 | 1 | u1 | valid | `0` 无有效数据，`1` 有效 |
| 1 | 1 | u1 | overall | Overall 评分，范围 0~10 |
| 2 | 1 | u1 | main_rf_power | Main RF Power 评分，范围 0~10 |
| 3 | 1 | u1 | main_signals | Main Signals 评分，范围 0~10 |
| 4 | 1 | u1 | cpu_status | CPU 评分，范围 0~10 |
| 5 | 1 | u1 | scintillation | Scintillation 评分，范围 0~10 |
| 6 | 1 | u1 | base_measurements | Base Measurements 评分，范围 0~10 |
| 7 | 1 | u1 | reserved0 | 预留 |
| 8 | 4 | u4 | update_tick_ms | 最近一次解析到有效 `QualityInd` 的本地时间戳或 tick |

说明：

1. 当前 PRD 真正要求展示的只有 6 项评分，`interference_flag`、`spoofing_flag` 不在本次协议首版强制范围内。
2. 若后续 APP 明确需要扩展字段，可在 `0x0370` 后续协议版本中追加，不建议当前一次性透传全部 40 个 indicator。
3. 发送频率为 1Hz；若 3 秒内无新数据，可继续上报最近一次缓存值，但 `valid` 置为 `0` 或增加“陈旧”字段。首版建议先用 `valid=0` 表示超时。

### 3.4 `QualityInd` 字段映射方案

本需求必须基于 `QualityInd.Indicators[]` 做映射。由于当前仓库中尚未建立 `QualityInd` 到业务字段的命名结构，建议在代码中增加显式映射表，统一定义：

| 业务字段 | 来源 | 处理 |
|----------|------|------|
| overall | `QualityInd.Indicators[]` | 取对应索引值，限制到 0~10 |
| main_rf_power | `QualityInd.Indicators[]` | 同上 |
| main_signals | `QualityInd.Indicators[]` | 同上 |
| cpu_status | `QualityInd.Indicators[]` | 同上 |
| scintillation | `QualityInd.Indicators[]` | 同上 |
| base_measurements | `QualityInd.Indicators[]` | 同上 |

实现要求：

1. 索引定义必须集中在单处宏/枚举中，禁止魔法数字散落在发送逻辑里。
2. 若解析值超出 `0~10`，发送前做边界收敛。
3. 若 `QualityInd` block 长度或 `N` 字段异常，则本次解析丢弃，不覆盖最近一次有效缓存。

注：具体索引值需要以现网 X5 `QualityInd` 输出样本或 Septentrio 对应说明为准，在编码前补齐。该事项不改变本方案的模块边界。

## 4. 模组交互方案

### 4.1 交互对象

- 芯片/板卡：Septentrio mosaic-X5
- 通信接口：COM3 SBF/NMEA 混合输出，CPU 侧接入 `/dev/ttyWCH2`
- 驱动模块：`gnss/fj_x5.c`
- 解析模块：`common/sbf2asc/sbf2asc.c`

### 4.2 X5 指令调整策略

遵循项目约束：

1. 只允许在已有 `setSBFOutput` 指令上补充 block 列表。
2. 不允许仅为了 `QualityInd` 再新增一套新的 `setSBFOutput` 指令。

建议调整：

- 将现有移动站/基站相关配置中的  
  `setSBFOutput,stream3,COM3,Meas3+DOP,sec1`
- 修改为类似  
  `setSBFOutput,stream3,COM3,Meas3+DOP+QualityInd,sec1`

如果 X5 指令语法要求以增量形式追加 block，则也必须仍然落在现有 stream3 配置链路中完成，不新增额外 stream 类型。

### 4.3 解析流程

1. `gnss/fj_x5.c:X5RecvCom3MsgParse()` 接收 COM3 原始流。
2. 复用现有 `x5_sbf_parse()` 进行 SBF 解包。
3. 在 `x5_sbf_parse()` 中新增 `sbfnr_QualityInd_1` 分支。
4. 将 `Indicators[]` 中业务关心的 6 个评分映射到 `x5_quality_cache`。
5. 更新 `valid`、`last_update_tick_ms`。
6. 上报使能打开时，由 `fj_api.c` 周期打包 `0x0370` 发往 `WIFI_CHNL|BT_CHNL`。

### 4.4 数据流

```text
X5 QualityInd(SBF)
  --[COM3:/dev/ttyWCH2]--> gnss/fj_x5.c
  --[x5_sbf_parse]--> common/sbf2asc/sbf2asc.c
  --[x5_quality_cache]--> fj_api.c
  --[EB90 0x0370]--> APP
```

## 5. 实现计划

### 5.1 任务分解

| 序号 | 任务 | 涉及文件 | 依赖 | 实现方式 |
|------|------|----------|------|----------|
| 1 | 明确 `QualityInd` 到 6 个业务字段的索引映射 | `common/sbf2asc/sbf2asc.c` | X5 样本/规格确认 | 手动修改 |
| 2 | 新增 X5 质量缓存结构 | `gnss/fj_gnss.h` | 任务1 | 手动修改 |
| 3 | 增加 `QualityInd` SBF 解析并写缓存 | `common/sbf2asc/sbf2asc.c/h` | 任务1、2 | 手动修改 |
| 4 | 在现有 X5 配置命令中开启 `QualityInd` 输出 | `gnss/fj_x5.c` | 无 | 手动修改 |
| 5 | 新增 `0x0153` 设置命令及 ACK/NACK 处理 | `fj_api.h`、`fj_api.c` | 任务2 | 手动修改 |
| 6 | 新增 `0x0370` 上报打包与发送逻辑 | `fj_api.h`、`fj_api.c` | 任务2、3 | 手动修改 |
| 7 | 增加超时/非 X5 场景保护 | `fj_api.c` | 任务5、6 | 手动修改 |
| 8 | 同步知识库和协议文档，移除 `0x0267` 歧义 | `agent/production/embedded/project_spec/*`、协议文档 | 任务5、6 确认后 | 手动修改 |

### 5.2 实现顺序建议

建议顺序：

1. 先确认 `QualityInd` 的 6 个字段索引。
2. 再补 `sbf2asc` 解析和缓存结构，确保数据源打通。
3. 之后修改 `fj_x5.c` 打开 `QualityInd` 输出。
4. 最后在 `fj_api` 增加 `0x0153/0x0370` 协议处理和 1Hz 上报。

原因：

- 先打通采集和缓存，再做 socket 协议，调试路径最短。
- `fj_api` 只依赖统一缓存结构，可以避免协议层直接耦合 SBF 细节。

## 6. 异常与兼容策略

### 6.1 非 X5 板卡

- 收到 `0x0153` 时直接返回 NACK。
- 不产生 `0x0370` 上报。

### 6.2 无有效质量数据

- 初始未收到 `QualityInd` 时，`0x0370.valid=0`，其余字段清零。
- 解析失败时保留最近一次有效缓存，不立即覆盖。

### 6.3 数据超时

- 连续 3 秒未更新 `QualityInd`，缓存标记失效。
- 上报仍可继续发送，但 `valid=0`。

### 6.4 连接与性能

- 上报频率固定 1Hz，不跟随串口原始接收频率无限发送。
- 仅在 APP 开启 `0x0153` 后上报，避免无意义带宽占用。

## 7. 后续动作

| 动作 | 类型 | 说明 |
|------|------|------|
| 按本方案修改 `fj_api.c/h` | 手动修改 | 新增 `0x0153/0x0370` 与上报控制逻辑 |
| 按本方案修改 `fj_x5.c` | 手动修改 | 在现有 SBF 输出配置中补 `QualityInd` |
| 按本方案修改 `sbf2asc.c/h` | 手动修改 | 新增 `QualityInd` 解析与缓存 |
| 更新 `ProjectSpec_02_commands.json` | 手动修改 | 用 `0x0153/0x0370` 替换或补充当前 `0x0267` 口径 |
| 更新正式协议文档 | 手动修改 | 补充 `0x0153`、`0x0370` payload 章节 |
| 编译与联调验证 | 手动执行 | 验证 X5 真实输出、APP 开关控制、1Hz 上报 |

## 8. 关键风险

1. `QualityInd` 到 6 个业务字段的索引映射目前在仓库中未见现成定义，实施前必须补齐。
2. 当前知识库与用户补充的协议号存在冲突，若不先统一，后续 APP/嵌软/文档三方会继续分叉。
3. 若 X5 当前固件默认未输出 `QualityInd`，仅修改协议层无法看到数据，必须同步改 `setSBFOutput`。
