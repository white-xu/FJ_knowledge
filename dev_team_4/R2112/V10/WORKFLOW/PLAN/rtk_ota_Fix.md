# UM982 OTA 调试修复记录

## 1. 背景

本次问题发生在设备侧 OTA/串口升级流程中，升级工具为本仓库生成的 `winconfig`，目标设备通过 `adb` 连接，升级命令为：

```bash
./winconfig -d /dev/ttyHS1 -b 460800 -w 460800 -reset -p ./um980_R4.10Build16606_20250222.pkg -m T@T@
```

目标包括：

- 理解本地升级代码逻辑
- 分析失败日志
- 修复升级失败问题
- 在设备上重新验证
- 连续执行 5 次稳定性测试
- 沉淀可复用调试方法

## 2. 初始代码理解

首先梳理了以下关键文件：

- `serial_upgrade_example.c`
- `serial_upgrade_example.h`
- `upgrade.c`
- `upgrade.h`
- `xmodem.c`
- `xmodem.h`
- `Makefile`

得到的关键结论：

- 主程序入口在 `serial_upgrade_example.c`
- 升级状态机在 `upgrade.c`
- XMODEM 发送在 `xmodem.c`
- 工具依赖 `adb` 推送到设备 `/data`
- 升级流程分为 boot 升级和 app 升级
- `T@T@` 模式下会尝试进入 `boot>` 菜单，再发送下载命令

随后输出了项目说明文档：

- `README.md`

## 3. 首次日志分析

分析 `log.txt` 后，发现初始问题分为两段：

### 3.1 boot 阶段失败

日志现象：

- 连续打印 `-----send unlog`
- 最终 `upgrade boot fail. ret=-302`

对应代码错误码：

- `ERROR_AUTO_RESET_TIMEOUT`

判断：

- 自动复位阶段等待设备对 `unlog/reset` 命令响应超时
- 设备未按预期进入可响应命令的工作态

### 3.2 app 阶段失败

日志现象：

- 成功进入 `boot>`
- 成功识别 boot 版本
- `download firmware` 后进度一直卡在 `send_size: 1024`
- 最终 `upgrade fail. ret=-203`

对应代码错误码：

- `ERROR_XMODEM_ILLEGAL_CHAR`

判断：

- 已经进入菜单，但设备没有真正进入干净的 XMODEM 接收态
- 首帧反复发送，接收端返回了非预期字符

## 4. 第一次修复

针对两个主要故障，做了第一轮修改：

### 4.1 自动复位前增加等待

在 `upgrade.c` 的自动复位逻辑前增加稳定等待，减少设备还未准备好就发送 `unlog/reset` 的概率。

### 4.2 增加 XMODEM 起始字符保留机制

修改文件：

- `upgrade.c`
- `xmodem.h`
- `xmodem.c`

主要逻辑：

- `2\r\n` 后不再立刻进入 XMODEM
- 先等待设备返回 `C` 或 `NAK`
- 收到后保存到 `pending_char`
- `xmodem_send()` 不再把这个起始字符清空

这样修复了：

- 已发出下载命令
- 设备已准备好开始 XMODEM
- 但发送端在进入传输函数时把起始字符冲掉

## 5. 第一次设备复测结果

将二进制通过 `adb` 上传到设备：

```bash
adb push winconfig /data/winconfig
adb shell 'chmod +x /data/winconfig && cd /data && ./winconfig ...'
```

结果：

- 设备端命令能执行
- 但 boot 和 app 两个阶段都停在自动复位阶段
- 仍返回 `ret=-302`

结论：

- 新增的 XMODEM 修复尚未生效
- 当前主要阻塞点仍然是自动复位失败

## 6. 第二次修复

为绕过自动复位阻塞，在 `upgrade.c` 中增加了 fallback：

- 如果 `T@T@` 模式下自动复位失败
- 不直接返回
- 打印告警
- 继续尝试直接进入 `T@T@` 下载模式

新增日志：

```text
[WARN]: auto reset failed, continue to try T@T@ download mode directly.
```

## 7. 触发段错误与进一步定位

在启用 fallback 后，设备端出现：

```text
Segmentation fault (core dumped)
EXIT:139
```

进一步定位发现两类问题。

### 7.1 `check_serial_return()` 有缓冲区处理风险

原逻辑存在：

- `data_buff[ret] = 0` 越界风险
- `strcpy(data_buff, data_buff + ret - keyword_size)` 处理不安全

修复方式：

- 限制 `ret` 上界
- 使用 `memmove`
- 显式补零

### 7.2 结构体修改后未全量重编

由于在 `xmodem.h` 中新增了 `pending_char` 字段，而 `Makefile` 没有头文件依赖，第一次只重编了：

- `upgrade.o`
- `xmodem.o`

但 `serial_upgrade_example.o` 没有重编，导致：

- 不同目标文件对 `struct_xmodem_t` 的内存布局理解不一致
- 在设备上运行时触发段错误

最终通过全量重编解决：

```bash
rm -f *.o winconfig && make
```

## 8. 修复后的关键验证结果

全量重编并重新上传后，再次执行设备命令，结果明显改善：

- boot 阶段成功
- 成功进入 `boot>`
- boot 包成功传输
- app 阶段成功进入下载
- app 包从 0% 持续传输到 100%
- 最终输出 `upgrade success.`
- 退出码 `EXIT:0`

关键结果：

```text
upgrade boot success.
...
data_size: 2932736==========>send_size: 2932736========>progress: 100%
[INFO]: receive ACK
reset boardcard:
upgrade success.
EXIT:0
```

## 9. 5 次稳定性验证

为了验证稳定性，执行了 5 次连续 OTA 升级，并将完整日志保存到：

- `stability_test_5runs.log`

执行方式：

```bash
for i in 1 2 3 4 5; do
  printf '===== RUN %d START =====\n' "$i" >> stability_test_5runs.log
  adb shell 'cd /data && ./winconfig -d /dev/ttyHS1 -b 460800 -w 460800 -reset -p ./um980_R4.10Build16606_20250222.pkg -m T@T@; echo EXIT:$?' >> stability_test_5runs.log 2>&1
  printf '===== RUN %d END =====\n\n' "$i" >> stability_test_5runs.log
done
```

结果：

- 5/5 全部成功
- 每次都完成 `upgrade boot success.`
- 每次都完成 `upgrade success.`
- 每次退出码都是 `EXIT:0`

汇总结果：

```text
RUN 1: upgrade boot success. / upgrade success. / EXIT:0
RUN 2: upgrade boot success. / upgrade success. / EXIT:0
RUN 3: upgrade boot success. / upgrade success. / EXIT:0
RUN 4: upgrade boot success. / upgrade success. / EXIT:0
RUN 5: upgrade boot success. / upgrade success. / EXIT:0
```

## 10. 额外产物

在本次调试过程中还补充了以下内容：

### 10.1 项目说明

新增：

- `README.md`

内容包括：

- 代码结构
- 编译方法
- 参数说明
- 升级流程
- XMODEM 流程
- 已知限制

### 10.2 调试 skill

新增：

- `/home/linux/.codex/skills/rtk-ota/SKILL.md`

该 skill 提炼了以下可复用方法：

- adb 连接检查
- 可执行文件和固件上传
- 设备侧执行 OTA 命令
- 日志分阶段分析
- 自动复位失败、XMODEM 首帧卡死、段错误等常见故障模式
- 多轮稳定性验证方法

并补充了设备登录信息：

- 用户名：`linux`
- 密码：`oelinux123`

## 11. 本次实际代码修改文件

本次调试中实际修改的代码文件：

- `upgrade.c`
- `xmodem.c`
- `xmodem.h`

新增或补充的文档文件：

- `README.md`
- `Fix.md`
- `/home/linux/.codex/skills/rtk-ota/SKILL.md`

## 12. 最终结论

本次问题本质上是多个故障叠加：

1. 自动复位阶段对设备运行态要求较高，容易超时
2. `T@T@` 进入下载后，XMODEM 起始字符被清空，导致首帧重复发送
3. 串口返回检查函数存在潜在越界风险
4. 头文件变更后未全量重编，导致运行时结构体布局不一致

修复后结果：

- 单次升级成功
- 连续 5 次升级全部成功
- 设备侧稳定性验证通过

## 13. 建议后续改进

建议继续补以下内容：

1. 给 `Makefile` 增加头文件依赖，避免结构体变更后增量编译失效
2. 将常用设备命令整理成脚本，减少手工输入
3. 增加更明确的日志级别和阶段打印
4. 将自动复位、fallback、XMODEM 握手策略做成可配置项

