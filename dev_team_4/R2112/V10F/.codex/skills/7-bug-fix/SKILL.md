---
name: 7-bug-fix
description: 用于 R2112 V10F 项目的问题定位、日志分析与修复建议输出。适用于用户要求排查 bug、分析异常现象、查看接口板或算法板日志、定位故障模块、给出修复措施，或基于日志和代码判断问题根因的场景。
---

# 7-bug-fix

## 何时使用

当用户请求符合以下任一场景时使用本技能：

1. 排查接口板或算法板异常。
2. 根据现象、日志或报错定位问题根因。
3. 分析 `fjservice`、`uiservice`、`camservice`、`io_services` 或 `fjslam_api_node` 等模块的异常。
4. 基于日志和代码给出修复建议、临时绕过方案或后续验证方案。
5. 需要连接接口板、算法板并抓取日志后再定位问题。

如果用户要的是“按计划改代码”“编译产物”“升级设备”或“执行验收测试”，优先改用对应技能：

1. `2-plan-execution`
2. `3-project-compile`
3. `4-update-sw`
4. `5-unit-test`

## 执行目标

完成一次最小闭环的问题定位，输出以下内容：

1. 问题现象复述。
2. 受影响模块判断。
3. 关键日志、关键代码路径和异常点。
4. 根因结论或当前最可能原因。
5. 可执行的修复措施。
6. 验证建议。

如果证据不足，必须明确说明“不足以定因”，并列出下一步应补充的日志、操作或环境信息。

## 执行顺序

### 1. 先理解上下文

开始前优先阅读：

1. `code/代码说明.md`
2. `WORKFLOW/README.md`
3. 如果用户提供了缺陷说明、PRD、测试记录或日志文件，再继续阅读对应文件。

先明确：

1. 问题发生在哪块板子。
2. 问题属于启动、UI、取流、通信、升级、电源、存储还是算法应用。
3. 用户是否已经提供日志、时间点、复现步骤和固件版本。

### 2. 项目与网络前提

默认按以下环境理解板间关系：

1. 接口板与算法板通过网口直连。
2. 算法板 IP：`10.33.68.254`，子网掩码：`255.255.255.0`。
3. 接口板板间网口 IP：`10.33.68.252`，子网掩码：`255.255.255.0`。
4. 接口板开机后自动开启 WiFi 热点。
5. 接口板热点 IP：`192.168.3.2`，子网掩码：`255.255.255.0`。
6. 用户提示词中若提供了 WiFi 名称，应以该热点名称为准连接设备。

### 3. 判断是否需要连设备

若本地已有充分日志或代码上下文，可先离线分析；若证据不足，再按下面环境步骤连接设备。

遇到以下任一情况，应停止继续猜测并转为收集信息：

1. 没有复现步骤。
2. 没有问题发生时间点。
3. 没有对应模块日志。
4. 异常涉及接口板与算法板协同，但只看到了单边证据。

### 4. 连接接口板

接口板接入步骤如下：

1. 按用户提供的 WiFi 热点名称连接接口板热点。
2. WiFi 密码：`12345678`。
3. 如果连接失败，本次操作结束。
4. 检查接口板网络是否可达：

```bash
ping 192.168.3.2
```

5. 如果无法 `ping` 通，本次操作结束。
6. 使用 `adb devices` 检查设备是否已连接。
7. 如未连接，执行：

```bash
adb connect 192.168.3.2:5555
```

8. 进入设备 shell：

```bash
adb shell
```

### 5. 连接算法板

算法板接入步骤如下：

1. 添加到算法板网段的路由。
2. `sudo` 密码：`Fj123456`。

```bash
sudo ip route add 10.33.68.0/24 via 192.168.3.2
```

3. 检查算法板网络是否可达：

```bash
ping 10.33.68.254
```

4. 如果无法 `ping` 通，本次操作结束。
5. 登录算法板：

```bash
ssh -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 root@10.33.68.254
```

### 6. 按模块抓日志

先根据现象锁定模块，再查看对应日志，不要无差别全量翻日志。

接口板常用日志：

1. `/data/etc/fjservice`
   日志：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/fj_service.loghaod`
2. `/data/etc/keyservice`
   日志：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/keyservice.log`
3. `/data/etc/uiservice`
   日志：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/ui_service.log`
4. `/data/etc/camservice`
   日志：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/camservice.log`
5. `/data/etc/btservice`
   日志：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/btservice.log`
6. `/data/etc/init.d/S30BoardInit`
   日志：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/S30BoardInit.log`
7. `/data/etc/init.d/S31ttyInit.sh`
   日志：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/S31ttyInit.log`
8. `/data/etc/ota/firmwareUpdate.sh`
   日志：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/ota.log`

接口板日志日期变量：

```bash
DAYS=$(($(date +%s) / 86400))
```

算法板常用日志：

1. `/usr/local/bin/io_services`
   日志：`/tmp/io_services.WARNING`、`/tmp/io_services.INFO`、`/tmp/io_services.ERROR`
2. `/fjslam_lib/fjslam_alg/lib/fjslam_api/fjslam_api_node`
   日志：`/fjslam_lib/ipc/lidarapp_log.txt`

### 7. 对照代码定位

按日志对应到源码路径，不要凭文件名猜模块边界。

接口板代码位于本地电脑：

1. 存放路径：`/mnt/sdb1/knowledge-base/dev_team_4/R2112/V10F/code/`
2. `SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice`
   主要功能：接口板主业务逻辑
3. `SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/camera-sdk-demo`
   主要功能：前视底视摄像头取流逻辑
4. `SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/uiservice`
   主要功能：QT 界面显示逻辑
5. `SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/kernel/msm-5.4/drivers/char/fj_ker.c`
   主要功能：前视摄像头从模式信号触发逻辑
6. `SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/kernel/msm-5.4/drivers/spi/spi2tty/ch9434.c`
   主要功能：`ch9434` SPI 转串口芯片驱动

算法板代码通常位于 Linux 服务器：

1. 登录方式：`ssh -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 root@172.16.3.183`
2. 存放路径：`/mnt/nvme0n1/knowledge-base/dev_team_4/R2112/V10F/code/`
3. `RK3588/io_services`
   主要功能：智能风扇控制、外部存储管理、硬件版本检测、电源管理、WiFi-MCU 同步、主机状态上报
4. `RK3588_V1.1/lidar-code`
   主要功能：应用软件
5. `RK3588_V1.1/rootfs-data`
   主要功能：负责应用 deb 软件打包

分析时遵循：

1. 充分理解接口板和算法板的代码实现逻辑。
2. 基于问题现象，分析对应的日志信息。
3. 结合异常日志和代码，分析异常点。
4. 基于异常点给出详细的修复措施。

### 8. 输出结论

结论至少包含：

1. 现象描述。
2. 影响范围。
3. 关键证据。
4. 根因判断。
5. 修复建议。
6. 验证建议。

若用户要求直接修复代码：

1. 先完成问题定位结论。
2. 再按结论最小范围修改代码。
3. 涉及正式变更时，补充 `WORKFLOW/MODIFY/` 和 `WORKFLOW/UNITTEST/` 文档。

## 输出模板

可按以下格式输出：

```markdown
# 问题定位结论

## 问题现象

## 影响模块

## 关键日志

## 关键代码路径

## 根因分析

## 修复建议

## 验证建议
```

## 约束

1. 不要在证据不足时给出确定性结论。
2. 不要修改无关模块。
3. 优先复用现有日志、脚本和服务能力。
4. 若问题涉及编译、升级、联调验证，分别切换到对应技能执行。
