---
name: rtk-ota
description: Debug and validate RTK or GNSS OTA or serial-upgrade flows that involve adb-connected devices, local binary builds, pushing executables or firmware to `/data`, running upgrade commands on-device, collecting logs, analyzing bootloader, reset, XMODEM, or package-download failures, and repeating upgrades for stability checks. Use when the user asks to调试 OTA 升级、通过 adb 上传并执行升级程序、分析升级日志失败原因、连续重跑升级验证稳定性、或整理升级调试过程。
---

# RTK OTA

用于通过 `adb` 调试设备上的 OTA、串口升级、bootloader 下载、XMODEM 传输和稳定性回归。

## 何时使用

当任务包含以下任一内容时使用本技能：

- 构建升级工具并推送到设备
- 通过 `adb shell` 在设备上执行升级命令
- 上传可执行文件、固件包或配置到 `/data`
- 抓取并分析升级日志
- 定位自动复位、进入 bootloader、菜单命令、XMODEM 握手、包传输失败
- 连续多次重跑升级并统计成功率

如果任务只是在本地看代码，不涉及设备连接、上传、执行或日志分析，不使用本技能。

## 核心原则

- 先确认连接，再上传，再执行，再分析
- 每次设备执行都记录完整命令和退出码
- 不只看最终报错，要按升级阶段切分日志
- 出现头文件结构变更后，优先全量重编，而不是增量编译
- 稳定性验证时保留原始日志文件，汇总结论从日志提取，不凭记忆描述

## 标准流程

### 1. 建立本地上下文

先确认：

- 可执行文件名
- 固件包路径
- 设备侧工作目录，通常是 `/data`
- 升级命令模板
- 是否需要先 `make` 或全量重编

如果修改过头文件、结构体、公共宏或函数签名，优先执行全量重编，例如：

```bash
rm -f *.o winconfig && make
```

不要默认相信增量编译结果。

### 2. 检查 adb 连接

优先确认设备在线：

```bash
adb devices
adb shell 'pwd'
```

如果设备需要先登录系统环境，再继续后续操作，当前已知凭据为：

- 用户名：`linux`
- 密码：`oelinux123`

适用要求：

- 当设备串口、控制台或图形登录界面要求输入系统账号时，使用上述凭据
- `adb shell` 本身通常不会交互式要求输入用户名和密码；如果 adb 已可直接进入 shell，则无需重复登录
- 如果设备处于未完全启动状态，应先确认系统已完成启动并可进入 shell，再执行升级命令

如果设备不在线、未授权或 shell 不可用，先停止后续上传和执行。

### 3. 上传文件到设备

典型命令：

```bash
adb push winconfig /data/winconfig
adb push firmware.pkg /data/firmware.pkg
adb shell 'chmod +x /data/winconfig'
```

要点：

- 上传后确认路径和文件名与执行命令一致
- 可执行文件通常需要 `chmod +x`
- 如果设备端命令依赖相对路径，应先 `cd /data`

### 4. 执行升级命令

统一用可复制的完整命令，并打印退出码：

```bash
adb shell 'cd /data && ./winconfig ...; echo EXIT:$?'
```

如果预计执行时间较长：

- 给命令足够等待时间
- 分段轮询输出
- 不要因为中间长时间无输出就误判为失败

### 5. 按阶段分析日志

分析时按以下阶段切分：

1. 参数打印和文件选择
2. GPIO 或硬件复位
3. 自动复位命令，例如 `unlog`、`reset`
4. 进入下载模式，例如 `0x08` 或 `T@T@`
5. 进入 `boot>` 菜单
6. 发送菜单命令，例如 `2\r\n`
7. XMODEM 握手，重点看 `C`、`NAK`、`ACK`
8. boot 包传输
9. app 包传输
10. 最终复位和退出码

不要只盯着最后一行错误码。

## 常见故障模式

### 自动复位失败

特征：

- 日志持续打印 `send unlog`
- 返回 `ret=-302` 或类似超时错误

优先检查：

- 工作态波特率是否正确
- 设备是否真的在 CLI 可响应状态
- 上电或复位后是否需要额外稳定等待
- 是否应在特定升级模式下允许“自动复位失败后继续尝试进入 bootloader”

### 已进入 `boot>`，但首帧反复重发

特征：

- 已看到 `boot>`
- 已发送下载命令
- `send_size` 长时间停在 `1024`
- 返回 `ret=-203` 或 XMODEM 非法字符类错误

优先检查：

- `2\r\n` 后设备是否真的进入 XMODEM 接收态
- 是否已收到 `C` 或 `NAK`
- 程序是否在进入 `xmodem_send()` 前把起始字符清空了
- 菜单回显或日志输出是否混入协议流

### 运行中段错误

优先检查：

- 最近是否改过结构体定义但没有全量重编
- 是否存在缓冲区越界、`strcpy`、`memcpy`、索引越界问题
- 设备上的二进制是否确实为最新版本

## 推荐调试动作

### 单次验证

1. 本地编译
2. `adb push`
3. 设备侧执行并打印 `EXIT:$?`
4. 对照源码中的错误码和状态机位置定位

### 稳定性验证

多次重跑时，把每轮完整日志落到本地文件：

```bash
for i in 1 2 3 4 5; do
  printf '===== RUN %d START =====\n' "$i" >> run.log
  adb shell 'cd /data && ./winconfig ...; echo EXIT:$?' >> run.log 2>&1
  printf '===== RUN %d END =====\n\n' "$i" >> run.log
done
```

然后提取：

- `upgrade boot success.`
- `upgrade success.`
- `upgrade fail.`
- `EXIT:`

用这些原始行汇总成功率。

## 输出要求

向用户汇报时优先给出：

- 使用的设备命令
- 结果是成功还是失败
- 失败发生在哪个升级阶段
- 对应错误码含义
- 最可能原因
- 是否已经通过复测或多轮稳定性验证
- 原始日志文件路径

如果做了修复，再补充：

- 修改了哪些文件
- 为什么这些改动能解释并修复日志现象
- 编译和设备侧验证结果

## 设备操作注意事项

- 不要默认设备上已有最新二进制，修改后重新上传
- 不要假设相对路径正确，明确 `cd /data`
- 不要省略退出码
- 对长时间运行命令，使用轮询等待，不要频繁中断
- 如果升级命令会改写 boot 或 app，默认这是高影响操作，执行前确认目标文件和参数完全正确
- 如果设备重启后需要重新进入系统登录态，先确认 `linux / oelinux123` 可正常登录，再继续 adb 或后续验收

## 触发示例

- 帮我把升级工具 adb 上传到设备并执行 OTA，看看结果
- 分析这个升级日志为什么失败
- 连续重跑 5 次升级，验证稳定性并汇总日志
- 调试 RTK 设备 `boot>` 之后 XMODEM 卡首帧的问题
- 把这次 adb OTA 调试流程整理成可复用方法
