---
name: 4-update-sw
description: "用于 R2112 固件联调环境下的软件更新操作技能，涵盖算法板整包升级、接口板 etc.tar.gz 升级、算法板单文件替换升级，以及全量/增量固件更新流程。执行时需先确认 WiFi、路由、网络连通性与产物存在性；任一步失败则立即终止。"
---

## 目标

在 R2112 固件联调环境中执行软件更新操作，支持以下场景：

- 算法板全量升级应用软件 `deb` 包
- 接口板全量升级应用软件 `etc.tar.gz` 包
- 算法板增量升级单个程序文件
- 接口板增量升级本次修改的软件
- 执行全量固件更新流程
- 执行增量固件更新流程

## 调试环境说明

1. 接口板与算法板通过网口直连。
2. 算法板 IP：`10.33.68.254`，子网掩码：`255.255.255.0`。
3. 接口板开机后自动开启 WiFi 热点。
4. 接口板 WiFi IP：`192.168.3.2`，子网掩码：`255.255.255.0`。
5. 电脑需开启 WiFi 模块，并连接接口板热点；热点名称需由用户在提示词中提供。
6. 接口板 WiFi 密码：`12345678`。
7. 添加本机到算法板路由时使用的 `sudo` 密码：`Fj123456`。
8. 算法板 `SSH/SCP` 端口：`1922`。
9. 算法板登录密钥：`/home/fj/code/R2112_V10F/rk3588_id_rsa.release`。
10. 接口板 `adb shell` 用户名/密码：`root` / `oelinux123`。

## 输入要求

用户至少应提供以下信息：

- 接口板 WiFi 热点名称
- 要执行的升级技能或场景

如需执行升级，还需能定位最近一次编译产物目录 `code/output/年-月日-时分/`，并根据目标操作找到对应文件。

## 通用执行规则

1. 先检查网络连通性、路由、设备可达性和产物存在性，再执行传输和升级。
2. 任一步骤失败，立即终止，不继续后续操作。
3. 访问算法板前，先添加本机到算法板的路由：

```bash
sudo ip route add 10.33.68.0/24 via 192.168.3.2
```

4. 凡是要求检查文件是否存在的步骤，若产物不存在，则直接终止本次操作。
5. 不擅自修改固定 IP、端口、密钥路径、账号密码和目标安装路径。

## 技能 1：算法板全量升级应用软件 `deb` 包

### 目标产物

- `code/output/年-月日-时分/RK3588/fj-a4-r2112-年月日时分-版本号-校验码.deb`

### 执行步骤

1. 添加本机到算法板的路由配置：

```bash
sudo ip route add 10.33.68.0/24 via 192.168.3.2
```

2. 检查是否可以 `ping` 通算法板 IP：

```bash
ping 10.33.68.254
```

若无法连通，则结束本次操作。

3. 将升级包拷贝到算法板：

```bash
scp -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 code/output/年-月日-时分/RK3588/fj-a4-r2112-年月日时分-版本号-校验码.deb /root/
```

说明：路径中的 `年-月日-时分` 为最近一次编译的固件包目录，`fj-a4-r2112-年月日时分-版本号-校验码.deb` 为包命名规则。

4. 登录算法板并执行升级命令：

```bash
ssh -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 root@10.33.68.254
cd /root/
dpkg -i --force-overwrite /root/fj-a4-r2112-年月日时分-版本号-校验码.deb
```

5. 升级结束后，重启算法板：

```bash
reboot -f
```

## 技能 2：接口板全量升级应用软件 `etc.tar.gz`

### 目标产物

- `code/output/年-月日-时分/SC206E/etc.tar.gz`

### 执行步骤

1. 检查是否可以 `ping` 通接口板 IP：

```bash
ping 192.168.3.2
```

若无法连通，则结束本次操作。

2. 使用 `adb devices` 检查是否有设备：

```bash
adb devices
```

若没有设备，则执行：

```bash
adb connect 192.168.3.2:5555
```

3. 推送升级包到接口板：

```bash
adb push code/output/年-月日-时分/SC206E/etc.tar.gz /etc/etc.tar.gz
```

说明：路径中的 `年-月日-时分` 为最近一次编译的固件包目录。

4. 校验接口板上的 `/etc/etc.tar.gz` 是否与本地文件一致。

本地文件 `md5`：

```bash
md5sum code/output/年-月日-时分/SC206E/etc.tar.gz
```

接口板文件 `md5`：

```bash
adb shell
md5sum /etc/etc.tar.gz
```

进入 `adb shell` 后，按需输入用户名密码 `root` / `oelinux123`。

若两端 `md5` 不一致，则提示错误并终止本次操作。

5. 在接口板上执行重启：

```bash
reboot -f
```

## 技能 3：算法板增量升级 `io_services`

### 前置检查

- 确认存在文件：`code/output/年-月日-时分/RK3588/io_services`

### 执行步骤

1. 添加本机到算法板的路由配置：

```bash
sudo ip route add 10.33.68.0/24 via 192.168.3.2
```

2. 检查是否可以 `ping` 通算法板 IP：

```bash
ping 10.33.68.254
```

若无法连通，则结束本次操作。

3. 将文件拷贝到算法板：

```bash
scp -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 code/output/年-月日-时分/RK3588/io_services /root/
```

4. 登录算法板并执行升级命令：

```bash
mv /root/io_services /usr/local/bin/io_services
chmod 777 /usr/local/bin/io_services
```

## 技能 4：算法板增量升级 `fjslam_api_node`

### 前置检查

- 确认存在文件：`code/output/年-月日-时分/RK3588/fjslam_api_node`

### 执行步骤

1. 添加本机到算法板的路由配置：

```bash
sudo ip route add 10.33.68.0/24 via 192.168.3.2
```

2. 检查是否可以 `ping` 通算法板 IP：

```bash
ping 10.33.68.254
```

若无法连通，则结束本次操作。

3. 将文件拷贝到算法板：

```bash
scp -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 code/output/年-月日-时分/RK3588/fjslam_api_node /root/
```

4. 登录算法板并执行升级命令：

```bash
mv /root/fjslam_api_node /fjslam_lib/fjslam_alg/lib/fjslam_api/fjslam_api_node
chmod 777 /fjslam_lib/fjslam_alg/lib/fjslam_api/fjslam_api_node
```

## 技能 5：算法板增量升级 `fj_execute`

### 前置检查

- 确认存在文件：`code/output/年-月日-时分/RK3588/fj_execute`

### 执行步骤

1. 添加本机到算法板的路由配置：

```bash
sudo ip route add 10.33.68.0/24 via 192.168.3.2
```

2. 检查是否可以 `ping` 通算法板 IP：

```bash
ping 10.33.68.254
```

若无法连通，则结束本次操作。

3. 将文件拷贝到算法板：

```bash
scp -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 code/output/年-月日-时分/RK3588/fj_execute /root/
```

4. 登录算法板并执行升级命令：

```bash
mv /root/fj_execute /usr/local/bin/fj_execute
chmod 777 /usr/local/bin/fj_execute
```

## 技能 6：算法板增量升级 `fj_dbg.sh`

### 前置检查

- 确认存在文件：`code/output/年-月日-时分/RK3588/fj_dbg.sh`

### 执行步骤

1. 添加本机到算法板的路由配置：

```bash
sudo ip route add 10.33.68.0/24 via 192.168.3.2
```

2. 检查是否可以 `ping` 通算法板 IP：

```bash
ping 10.33.68.254
```

若无法连通，则结束本次操作。

3. 将文件拷贝到算法板：

```bash
scp -i /home/fj/code/R2112_V10F/rk3588_id_rsa.release -P 1922 code/output/年-月日-时分/RK3588/fj_dbg.sh /root/
```

4. 登录算法板并执行升级命令：

```bash
mv /root/fj_dbg.sh /usr/local/bin/fj_dbg.sh
chmod 777 /usr/local/bin/fj_dbg.sh
```

## 技能 10：接口板增量升级本次修改的软件

### 前置检查

1. 检查是否可以 `ping` 通接口板 IP：

```bash
ping 192.168.3.2
```

若无法连通，则结束本次操作。

2. 使用 `adb devices` 检查是否有设备：

```bash
adb devices
```

若没有设备，则执行：

```bash
adb connect 192.168.3.2:5555
```

### 执行步骤

1. 检查 `code/output/年-月日-时分/SC206E/etc/` 目录下是否存在以下文件：

- `btservice`
- `camservice`
- `ch9434.ko`
- `fj_ker.ko`
- `keyservice`
- `uiservice`

若存在，则使用 `adb push` 推送到接口板目录 `/data/etc/`。

2. 检查 `code/output/年-月日-时分/SC206E/etc/init.d/` 目录下是否存在以下文件：

- `init_qti`
- `S30BoardInit`
- `S31ttyInit`
- `S32UsbFsFormat`
- `S33AutoTest`

若存在，则使用 `adb push` 推送到接口板目录 `/data/etc/init.d/`。

3. 检查 `code/output/年-月日-时分/SC206E/etc/lib64/` 目录下是否存在以下文件：

- `libbluetooth.so`
- `libfjservice.so`
- `libql_bluetooth.so`
- `libql_bt.so`

若存在，则使用 `adb push` 推送到接口板目录 `/data/etc/lib64/`。

4. 检查 `code/output/年-月日-时分/SC206E/etc/shell/` 目录下是否存在以下文件：

- `fj_daemon`
- `fj_dbg.sh`
- `fj_execute`
- `fj_iot.sh`
- `fj_log.sh`

若存在，则使用 `adb push` 推送到接口板目录 `/data/etc/shell/`。

5. 检查 `code/output/年-月日-时分/SC206E/etc/ota/` 目录下是否存在以下文件：

- `firmwareUpdate.sh`

若存在，则使用 `adb push` 推送到接口板目录 `/data/etc/ota/`。

6. 登录接口板，对步骤 1 至步骤 5 中拷贝的文件分别增加可执行权限：

```bash
adb shell
```

进入 `adb shell` 后，按需输入用户名密码 `root` / `oelinux123`。

7. 在接口板上执行重启：

```bash
reboot -f
```

## 场景一：全量固件更新流程

1. 按照提示词中提到的 WiFi 热点名称，连接接口板热点，WiFi 密码为 `12345678`；如果连接失败，则结束本次操作。
2. 按照技能 1 的说明，全量更新算法板应用软件 `deb` 包。
3. 按照技能 2 的说明，全量更新接口板应用软件 `etc.tar.gz` 包。
4. 等待接口板和算法板重启。
5. 重新连接接口板 WiFi，检查是否可以 `ping` 通 `192.168.3.2`；如果不通，等待 5 分钟后退出。
6. 添加本机到算法板的路由配置：

```bash
sudo ip route add 10.33.68.0/24 via 192.168.3.2
```

7. 检查是否可以 `ping` 通 `10.33.68.254`；如果不通，等待 5 分钟后退出。

## 场景二：增量固件更新流程

1. 按照提示词中提到的 WiFi 热点名称，连接接口板热点，WiFi 密码为 `12345678`；如果连接失败，则结束本次操作。
2. 执行技能 3。
3. 执行技能 4。
4. 执行技能 5。
5. 执行技能 6。
6. 执行技能 10。
7. 等待接口板和算法板重启。
8. 重新连接接口板 WiFi，检查是否可以 `ping` 通 `192.168.3.2`；如果不通，等待 5 分钟后退出。
9. 添加本机到算法板的路由配置：

```bash
sudo ip route add 10.33.68.0/24 via 192.168.3.2
```

10. 检查是否可以 `ping` 通 `10.33.68.254`；如果不通，等待 5 分钟后退出。

## 失败终止条件

出现以下任一情况，必须立即停止并说明失败原因：

- 无法连接指定接口板 WiFi 热点
- 无法 `ping` 通接口板 `192.168.3.2`
- 无法 `ping` 通算法板 `10.33.68.254`
- 未找到所需升级产物
- `adb devices` 无设备且 `adb connect` 失败
- `scp`、`ssh`、`adb push` 或板端替换操作失败
- `md5` 校验不一致
- 板端重启失败，或重启后在规定时间内无法恢复连通

## 输出要求

执行本技能时，应向用户明确反馈：

- 当前执行的是哪一个技能或场景
- 使用的具体产物路径
- 每一步是否成功
- 如果失败，失败步骤与终止原因
- 如果成功，重启后的连通性检查结果
