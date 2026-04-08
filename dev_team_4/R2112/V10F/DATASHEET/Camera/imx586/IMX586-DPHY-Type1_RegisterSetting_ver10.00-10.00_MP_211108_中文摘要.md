# IMX586-DPHY-Type1_RegisterSetting_ver10.00-10.00_MP_211108 中文摘要

## 文档定位

这份文档本质上是 IMX586 在 `D-PHY Type1` 场景下的推荐寄存器配置表。它不是解释型文档，而是量产或联调时直接抄用、裁剪和比对的配置基线。对于驱动开发来说，它的价值在于快速确定某个分辨率、帧率和输出模式应该下发哪些寄存器。

## 文档结构

- `History`
  - 记录版本演进。
  - 当前表中可见首版包含 `reg_A/reg_B/reg_C/reg_D`，后续更新到 `8.00_MP` 模板。
- `RegisterSetting(Mode)`
  - 最核心工作表。
  - 逐组给出不同模式下的寄存器地址和值。
- `RegisterSetting(ImageQuality)`
  - 图像质量相关寄存器。
  - 适合和 ISP 调优、模拟增益、噪声控制一起看。
- `Mode List`
  - 用来总览各 `reg_x` 配置对应的模式。
- `<reference>Gain_Table`
  - 模拟增益码值和 dB、倍率的对照表。
- `<reference>GlobalTiming`
  - MIPI 时序相关参考表。

## 主要模式分组

从 `RegisterSetting(Mode)` 可以看出，这份寄存器表覆盖了多组典型场景：

- `reg_A`
  - `Full(Raw)`
  - `8000 x 6000`
- `reg_B`
  - `Full(Remosaic)`
  - `8000 x 6000`
- `reg_B-1`
  - `Full(Remosaic)_crop_5600x4200 @ 800Mbps/lane`
- `reg_B-2`
  - `Full(Remosaic)_crop_5000x3752 @ 800Mbps/lane`
- `reg_C-2`
  - `Full(Remosaic)_crop_5600x4200 @ 2500Mbps/lane`
- `reg_C-3`
  - `Full(Remosaic)_crop_5000x3752 @ 2500Mbps/lane`
- `reg_C`
  - `Full(Remosaic)`
- `reg_C-1`
  - `7680 x 4320` 类全尺寸模式
- `reg_D/reg_D-1/reg_D-2`
  - `Normal_H2V2BIN`
  - 覆盖 `4000x3000`、`3840x2160 30fps/60fps`
- `reg_E/reg_E-1/reg_E-2/reg_E-3`
  - `Normal_H4V4BIN`
  - 覆盖 `1920x1080 30fps/60fps/120fps/240fps`
- `reg_F/reg_G/reg_H/reg_J`
  - `3-Exp HDR`
  - 覆盖低帧率和 `30fps` HDR 类模式

## 从表里能直接看出的关键点

- 默认输出格式
  - `CSI_DT_FMT_H/L` 多数组配置是 `0x0A/0x0A`，对应 `RAW10`。
- lane 配置
  - `CSI_LANE_MODE = 0x03`，说明这些推荐值主要面向 `4 lane D-PHY`。
- 帧长和行长
  - `0x0340/0x0341` 是 frame length。
  - `0x0342/0x0343` 是 line length。
  - 改帧率时首先会牵涉这几项，但不能脱离 PLL 与 MIPI 配置单独修改。
- ROI 与输出尺寸
  - 这张表包含 `ROI setting`、输出尺寸、时钟与模式相关寄存器，是完整模式包，不是零散 patch。

## 开发时怎么用

- 新增或适配一个模式时，优先做法不是从零推所有寄存器，而是：
  - 找到分辨率、帧率、lane 数最接近的 `reg_x`
  - 以它为基线去裁剪必要寄存器
  - 再用软件手册核对约束
- 如果项目当前链路是 `D-PHY 4 lane RAW10`，这份表通常就是最直接的 bring-up 参考。
- 如果切换到 `2 lane`、`C-PHY`、不同 bit rate 或不同输出格式，不能直接照搬，需要重新校验：
  - `CSI_SIG_MODE`
  - `CSI_LANE_MODE`
  - MIPI global timing
  - PLL 输出频率
  - frame length 与 line length

## Gain 表的意义

- `Gain_Table` 给出了 `ana_gain_global` 到实际 dB 和倍率的映射。
- 它的作用主要有两个：
  - 驱动里把上层的 dB 或线性 gain 转成寄存器码值
  - 调试时反查当前寄存器码值到底对应多大模拟增益
- 这张表很适合写到驱动的 gain 映射函数里，而不是手工拍脑袋换算。

## 使用时的注意事项

- 这份表是推荐配置，不代表所有寄存器都适合直接在你当前项目中原样照抄。
- 如果模组、MCLK、ISP 接收端、链路速率或同步方式不同，至少要重新校验：
  - MIPI timing
  - PLL
  - 输出格式
  - 镜像翻转
  - 曝光和 gain 默认值
- 文档本身更像“结果表”，不解释为什么这么配。
  - 要理解原因，必须回到软件参考手册。

## 一句话结论

这份寄存器表回答的是“某个具体模式到底该往 IMX586 里写什么寄存器”；它是驱动 bring-up 和模式调试时最直接的落地配置参考。
