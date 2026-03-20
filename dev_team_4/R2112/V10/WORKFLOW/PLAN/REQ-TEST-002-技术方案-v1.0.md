# REQ-TEST-002 技术方案（v1.0）

## 1. 需求概述

| 字段 | 内容 |
|------|------|
| 需求ID | REQ-TEST-002 |
| 功能名称 | APP显示X5板卡接收机的质量指示信息 |
| 目标版本 | V2.1.8-X5 |
| 分析日期 | 2026-03-18 |

### 1.1 需求摘要
APP需要展示 X5 板卡 6 个质量指标和时间戳。嵌入式侧职责是从 Septentrio X5 的 SBF 数据流采集 `QualityInd`，缓存最新值，并通过现有 EB90 查询命令返回给 APP。

### 1.2 嵌入式侧职责边界
嵌入式侧负责 X5 配置、SBF 解析、质量数据缓存、`0x0267` 查询返回。不负责 APP 页面、图标、颜色规则和交互逻辑。

## 2. 变更分析

### 2.1 变更类型判定

| 维度 | 判定 | 说明 |
|------|------|------|
| 新增CMD | 否 | 复用现有 `0x0267 DEV_X5_QUALITY_IND_REQ` |
| 修改现有模块 | 是 | `sbf2asc`、`fj_x5`、`fj_api` |
| 新增模块 | 否 | 无新源文件 |
| 硬件/传感器交互 | 是 | X5 板卡 COM3，SBF 协议 |
| 协议设计 | 是 | 明确 `0x0267` payload |

### 2.2 涉及的现有代码

| 文件 | 修改类型 | 修改内容概述 |
|------|----------|-------------|
| `code/example/fjservice/common/sbf2asc/sbf2asc.h` | 修改 | 新增 X5 质量缓存结构 |
| `code/example/fjservice/common/sbf2asc/sbf2asc.c` | 修改 | 解析 `QualityInd` 并更新缓存 |
| `code/example/fjservice/gnss/fj_x5.c` | 修改 | 仅在已有 `setSBFOutput` 上追加 `QualityInd` |
| `code/example/fjservice/fj_api.h` | 修改 | 补齐 `0x0267` 命令定义和接口声明 |
| `code/example/fjservice/fj_api.c` | 修改 | 实现 `ReceiverReportX5QualityInd()` 并接入命令分发 |

## 3. 协议设计

### 3.1 CMD分配

| 协议名 | FIRST_CMD | SECOND_CMD | 方向 | 用途 |
|--------|-----------|------------|------|------|
| DEV_X5_QUALITY_IND_REQ | 0x02 | 0x67 | APP→嵌软 / 嵌软→APP | 查询 X5 质量指示最新值 |

### 3.2 Payload定义

`DEV_X5_QUALITY_IND_REQ` 响应 payload 长度 26 字节：

| 偏移 | 长度 | 类型 | 字段 | 说明 |
|------|------|------|------|------|
| 0 | 1 | u1 | overall_quality | 0-10 |
| 1 | 1 | u1 | main_rf_power | 0-10 |
| 2 | 1 | u1 | main_signals | 0-10 |
| 3 | 1 | u1 | cpu_status | 0-10，取 X5 CPU headroom 指标 |
| 4 | 1 | u1 | scintillation | 当前基于 Base Measurements 近似输出 |
| 5 | 1 | u1 | base_measurements | 0-10 |
| 6 | 20 | char[20] | timestamp | UTC 时间，格式 `YYYY-MM-DDTHH:MM:SSZ` |

## 4. 传感器/模组交互

### 4.1 交互对象
Septentrio X5，串口 `COM3`，SBF 二进制协议。

### 4.2 指令序列
- 移动站模式：`setSBFOutput,stream3,COM3,Meas3+DOP+QualityInd,sec1`
- 点云模式：`setSBFOutput,stream3,COM3,Meas3+DOP+QualityInd,sec1`
- 仅修改已有 `setSBFOutput` 指令，不额外新增新的 `setSBFOutput`

### 4.3 数据流
```text
X5(COM3 SBF) --[QualityInd]--> sbf2asc
--[x5_quality_ind缓存]--> fj_api(0x0267)
--[EB90 Socket]--> APP
```

## 5. 实现计划

### 5.1 任务分解

| 序号 | 任务 | 涉及文件 | 依赖 | 实现方式 |
|------|------|----------|------|----------|
| 1 | 定义 X5 质量缓存结构 | `sbf2asc.h` | 无 | 修改现有 |
| 2 | 解析 QualityInd/RFStatus | `sbf2asc.c` | 1 | 修改现有 |
| 3 | 打开 X5 质量块输出 | `fj_x5.c` | 无 | 修改现有 |
| 4 | 实现 `0x0267` 查询响应 | `fj_api.h` `fj_api.c` | 1,2 | 修改现有 |

### 5.2 实现顺序建议
先保证板卡持续输出质量块，再落解析缓存，最后补 APP 查询命令。这样便于联调时快速判断问题是在板卡配置还是在协议层。

## 6. 后续动作

| 动作 | 类型 | 说明 |
|------|------|------|
| APP 对齐 `0x0267` payload | 手动修改 | APP 需要按 26 字节结构解析 |
| 实机验证 X5 已有 `setSBFOutput` 模式 | 手动修改 | 重点验证移动站、点云模式 |
| 如需把 Scintillation 单独精确化 | 查阅规格书 | 当前实现仅基于 `QualityInd` 能力做近似映射 |
