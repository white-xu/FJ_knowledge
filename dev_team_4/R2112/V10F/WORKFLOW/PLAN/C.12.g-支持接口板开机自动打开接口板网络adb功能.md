# C.12.g-支持接口板开机自动打开接口板网络adb功能

## 1. 需求理解

当接口板存在 `/data/debug` 文件时，设备开机后应自动打开接口板网络 ADB 调试和 SSH 远程登录能力，避免每次都需要手簿端手动打开调试开关。

约束如下：

- 必须先理解手簿当前打开网络 ADB 的实现链路，核心函数为 `net_adbd_enable`
- 只修改 `fjservice` 工程内代码
- 尽量复用现有流程，保持最小改动

## 2. 现状分析

### 2.1 手簿打开网络 ADB 的现有链路

当前手簿下发 `SET_WIFI_ADB_ENABLE` 命令后，接口板执行路径如下：

1. `fj_api.c`
   - `case SET_WIFI_ADB_ENABLE:` 调用 `net_adbd_enable(Recv_Buffer[12])`
2. `host/fj_host.c`
   - `net_adbd_enable(1)` 执行 `/data/etc/shell/fj_execute net_adbd_en 1`
   - 同时更新内存状态 `g_net_adbd_en = 1`
3. `etc/shell/fj_execute`
   - `net_adbd_en_func 1` 执行以下动作：
   - `setprop service.adb.tcp.port 5555`
   - 配置 5555 端口放行规则
   - 杀掉旧的 `adbd` / `adbd_passwd` 并重新拉起
   - 调用 `sshd_enable_func` 打开 1922 端口 SSH
   - 调用 `start_n2n_func`

结论：手簿开关不是单纯打开 ADB，而是完整打开“网络 ADB + SSH + 相关网络规则”的统一链路。

### 2.2 开机阶段的现有实现

`etc/init.d/S30BoardInit` 中的 `adbdInit()` 已经对 `/data/debug` 做了启动判断：

- 存在 `/data/debug` 时：
  - `setprop service.adb.tcp.port 5555`
  - 添加 `192.168.3.2 -> 5555` 放行规则
  - 启动 `/data/adbd`

但这条链路存在明显不足：

- 没有调用 `sshd_enable_func`，因此 SSH 不会随开机自动打开
- 没有更新 `g_net_adbd_en`，手簿读到的“网络 ADB 开关状态”可能仍为关闭
- 与手簿开关路径不一致，后续行为依赖多条分散逻辑，维护成本高

### 2.3 代码中已有的补偿逻辑

`etc/shell/fj_execute` 中还存在两处“补偿性打开”逻辑：

- `wifi_power_on_connect_func()` 在满足特定 WiFi 连接条件时会执行 `net_adbd_en 1`
- `wifi_ip_report()` 在 `wlan1` 获取到地址后也会执行 `net_adbd_en 1`

这说明项目中已经意识到“调试态需要补开网络 ADB”，但当前实现分散在多个启动/网络事件点上，仍没有形成统一、稳定的开机入口。

## 3. 推荐实施方案

### 3.1 方案原则

- 不新增新的 ADB/SSH 控制逻辑
- 直接复用手簿已验证的 `net_adbd_enable(1)` 链路
- 将“开机自动打开调试能力”的触发时机挂到 `fjservice` 主启动流程中

### 3.2 推荐改动

建议仅修改 `fj_main.c`：

1. 在 `main_entry()` 的启动流程后段增加 `/data/debug` 判断
2. 当检测到 `/data/debug` 存在时，直接调用 `net_adbd_enable(1)`
3. 建议放在 `wifi_power_on_connect()` 附近或其后执行

推荐原因：

- 此时 `fjservice` 主要线程、网络相关初始化已完成，调用统一开关链路更稳妥
- 可直接复用手簿当前能力，自动带起 SSH 和相关规则
- 可同步更新 `g_net_adbd_en`，避免手簿状态显示与真实状态不一致
- 满足“只修改 fjservice 功能代码”和“最小改动”的要求

### 3.3 不推荐的方向

不建议在 `S30BoardInit` 里继续扩展一套新的 SSH 打开逻辑，原因如下：

- 会继续加剧“开机路径”和“手簿路径”分叉
- 状态变量 `g_net_adbd_en` 仍然无法自然同步
- 后续若 `net_adbd_enable()` 链路调整，启动脚本也需要重复维护

## 4. 计划修改文件

### 4.1 直接修改文件

1. `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_main.c`
   - 改动目的：
   - 在 `fjservice` 开机主流程中增加 `/data/debug` 检测
   - 调用 `net_adbd_enable(1)`，统一复用手簿打开网络 ADB 的现有流程

### 4.2 复用但不建议修改的文件

1. `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/host/fj_host.c`
   - 复用目的：
   - 使用现有 `net_adbd_enable()` 作为统一入口

2. `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/shell/fj_execute`
   - 复用目的：
   - 复用 `net_adbd_en_func()`、`sshd_enable_func()` 和已有 iptables/进程拉起逻辑

3. `code/SC206E/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/etc/init.d/S30BoardInit`
   - 现状说明：
   - 该文件已经在 `/data/debug` 下打开过基础 adbd
   - 本次建议保持不动，避免扩大改动面

## 5. 建议验证项

### 5.1 正向验证

设备存在 `/data/debug` 文件并重启后，验证：

1. `getprop service.adb.tcp.port` 返回 `5555`
2. `ps | grep adbd` 可见网络 ADB 进程
3. `pidof sshd` 可见 SSH 进程
4. `iptables -S INPUT | grep 5555` 存在 ADB 放行规则
5. `iptables -S INPUT | grep 1922` 存在 SSH 放行规则
6. 手簿读取到的网络 ADB 状态字段为打开

### 5.2 反向验证

删除 `/data/debug` 文件并重启后，验证：

1. 不自动打开网络 ADB
2. 不自动打开 SSH
3. 手簿状态显示关闭

### 5.3 回归验证

1. 手簿原有“打开/关闭网络 ADB”功能仍可正常控制
2. Type-C 插拔场景下 `adbd` 启动行为不回归
3. 工厂模式下原有 `adbd` 行为不回归

## 6. 风险与后续建议

### 6.1 风险

1. 当前 `net_adbd_en_func()` 对 5555 端口规则使用 `iptables -I`，重复执行可能产生重复规则
2. `S30BoardInit`、`wifi_power_on_connect_func()`、`wifi_ip_report()`、新增开机调用点都可能触发“再次打开网络 ADB”，虽然通常无害，但日志会重复，规则也可能重复
3. `sshd_enable_func()` 依赖 `/data/etc/ssh/sshd.config` 和密钥文件，若产物异常缺失会导致 SSH 打开失败

### 6.2 后续建议

1. 若本次落地后确认会重复插入规则，可在后续小优化中为 `net_adbd_en_func()` 增加去重处理
2. 若希望 `fjservice` 异常重启后状态也保持一致，可进一步评估在 `APP_RUN_RESTART` 场景下是否也要依据 `/data/debug` 重新同步一次 `g_net_adbd_en`

## 7. 本次分析结论

该需求建议通过“在 `fjservice` 开机主流程中自动调用 `net_adbd_enable(1)`”实现，而不是新增独立脚本逻辑。这样可以最小化修改范围，直接复用手簿已上线的网络 ADB 打开链路，同时补齐 SSH 自动打开和状态同步问题。
