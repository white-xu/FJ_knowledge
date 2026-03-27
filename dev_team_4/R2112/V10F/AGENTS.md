# AGENTS.md

## 目的

本仓库是 R2112 V10F 项目工作区，主要包含：

- `code/`：源码、构建内容与输出内容
- `WORKFLOW/`：PRD、实施计划、修改说明、编译说明、测试用例等流程产物
- `DOCUMENT/`：项目需求与设计文档
- `DATASHEET/`：按硬件模块归类的器件资料
- `.codex/skills/`：本项目使用的本地 Codex 技能

在本仓库中工作的代理，应将这里视为 SC206E 接口板软件、RK3588 算法板软件、项目文档与版本交付流程的集成工作区。

## 开始前先看

在做任何修改前，优先阅读：

1. `code/代码说明.md`
2. `WORKFLOW/README.md`
3. 如果任务来自需求，请继续阅读对应的 `WORKFLOW/PRD/` 或 `WORKFLOW/PLAN/` 文件

以上文件定义了模块职责边界，以及本项目约定的开发执行流程。

## 项目结构

### 接口板

主要 SC206E 代码位置：

- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice`
  - 应用主程序
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/camera-sdk-demo`
  - 前视/底视摄像头取流逻辑
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/uiservice`
  - Qt 界面显示逻辑
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/kernel/msm-5.4/drivers/char/fj_ker.c`
  - 前视摄像头从模式触发逻辑
- `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/kernel/msm-5.4/drivers/spi/spi2tty/ch9434.c`
  - CH9434 SPI 转串口驱动

### 算法板

主要 RK3588 代码位置：

- `code/RK3588/io_services`
  - 智能风扇控制、外部存储管理、硬件版本检测、电源管理、WiFi-MCU 同步、主机状态上报
- `code/RK3588/lidar-code`
  - 应用主程序
- `code/RK3588/rootfs-data`
  - 应用 deb 打包与 rootfs 集成
- `code/RK3588/s2_video_capture`
  - 摄像头取流逻辑

### 流程产物目录

- `WORKFLOW/PRD/`
  - 需求输入文件
- `WORKFLOW/PLAN/`
  - 实施计划文件
- `WORKFLOW/MODIFY/`
  - 代码修改完成后的修改说明
- `WORKFLOW/UNITTEST/`
  - 实施后的测试用例或验收用例
- `WORKFLOW/COMPILE/`
  - 编译与构建相关说明

## 工作约束

- 修改范围必须严格围绕当前任务，不要顺手重构无关模块。
- 优先修改 `code/SC206E/` 或 `code/RK3588/` 下的真实源码，不要直接修改生成产物，除非任务明确要求处理打包内容。
- 不要把 `code/output/` 当作源码目录使用；该目录应视为构建或发布输出目录。
- 保持各子仓现有的命名、代码风格和工程约定。
- 如果任务来自需求，实施时应对齐对应的 `WORKFLOW/PLAN/*.md`，并在要求时同步更新 `WORKFLOW/MODIFY/` 和 `WORKFLOW/UNITTEST/`。
- 修改共享文件前先确认是否已有未提交变更，不要回退与当前任务无关的用户修改。

## 推荐执行流程

常规功能开发建议按以下顺序执行：

1. 从 `DOCUMENT/` 与 `WORKFLOW/PRD/` 确认需求
2. 审阅或编写 `WORKFLOW/PLAN/` 中的实施计划
3. 在受影响的 `code/SC206E/` 或 `code/RK3588/` 模块内完成代码修改
4. 在 `WORKFLOW/MODIFY/` 中记录修改说明
5. 在 `WORKFLOW/UNITTEST/` 中记录测试用例
6. 代码完成后再进行编译、打包
7. 只有在正确产物生成后，才进行设备升级与验证

## 验证指引

- 对 SC206E 的修改，应优先在对应应用、服务、UI 或内核驱动路径上做定向验证。
- 对 RK3588 的修改，应优先在对应服务、应用或打包路径上做定向验证。
- 如果任务涉及打包，先确认目标产物已经在约定输出路径生成，再进入升级步骤。
- 优先做最小闭环验证；只有任务明确要求端到端验证时，再执行完整编译、升级、测试流程。

## 代理协作说明

- 本仓库已在 `.codex/skills/` 中提供 PRD 分析、计划执行、编译、升级、测试、提交等技能。
- 当任务与这些流程明显匹配时，优先使用对应技能。
- 如果无法判断某个行为属于哪个模块，先查 `code/代码说明.md`，不要主观猜测。
