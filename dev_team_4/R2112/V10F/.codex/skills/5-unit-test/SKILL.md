---
name: 5-unit-test
description: "用于 R2112 联调环境下的基础单元测试与调试接入说明。适用于连接接口板 WiFi、登录接口板与算法板、以及定位接口板和算法板日志的场景。执行前需先确认网络连通性；任一步失败则停止后续操作。"
---

# 单元测试技能说明

## 目标

在 R2112 联调环境中，为单元测试、日志排查和基础调试提供统一的接入说明，包括：

- 调试环境网络信息
- 接口板登录方法
- 算法板登录方法
- 接口板与算法板日志路径

## 调试环境说明

- 接口板与算法板通过网口直连。
- 算法板 IP：`10.33.68.254`
- 算法板子网掩码：`255.255.255.0`
- 接口板开机后会自动开启 WiFi 热点。
- 接口板 WiFi IP：`192.168.3.2`
- 接口板 WiFi 子网掩码：`255.255.255.0`
- 电脑需开启 WiFi 模块，并连接接口板热点。
- WiFi 热点名称需要由用户在提示词中提供。

## 接口板登录方法

### 前置条件

- 已知接口板 WiFi 热点名称。
- 电脑已启用 WiFi。

### 执行步骤

1. 连接接口板热点，密码固定为 `12345678`。

   如果连接失败，本次操作结束。

2. 检查是否可以连通接口板：

```bash
ping 192.168.3.2
```

   如果无法 `ping` 通，本次操作结束。

3. 检查 `adb` 设备：

```bash
adb devices
```

   如果没有设备，执行：

```bash
adb connect 192.168.3.2:5555
```

4. 登录接口板：

```bash
adb shell
```

   输入以下账号密码：

- 用户名：`root`
- 密码：`oelinux123`

## 算法板登录方法

### 前置条件

- 已连接接口板热点。
- 接口板可正常访问。

### 执行步骤

1. 添加本机到算法板网段的路由，`sudo` 密码为 `Fj123456`：

```bash
sudo ip route add 10.33.68.0/24 via 192.168.3.2
```

2. 检查是否可以连通算法板：

```bash
ping 10.33.68.254
```

   如果无法 `ping` 通，本次操作结束。

3. 使用 SSH 登录算法板：

```bash
ssh -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 root@10.33.68.254
```

## 接口板日志路径

在接口板上先执行：

```bash
DAYS=$(($(date +%s) / 86400))
```

随后按服务名称查看对应日志：

- `/data/etc/fjservice`
  日志路径：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/fj_service.log`
- `/data/etc/keyservice`
  日志路径：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/keyservice.log`
- `/data/etc/uiservice`
  日志路径：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/ui_service.log`
- `/data/etc/camservice`
  日志路径：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/camservice.log`
- `/data/etc/btservice`
  日志路径：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/btservice.log`
- `/data/etc/init.d/S30BoardInit`
  日志路径：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/S30BoardInit.log`
- `/data/etc/init.d/S31ttyInit.sh`
  日志路径：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/S31ttyInit.log`
- `/data/etc/ota/firmwareUpdate.sh`
  日志路径：`/data/mmc2/log/$(date +"%Y%m%d")-${DAYS}/ota.log`

## 算法板日志路径

- `/usr/local/bin/io_services`
  日志路径：`/tmp/io_services.WARNING`、`/tmp/io_services.INFO`、`/tmp/io_services.ERROR`
- `/fjslam_lib/fjslam_alg/lib/fjslam_api/fjslam_api_node`
  日志路径：`/fjslam_lib/ipc/lidarapp_log.txt`

## 执行约束

- 任何网络连通性检查失败，必须立即停止本次操作。
- 不擅自修改既定 IP、端口、用户名、密码、密钥路径。
- 在接口板和算法板登录前，优先完成连通性验证。
