# Septentrio X5 SBF协议关键规范

本文件从 mosaic-X5 规格书中提取的关键SBF协议规范，供开发时参考。

## SBF 通用帧格式

```
Sync1(0x24) | Sync2(0x40) | CRC(u2) | ID(u2) | Length(u2) | [Block Data] | [Padding]
```

- ID: bit0-12 = Block Number, bit13-15 = Block Revision
- Length: 总长度（含Header），必须是4的倍数
- CRC: 16-bit CRC，覆盖ID到Padding

## setSBFOutput 命令格式

```
setSBFOutput, Stream, CD, SBFBlock1+SBFBlock2+..., Interval [, OnChange]
```

- Stream: stream1~stream6
- CD: COM1/COM2/COM3/COM4/USB1/USB2/IP10~IP17
- SBFBlock: 可用 `+` 拼接多个块名，如 `Meas3+DOP+QualityInd`
- Interval: off/once/msec100/msec200/msec500/sec1/sec2/sec5/sec10/sec30/sec60/min2/min5/min10/min15/min30/min60
- 同一个stream上可叠加多个SBF块

关键规则：
- 在已有stream上追加新SBF块，直接在块名列表中用 `+` 连接即可
- 不需要为每个SBF块单独分配stream
- 例如：`setSBFOutput,stream3,COM3,Meas3+DOP+QualityInd,sec1`

## QualityInd (SBF Block 4082)

质量指标块，包含接收机主要功能的质量评估。

### 结构体

```c
typedef struct {
    BlockHeader_t  Header;
    uint32_t       TOW;           // Time of Week (ms), Do-Not-Use: 4294967295
    uint16_t       WNc;           // GPS Week Number, Do-Not-Use: 65535
    uint8_t        N;             // 质量指标数量
    uint8_t        Reserved;
    uint16_t       Indicators[N]; // N个质量指标
} QualityInd_1_0_t;
```

### Indicators 编码 (每个 uint16)

| Bit范围 | 含义 |
|---------|------|
| 0-7 | 指标类型编号 |
| 8-11 | 指标值 (0=差, 10=优, 15=未知/Do-Not-Use) |
| 12-15 | 保留 |

### 指标类型

| 编号 | 宏定义 | 含义 | 说明 |
|------|--------|------|------|
| 0 | QUALITYIND_OVERALL | 总体质量 | 综合评分 |
| 1 | QUALITYIND_MAINSIGNAL | 主天线信号 | GNSS信号质量 |
| 2 | QUALITYIND_AUX1SIGNAL | 辅助天线信号 | 仅双天线设备 |
| 11 | QUALITYIND_MAINANTCABLING | 主天线RF功率 | 天线供电/线缆质量 |
| 12 | QUALITYIND_AUX1ANTCABLING | 辅助天线RF功率 | 仅双天线设备 |
| 21 | QUALITYIND_CPUHEADROOM | CPU余量 | CPU负载情况 |
| 25 | QUALITYIND_CLOCKSTABILITY | 时钟稳定性 | 仅PolaRx5S |
| 30 | QUALITYIND_BASEMEAS | 基站测量质量 | 仅RTK模式，低值可能表示基站多径/干扰/闪烁 |
| 31 | QUALITYIND_RTKPOSTPROCESS | RTK后处理 | 仅非RTK模式，表示后处理获得cm精度的可能性 |

### 解析代码模式

```c
QualityInd_1_0_t *qi = (QualityInd_1_0_t *)SBFBlock;
for (uint8_t j = 0; j < qi->N; j++) {
    uint8_t type  = qi->Indicators[j] & 0xFF;        // 低8位：类型
    uint8_t value = (qi->Indicators[j] >> 8) & 0x0F;  // bit8-11：值
    if (value == 15) value = 0;  // Do-Not-Use 视为0
    // 按type分发...
}
```

## RFStatus (SBF Block 4092)

射频干扰状态块。注意：QualityInd 已包含主要质量指标，RFStatus 仅在需要详细干扰/欺骗信息时使用。

### Flags 字段

| Bit | 含义 |
|-----|------|
| 0 | 检测到非真实GNSS信号（模拟器/欺骗攻击） |
| 1 | NMA验证失败（Galileo OSNMA等） |
| 2-7 | 保留 |

### RFBand.Info 字段

| Bit0-3 (Mode) | 含义 |
|----------------|------|
| 1 | 手动设置的陷波滤波器抑制 |
| 2 | 检测到干扰并成功消除 |
| 8 | 检测到干扰但未抑制 |

## 常用SBF块速查

| 块名 | 块号 | 用途 | 常用场景 |
|------|------|------|----------|
| MeasEpoch | 4027 | 测量历元 | 卫星观测数据 |
| Meas3Ranges | 4109 | 压缩测量 | 配合MeasEpoch |
| DOP | 4001 | 精度因子 | PDOP/HDOP/VDOP |
| QualityInd | 4082 | 质量指标 | 接收机健康状态 |
| RFStatus | 4092 | RF干扰状态 | 干扰/欺骗检测 |
| ExtEventPVTGeodetic | 4038 | 事件触发定位 | 摄像头同步 |
| PVTGeodetic | 4007 | 实时定位 | 经纬度/高程 |
| ReceiverStatus | 4014 | 接收机状态 | 温度/CPU/内存 |
