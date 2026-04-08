# 修改说明

## Plan

- plan 文件：[WORKFLOW/PLAN/D.1.j-照片测量前视摄像头支持imx586-sensor模组.md](/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/WORKFLOW/PLAN/D.1.j-照片测量前视摄像头支持imx586-sensor模组.md)

## 实施内容

- 按 plan 对 `RK3588_V1.1` 用户态取流链路做了最小改动落地：
  - 增加前视 sensor 类型配置项 `front_sensor_sel`
  - 前视 strobe 设备从写死 `sc132gs` 改为按配置选择
  - `imx586` 前视场景增加 legacy strobe 回退，兼容原 `vio-strobe`
  - 前视驱动启停日志改为按 sensor 类型输出，不再固定写死 `sc132gs`
- 对外部 Linux 5.10 工程做了最小内核适配：
  - 将前视 dts 节点从 `sc132gs` 替换为 `imx586`
  - 保留前视原有 I2C/MCLK/GPIO/DC-PHY/strobe 资源路径
  - `imx586` 驱动增加 `front` facing 命名识别

## 实际修改文件

- `code/RK3588_V1.1/s2_video_capture/doc/s2_camera.xml`
- `code/RK3588_V1.1/s2_video_capture/include/com_param.h`
- `code/RK3588_V1.1/s2_video_capture/include/common.h`
- `code/RK3588_V1.1/s2_video_capture/src/com_param.c`
- `code/RK3588_V1.1/s2_video_capture/src/exp_event.c`
- `code/RK3588_V1.1/s2_video_capture/src/s2_ipc.c`
- `code/RK3588_V1.1/s2_video_capture/src/s2_capture.c`
- `/mnt/sdb1/code_0319/linux5.10-release-v1.4.0-20231220/rocksdk/kernel/arch/arm64/boot/dts/rockchip/fj-a4-v20-camera.dtsi`
- `/mnt/sdb1/code_0319/linux5.10-release-v1.4.0-20231220/rocksdk/kernel/drivers/media/i2c/imx586.c`

## 各文件改动目的

- `s2_camera.xml`
  - 增加 `front_sensor_sel`，作为前视 `sc132gs/imx586` 的配置开关。
- `include/com_param.h`、`src/com_param.c`
  - 新增 `XML_VIO_SENSOR_SEL` 配置枚举和 XML 读取路径。
- `include/common.h`
  - 增加前视 sensor 常量和 strobe 设备路径常量，避免多处硬编码。
- `src/exp_event.c`
  - 前视 strobe 设备改为按 `front_sensor_sel` 选择。
  - 当前视配置为 `imx586` 时，优先打开 `/dev/imx586-strobe`，失败后回退到原 `/dev/sc132gs-strobe`。
- `src/s2_ipc.c`、`src/s2_capture.c`
  - 前视驱动启停日志按实际 sensor 输出，便于联调区分 `sc132gs` 和 `imx586`。
- `fj-a4-v20-camera.dtsi`
  - 将前视 sensor 节点切换为 `imx586`，沿用前视原有板级资源，并将 module-facing 标记为 `front`。
- `imx586.c`
  - 增加 `front` facing 的命名识别，避免前视 `imx586` 节点仍显示为右目命名。

## 与 Plan 对应关系

- 对应 plan 4.2 用户态应用层：
  - 已完成前视 sensor 配置化和前视 strobe 选择逻辑。
- 对应 plan 4.1 内核层：
  - 已完成前视 dts 节点从 `sc132gs` 到 `imx586` 的最小替换。
  - 已完成 `imx586` 驱动的前视命名适配。
- 对应 plan 5 建议修改文件：
  - 已覆盖 `exp_event.c`、`s2_ipc.c`、`s2_capture.c`、`com_param.c`、`s2_camera.xml`。
  - 内核部分已修改 `fj-a4-v20-camera.dtsi`、`imx586.c`。

## 复用说明

- 复用了 `RK3588_V1.1/s2_video_capture` 现有的 `XML` 配置读取机制。
- 复用了 `imx586.c` 现有 scanner mode 逻辑，没有新增新的 sensor 驱动文件。
- 复用了前视原有 `vio-strobe` 路径，用户态增加了回退兼容，减少一次性切换风险。

## 验证结果

- 已执行：
  - `git -C code/RK3588_V1.1/s2_video_capture diff --check -- src/exp_event.c src/s2_ipc.c src/s2_capture.c src/com_param.c include/common.h include/com_param.h doc/s2_camera.xml`
  - `git -C /mnt/sdb1/code_0319/linux5.10-release-v1.4.0-20231220/rocksdk/kernel diff --check -- arch/arm64/boot/dts/rockchip/fj-a4-v20-camera.dtsi drivers/media/i2c/imx586.c`
  - `cmake -S code/RK3588_V1.1/s2_video_client -B /tmp/codex-build/s2_video_client`
  - `cmake --build /tmp/codex-build/s2_video_client -j2`
  - `PATH=/tmp/fakerootbin:$PATH cmake -S code/RK3588_V1.1/s2_video_capture -B /tmp/codex-build/s2_video_capture-host`
  - `PATH=/tmp/fakerootbin:$PATH cmake --build /tmp/codex-build/s2_video_capture-host -j2`
- 结果：
  - `s2_video_client` 编译通过。
  - `s2_video_capture` 源码编译阶段通过，最终链接失败于工程现有依赖 `/usr/lib/aarch64-linux-gnu/libjpeg.so` 在当前主机环境缺失。
  - 内核外部工程未执行完整 kernel/buildroot 编译。

## 未完成项与风险

- 最大风险仍然是前视 `imx586` 的实际 MIPI lane/时序：
  - 当前前视板级资源仍是原 `dcphy + data-lanes = <1 2>` 路径。
  - `imx586` 驱动当前复用的是现有 scanner 模式，没有新增新的 2-lane 专用寄存器表。
- 因此本次改动完成的是“最小代码适配”，但是否能在真实板级资源上稳定出图，必须通过设备联调确认。
- 若设备上不存在 `/dev/imx586-strobe`，用户态会自动回退到 `/dev/sc132gs-strobe`；这保证了兼容性，但也意味着最终 strobe 路径应以设备实测为准。
- `s2_video_client` 本次未改代码，只做了兼容性验证；若后续联调发现通道号、分辨率或 FIFO 行为变化，再按最小范围补改。
