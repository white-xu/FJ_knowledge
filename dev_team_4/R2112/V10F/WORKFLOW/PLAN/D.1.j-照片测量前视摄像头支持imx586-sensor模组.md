# D.1.j-照片测量前视摄像头支持 imx586 sensor 模组实施分析

## 1. 需求理解

- 当前算法板共有 3 路摄像头：2 路双目 `imx586`，1 路前视 `sc132gs`。
- 本需求希望将前视摄像头由 `sc132gs` 替换为 `imx586`，并保持模组连接 `pin to pin` 不变。
- 约束要求最小化改动，并重点评估现有双目 `imx586` 驱动是否可以移植到前视链路，替换掉 `sc132gs` 驱动。
- 本次方案分析还必须结合以下资料：
  - RK3588 Camera 适配说明：`DATASHEET/RK3588/rk3588_docs/docs/cn/Linux/Camera/`
  - IMX586 sensor 手册与寄存器表：`DATASHEET/Camera/imx586/`
  - 算法板 Linux 工程：`/mnt/sdb1/code_0319/linux5.10-release-v1.4.0-20231220`
  - 应用层取流代码：`code/RK3588_V1.1/s2_video_capture`
  - 应用层客户端代码：`code/RK3588_V1.1/s2_video_client`

## 2. 现状分析

### 2.1 仓库内应用链路现状

当前需求明确指定的算法板应用链路主要集中在 `code/RK3588_V1.1/s2_video_capture`：

- `src/s2_ipc.c`
  - 启动拍照流程时会读取 `XML_CAM_SEL`，若为 `imx586` 模式则将主彩色相机模式切到 `IMX586_2K_24FPS`。
- `src/v4l2_stream.c`
  - 已支持将彩色相机 sensor 类型切换为 `SNS_IMX586`。
- `include/v4l2_driver.h`
  - 已有 `IMX586` 曝光时序参数。
- `doc/s2_camera.xml`
  - 已有 `<color_sensor_sel>` 配置，注释说明 `0: imx577 1: imx586`。

但前视链路仍明显绑定 `sc132gs`：

- `src/exp_event.c`
  - 前视触发设备固定为 `/dev/sc132gs-strobe`。
- `src/s2_ipc.c`、`src/s2_capture.c`
  - 日志和前视相机打开判断都直接按 `sc132gs` 驱动存在与否处理。
- `src/com_param.c`
  - 前视相机配置固定读取 XML 中 `device_03` 节点。
- `src/config_file.cpp`
  - 仅根据 `front_cam.width/height` 判断旋转角，不区分前视 sensor 类型。

同时，客户端调用链还涉及 `code/RK3588_V1.1/s2_video_client`：

- `src/s2_ipc_client.c`
  - 负责 IPC 请求、FIFO 打开和图像数据接收。
- `src/video_demo.cpp`
  - 负责示例抓图与 JPG 落盘。

结论：

- 当前服务端 `s2_video_capture` 是主要改动点。
- `s2_video_client` 当前未看到直接绑定 `sc132gs`/`imx586` 的 sensor 分支，原则上可不改协议。
- 但若服务端输出的前视通道号、尺寸、时序或错误码策略调整，仍需做客户端兼容性验证。

结论：

- 用户态应用层已经有一部分 `imx586` 能力可复用。
- 但“前视链路”本身仍是按 `sc132gs + vio-strobe` 架构实现，不能仅靠 XML 切换完成替换。

### 2.2 Linux 5.10 工程内核链路现状

根据需求指定路径 `/mnt/sdb1/code_0319/linux5.10-release-v1.4.0-20231220` 分析：

- `rocksdk/kernel/drivers/media/i2c/sc132gs.c`
  - 前视当前使用的单目驱动，2 lane，独立前视链路。
- `rocksdk/kernel/drivers/media/i2c/imx586.c`
  - 双目使用的驱动，4 lane，支持 `internal_master/slave` 同步模式，且依赖 `otp_eeprom`。
- `rocksdk/kernel/arch/arm64/boot/dts/rockchip/fj-a4-v20-camera.dtsi`
  - 双目 `imx586`
    - `imx586_0` 走 `i2c2`，4 lane，`internal_master`
    - `imx586_1` 走 `i2c4`，4 lane，`slave`
  - 前视 `sc132gs`
    - 走 `i2c7`
    - 使用 `mipi_dcphy0`
    - 仅 `data-lanes = <1 2>`
    - 独立 module index 为 `3`
- `rocksdk/kernel/arch/arm64/boot/dts/rockchip/fj-a4-r2112-v10.dts`
  - 彩色相机触发节点为 `rockchip,strobe`，设备名 `/dev/imx577-strobe`
  - 前视触发节点为 `rockchip,vio-strobe`，设备名 `/dev/sc132gs-strobe`

结论：

- 当前前视 `sc132gs` 与双目 `imx586` 在 I2C 总线、MIPI PHY、lane 数、同步方式、触发方式上都不是同一套资源。
- 因此“直接把双目 `imx586` 驱动拷贝给前视使用”并不可直接成立。

### 2.3 资料约束带来的附加判断

结合 `RK3588 Camera` 文档和 `IMX586` 手册，可进一步得到以下结论：

- `DATASHEET/RK3588/rk3588_docs/docs/cn/Linux/Camera/Rockchip_Developer_Guide_Linux4.4_Camera_CN.md`
  - 明确了 Sensor 适配的标准流程：上电时序、寄存器表、`v4l2_subdev_ops`、control、probe 和 dts `remote-endpoint`。
  - 这说明前视 `imx586` 适配不应只改驱动名，而必须同时核对 dts 拓扑和 sensor mode 寄存器表。
- `DATASHEET/Camera/imx586/IMX586_Software_Reference_Manual_1.0.3_中文摘要.md`
  - 明确 `IMX586` 支持 `D-PHY/C-PHY` 切换，`CSI_LANE_MODE` 可配置 2 lane 或 4 lane。
  - 这说明前视链路若实际只接了 2 lane，并非绝对不能做，但必须重新核对 lane 模式、PLL、Global Timing、输出格式和切流时序。
- `DATASHEET/Camera/imx586/IMX586-DPHY-Type1_RegisterSetting_ver10.00-10.00_MP_211108_中文摘要.md`
  - 当前提供的量产寄存器表主要以 `4 lane D-PHY RAW10` 为基线。
  - 这意味着若前视链路最终只能跑 2 lane，则现有双目寄存器表不能直接复用到前视，需要重新裁剪 mode table。

结论：

- 新增约束信息让方案更明确了：`imx586` 驱动代码具备复用价值，但“前视可直接替换双目寄存器配置”这件事仍然不能成立。
- 方案必须把“前视物理 lane 数”和“是否可直接沿用现有 4 lane 寄存器表”作为立项前置判定项。

## 3. 可行性判断

### 3.1 可以复用的部分

- `imx586.c` 驱动主体可以复用，不需要从零开发新的 sensor 驱动。
- `s2_video_capture` 中已有 `IMX586` 模式枚举、曝光时序、模式切换逻辑，可继续复用。
- 现有拍照业务流程、IPC 流程、录像/保存流程原则上可以保持不变。

### 3.2 不能直接复用的部分

- 现有双目 `imx586` 默认按双目 4-lane 主从同步设计，不等同于单前视链路。
- 前视当前走 `vio-strobe`，但 `imx586` 驱动本身依赖的是另一套彩色相机触发路径和同步寄存器。
- 前视当前 DTS 挂在 `i2c7 + dcphy + 2lane`，而双目 `imx586` 当前 DTS 挂在 `i2c2/i2c4 + dphy + 4lane`。
- 若新前视模组硬件虽然“pin to pin”兼容，但底层仍只接了当前前视连接器资源，则必须新增一个“前视用 imx586”节点，不能直接复用双目节点。

### 3.3 最终判断

- 可行，但前提是内核设备树和前视触发链路需要做适配。
- 不建议按“替换字符串/替换驱动名”的方式实现。
- 推荐方案是：
  - 复用 `imx586` 驱动代码；
  - 新增或改造“前视 `imx586`”的 DTS 节点；
  - 用户态把前视链路从“固定 `sc132gs`”改成“支持 `front sensor type` 配置”；
  - 保留现有拍照业务流程不变。

## 4. 推荐实施方案

### 4.1 内核层

目标：让前视链路能够以 `imx586` 方式被枚举、上电、出图和输出触发时序。

建议步骤：

1. 先按 RK Camera 开发指南完成前视资源盘点，以当前 `sc132gs_1` 前视节点为基准，梳理前视连接器实际挂接的：
   - I2C 地址
   - reset/power GPIO
   - MCLK 输出
   - MIPI lane 数
   - D-PHY / C-PHY 类型
   - Bayer 输出格式
   - strobe GPIO
2. 新增或替换前视 camera 节点为 `imx586_front`：
   - 优先复用 `imx586.c`
   - 但 DTS 需单独定义前视 `module-index`
   - 如果前视不是双目主从结构，应配置为单路可工作的 sync mode，优先评估 `internal_master`
3. 根据硬件实测确认：
   - 当前前视物理通道是否仅支持 2 lane
   - 若是 2 lane，而现有 `imx586` 驱动/寄存器表仅按 4 lane 配置，则需要补充前视专用 mode table
   - 若模组输出格式、位宽、bitrate 与双目不同，需要同步校验 `CSI_SIG_MODE`、`CSI_LANE_MODE`、`CSI_DT_FMT_H/L`、PLL 和 Global Timing
4. 如果新模组仍输出独立 strobe 信号到原 `vio-strobe` GPIO：
   - 保留 `rockchip,vio-strobe`
   - 仅将用户态设备名改为新的前视 sensor 语义
5. 如果新模组不再走原 `vio-strobe` 逻辑：
   - 需要重新定义前视曝光事件来源
   - 评估 `exp_event.c` 是否切换到新的触发设备
6. 按 `IMX586` 手册要求确认寄存器下载时机：
   - mode table 切换在 `SW-standby` 阶段完成
   - 曝光、增益、streaming 切换遵守 sensor 推荐时序

建议优先选择的内核实现策略：

- 策略 A：新增前视专用 `imx586` 节点和前视专用 mode table
  - 优点：不影响双目 `imx586` 流程，风险最小。
  - 缺点：需要在 `imx586.c` 内补一套前视模式区分逻辑。
- 策略 B：直接把当前前视 `sc132gs` 节点替换为 `imx586`
  - 优点：dts 表面改动少。
  - 缺点：容易和双目 `imx586` 共用逻辑耦合，且前视资源与双目资源差异较大，不推荐作为首选。

### 4.2 用户态应用层

目标：最小改动下兼容“前视 sensor 可能是 sc132gs，也可能是 imx586”。

建议步骤：

1. 在 `code/RK3588_V1.1/s2_video_capture/doc/s2_camera.xml` 或等效配置中增加“前视 sensor 类型”字段。
2. `code/RK3588_V1.1/s2_video_capture` 中前视相关逻辑改为按配置分支处理：
   - 触发设备名
   - 前视打开日志
   - 前视分辨率/旋转策略
   - 错误恢复策略
3. 若前视 `imx586` 的输出分辨率与当前 `front_cam` 标定参数不一致，需要同步检查：
   - `/fjslam_lib/ipc/calibration/calib_params.yaml`
   - 标定产物里 `front_cam.width/height`
   - 前视拍照方向和 Bayer 顺序是否仍与现有流程兼容
4. `code/RK3588_V1.1/s2_video_client` 侧重点做兼容性确认：
   - IPC 命令字是否保持不变
   - FIFO 数据结构是否保持不变
   - 前视图片保存和示例抓图流程是否无需修改
5. 尽量不改 IPC 协议和上层业务接口，保持照片测量调用方式不变。

### 4.3 打包与部署层

- 若内核 DTS 或驱动有改动，需要重新按 Linux 5.10 工程生成内核/固件产物。
- 若 `code/RK3588_V1.1/s2_video_capture` 改动，需要同步更新 rootfs 中对应二进制与配置打包内容。
- 若前视分辨率或标定模型发生变化，需要同步核对 rootfs 中标定脚本与默认参数是否需要更新。

## 5. 建议修改文件

### 5.1 RK3588 应用层代码

- `code/RK3588_V1.1/s2_video_capture/src/exp_event.c`
  - 目的：前视曝光触发设备不再写死为 `/dev/sc132gs-strobe`，改为按前视 sensor 类型选择。
- `code/RK3588_V1.1/s2_video_capture/src/s2_ipc.c`
  - 目的：相机启动时根据前视 sensor 类型决定前视链路初始化方式与日志输出。
- `code/RK3588_V1.1/s2_video_capture/src/s2_capture.c`
  - 目的：进程重启恢复场景下兼容新的前视 sensor 初始化逻辑。
- `code/RK3588_V1.1/s2_video_capture/src/com_param.c`
  - 目的：新增前视 sensor 类型配置读取接口。
- `code/RK3588_V1.1/s2_video_capture/doc/s2_camera.xml`
  - 目的：增加前视 sensor 类型配置项，作为部署默认配置。
- `code/RK3588_V1.1/s2_video_capture/src/config_file.cpp`
  - 目的：若前视 `imx586` 的默认方向/分辨率与现有 `sc132gs` 不同，需要补充兼容判断。
- `code/RK3588_V1.1/s2_video_capture/src/v4l2_stream.c`
  - 目的：确认双目 `imx586` 和前视链路同时存在时，video device 选择与 sensor 枚举逻辑不被破坏。
- `code/RK3588_V1.1/s2_video_capture/src/v4l2_driver.c`
  - 目的：若前视 `imx586` 的曝光中心、触发时序与当前实现不同，需要补充前视专用曝光换算参数。
- `code/RK3588/rootfs_data/rk3588/r2112/usr/local/bin/calibration.py`
  - 目的：若前视 sensor 更换引起标定参数格式、默认尺寸或方向变化，需要确认前视标定读取逻辑无需调整。
- `code/RK3588_V1.1/s2_video_client/src/s2_ipc_client.c`
  - 目的：确认客户端 IPC/FIFO 协议对前视 `imx586` 替换保持兼容，通常以验证为主，不预期大改。
- `code/RK3588_V1.1/s2_video_client/src/video_demo.cpp`
  - 目的：确认示例抓图、JPG 落盘和通道消费逻辑对新前视配置仍成立。

### 5.2 Linux 5.10 工程

- `/mnt/sdb1/code_0319/linux5.10-release-v1.4.0-20231220/rocksdk/kernel/arch/arm64/boot/dts/rockchip/fj-a4-v20-camera.dtsi`
  - 目的：将前视 camera 节点从 `sc132gs` 改为适配前视连接器资源的 `imx586` 节点，或新增前视 `imx586` 节点。
- `/mnt/sdb1/code_0319/linux5.10-release-v1.4.0-20231220/rocksdk/kernel/arch/arm64/boot/dts/rockchip/fj-a4-r2112-v10.dts`
  - 目的：确认前视 strobe 节点是否继续复用 `vio-strobe`，必要时调整 GPIO 或兼容名。
- `/mnt/sdb1/code_0319/linux5.10-release-v1.4.0-20231220/rocksdk/kernel/drivers/media/i2c/imx586.c`
  - 目的：若前视链路与双目链路在 lane 数、sync mode、曝光时序上存在差异，则扩展前视专用模式配置。
- `/mnt/sdb1/code_0319/linux5.10-release-v1.4.0-20231220/rocksdk/kernel/drivers/media/i2c/sc132gs.c`
  - 目的：原则上不继续增强，仅作为回退参考；若最终完全替换，可保持不动。

## 6. 实施顺序建议

1. 先做资料核对
   - 对照 `Rockchip_Developer_Guide_Linux4.4_Camera_CN.md` 明确 sensor 驱动移植的标准检查项。
   - 对照 `IMX586_Software_Reference_Manual_1.0.3` 和寄存器表确认前视目标模式是 2 lane 还是 4 lane、RAW10 还是其他格式。
2. 再做硬件资源核对
   - 确认前视 `imx586` 模组在当前板上的 lane 数、I2C 地址、MCLK、reset/pwdn、strobe 输出脚。
   - 确认是否存在 OTP，以及 OTP 接法是否兼容现有 `eeprom-ctrl`。
3. 再做内核适配
   - 先保证 `media-ctl`/`v4l2-ctl` 能枚举前视 `imx586` 并稳定出图。
4. 然后改用户态 `code/RK3588_V1.1/s2_video_capture`
   - 将前视 sensor 从写死 `sc132gs` 改为配置化。
5. 再做 `code/RK3588_V1.1/s2_video_client` 兼容性验证
   - 确认无需修改 IPC/FIFO 协议；若有差异再做最小修正。
6. 最后做 rootfs 打包与整机联调
   - 验证照片测量、前视拍照、本地保存、异常恢复。

## 7. 验证建议

### 7.1 内核侧验证

- 开机确认 `dmesg` 中前视 `imx586` probe 成功。
- 使用 `media-ctl -p` 检查前视 camera pipeline 拓扑正确。
- 使用 `v4l2-ctl` 验证前视节点连续取流稳定，无花屏、无超时。
- 检查 strobe 设备是否正常出时间戳事件。
- 若走 2 lane 前视方案，需要重点验证：
  - lane 模式是否已切到 2 lane
  - mode table 是否与当前分辨率/帧率匹配
  - 切流后是否存在首帧异常、掉帧、MIPI CRC 报错

### 7.2 应用侧验证

- 启动 `code/RK3588_V1.1/s2_video_capture`，验证照片测量前视抓拍正常。
- 校验照片是否能正常保存到本地路径。
- 校验前视方向、分辨率、清晰度、帧率是否符合需求。
- 校验异常重启后前视相机恢复逻辑是否正常。
- 使用 `code/RK3588_V1.1/s2_video_client` 示例程序验证：
  - IPC 拉流命令正常
  - FIFO 收图正常
  - JPG 落盘正常

### 7.3 回归验证

- 双目 `imx586` 拍照链路不能被此次改动破坏。
- 原前视 `sc132gs` 方案若仍需兼容，应增加配置切换回归测试。

## 8. 风险与后续建议

### 8.1 主要风险

- 最大风险不是应用层，而是硬件资源差异：
  - 前视当前为 2 lane，双目 `imx586` 为 4 lane；
  - 前视当前走 `dcphy`，双目走 `dphy`；
  - 前视当前独立 `vio-strobe`，双目 `imx586` 有主从同步逻辑。
- 如果新前视模组虽然外形 `pin to pin` 兼容，但底层仍无法满足 `imx586` 所需 lane/clock/sync 条件，则无法仅靠软件实现替换。
- 若前视模组无 OTP 或 OTP 接法不同，`imx586` 驱动中 `eeprom-ctrl` 相关流程也可能需要裁剪。
- 根据 `IMX586` 寄存器表资料，当前成熟配置主要偏向 `4 lane D-PHY RAW10`；
  - 若项目前视只能走 `2 lane`，则 bring-up 风险明显上升，需预留 mode table 调试时间。
- 若前视镜像/翻转后 Bayer 首像素顺序变化，而用户态或 ISP 未同步调整，可能出现颜色异常或标定结果失真。

### 8.2 建议

- 在开发前先补一份硬件连接表，明确前视 `imx586` 模组实际电气连接。
- 优先以“新增前视 imx586 节点 + 用户态配置化”实现，避免破坏双目 `imx586` 现有流程。
- 应用层实施时以 `code/RK3588_V1.1/s2_video_capture` 为准，不要只参考旧路径 `code/RK3588/s2_video_capture`。
- 保留 `sc132gs` 兼容路径，至少在首版联调阶段作为回退开关。

## 9. 结论

- 该需求具备落地可行性。
- 现有双目 `imx586` 驱动可以复用，但不能不做适配就直接替换前视 `sc132gs`。
- 推荐按“内核前视节点适配 + 用户态前视配置化 + 保持业务流程不变”的方案实施，改动范围最小，风险也最可控。
