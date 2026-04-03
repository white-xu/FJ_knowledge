# 蓝牙 `msg_parse err` 异常分析与修复说明

## 1. 问题现象

接收机发送侧日志中出现如下发送记录：

```text
行 13920: [531495][DEBU][fj_send_bt][L4559] send to bt ok! len=314 fd=16 cmd=0x35e
行 13932: [632872][DEBU][fj_send_bt][L4559] send to bt ok! len=141 fd=16 cmd=0x263
行 13982: [012377][DEBU][fj_send_bt][L4559] send to bt ok! len=138 fd=16 cmd=0x35c
行 14067: [537577][DEBU][fj_send_bt][L4559] send to bt ok! len=2354 fd=16 cmd=0x434f
行 14072: [539959][DEBU][fj_send_bt][L4559] send to bt ok! len=415 fd=16 cmd=0x35e
行 14078: [552912][DEBU][fj_send_bt][L4559] send to bt ok! len=413 fd=16 cmd=0x35e
行 14139: [044728][DEBU][fj_send_bt][L4559] send to bt ok! len=138 fd=16 cmd=0x35c
```

蓝牙接收端 `bluetooth-test` 日志为：

```text
[2026-3-25 9:54:10.531696] [fj_msg_parse]L380, send len 314
[2026-3-25 9:54:10.632507] [fj_msg_parse]L380, send len 141
[2026-3-25 9:54:11.9317] [fj_msg_parse]L380, send len 138
[2026-3-25 9:54:11.539185] [fj_msg_parse]L366, msg_parse err 2785
[2026-3-25 9:54:11.551505] [fj_msg_parse]L380, send len 413
[2026-3-25 9:54:12.45093] [fj_msg_parse]L380, send len 138
[2026-3-25 9:54:12.518453] [fj_msg_parse]L366, msg_parse err 2586
[2026-3-25 9:54:12.529013] [fj_msg_parse]L380, send len 314
[2026-3-25 9:54:13.7761] [fj_msg_parse]L380, send len 138
```

现象特征：

- 小包 `314`、`141`、`138` 正常
- 在 `2354` 大包之后出现 `msg_parse err 2785`
- 发送侧有 `415` 包，但接收侧没有对应 `send len 415`
- 后续 `413` 和 `138` 又恢复正常

## 2. 代码链路

### 2.1 发送侧

发送侧代码位于：

- [fj_api.c](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_api.c)

关键流程：

1. `Fj_Protocol_CreateSendMsg()` 先组业务层 `EB90` 协议帧
2. `fj_send_bt()` 再封装一层 `fj_commu_bt_s`
3. `write_service()` 将 `fj_commu_bt_s` 通过 socket 发送给 `bluetooth-test`

发送层 IPC 结构定义位于：

- [fj_api.h](/home/linux/code/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/example/fjservice/fj_api.h)

结构如下：

```c
typedef struct {
    unsigned short head; // 0x55 0xAA
    unsigned short cmd;
    int len;
    char buff[BT_SOCKET_DATA_MAX];
} fj_commu_bt_s;
```

实际发送长度为：

```c
sock_data_len = sendInfo.len + 8;
```

即一帧总长度固定为：

- `8` 字节头部
- `len` 字节数据体

### 2.2 接收侧

接收侧代码位于：

- [spp_server.cc](/home/linux/code/r2112/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/bluetooth-test/src/spp_server.cc)

原始接收流程：

1. `recv_comm_socket()` 调用 `recv(sockfd, buff, SOCKET_DATA_MAX, 0)`
2. 每次 `recv()` 返回后，直接调用 `fj_msg_parse(buff, recv_len)`
3. `fj_msg_parse()` 要求：
   - `input->head == 0x55AA`
   - `recv_len == input->len + 8`

原始关键判断：

```c
if ((input->head != 0x55AA) || (recv_len != (input->len + 8))) {
    FJ_LOG_1("msg_parse err", recv_len);
    return;
}
```

## 3. 根因分析

### 3.1 根因结论

根因是接收端错误地将 `stream socket` 的一次 `recv()` 结果当成“一整帧”处理，没有处理：

- 粘包
- 半包
- 多帧合并
- 分帧不完整

这不是发送端协议格式错误，而是接收端缺少流式拆包逻辑。

### 3.2 证据分析

发送侧日志中：

- `len=2354` 的一帧，socket 实际发送长度是 `2354 + 8 = 2362`
- 紧接着 `len=415` 的一帧，socket 实际发送长度是 `415 + 8 = 423`

两帧合并长度：

- `2362 + 423 = 2785`

这与接收端报错：

```text
msg_parse err 2785
```

完全一致。

说明该次 `recv()` 一次收到了两帧：

1. `2354` 对应的大包
2. 紧随其后的 `415` 包

而接收端只按“第一帧头 + 第一帧长度”校验：

- 首帧声明长度：`2362`
- 实际 `recv_len`：`2785`

由于：

```text
2785 != 2362
```

所以直接报错并丢弃整个缓冲区，导致：

- `2354` 包丢失
- `415` 包也一起丢失

这也解释了为什么日志中看不到 `send len 415`。

### 3.3 为什么不是发送端问题

原因如下：

- 发送结构体定义在两端一致
- 小包大量正常收发
- 异常长度 `2785` 正好等于两帧拼接长度
- `msg_parse err` 的触发条件就是 `recv_len != input->len + 8`

因此问题不在包格式本身，而在 socket 接收侧错误使用了“单次 `recv()` 即单帧”的假设。

## 4. 修改方案

### 4.1 修改目标

将接收侧从“单次 `recv()` 直接解析”改为“先缓存字节流，再按帧拆包解析”。

### 4.2 实现原则

接收侧应支持：

- 一次 `recv()` 收到多帧
- 一次 `recv()` 只收到半帧
- 缓冲区开头不是合法帧头
- 非法 `len` 的容错跳过

### 4.3 修改文件

修改文件：

- [spp_server.cc](/home/linux/code/r2112/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/bluetooth-test/src/spp_server.cc)

### 4.4 具体改动

新增函数：

- `fj_msg_stream_parse(const char *recv_buf, int recv_len)`

该函数实现：

1. 使用静态缓存保存历史未解析字节流
2. 将每次 `recv()` 数据追加到缓存
3. 在缓存中循环查找合法 `0x55AA` 头
4. 读取 `len` 字段
5. 若缓存长度足够 `len + 8`，则提取完整帧并调用原 `fj_msg_parse()`
6. 若不足一帧，则保留到下一次 `recv()`
7. 若头部错误或 `len` 非法，则按字节滑动继续找下一帧

同时将原：

```c
fj_msg_parse(buff, recv_len);
```

替换为：

```c
fj_msg_stream_parse(buff, recv_len);
```

## 5. 修改后的行为

修改后，以下场景将被正确处理：

### 场景 1：单帧完整到达

- 行为与原来一致

### 场景 2：两帧在一次 `recv()` 中合并返回

- 新逻辑会拆成两帧分别调用 `fj_msg_parse()`
- 不再触发 `msg_parse err`

### 场景 3：一帧分两次 `recv()` 到达

- 第一段数据进入缓存等待
- 第二段到达后拼完整帧再解析

### 场景 4：出现异常脏数据

- 新逻辑会滑动查找下一个合法 `0x55AA` 头

## 6. 修改结果

此次修改已经完成，代码位于：

- [spp_server.cc](/home/linux/code/r2112/r2112_receiver_2.0/quectel_sdk/qcm2290_linux_r60_r004/src/quectel-app/bluetooth-test/src/spp_server.cc)

关键新增点：

- 新增流式拆包函数 `fj_msg_stream_parse()`
- `recv_comm_socket()` 改为调用流式拆包函数

## 7. 影响评估

### 7.1 正向影响

- 修复 `msg_parse err` 由粘包/半包引起的误报
- 避免合法数据被整块丢弃
- 提升大包、连续多包发送时的稳定性

### 7.2 风险点

- 当前缓存使用静态数组，若未来单次突发数据远超当前预估，仍需关注缓存上限
- 当上层出现大量异常脏数据时，虽然不会崩溃，但会持续执行字节滑动查找

### 7.3 当前未改动内容

- 未修改发送端协议
- 未修改 `fj_msg_parse()` 的原有业务分发逻辑
- 未改动蓝牙业务层 `EB90` 协议内容

## 8. 建议验证项

建议至少验证以下场景：

1. 连续发送多个小包，确认无回归
2. 发送 `2354 + 415` 类大包后紧跟小包场景，确认不再出现 `msg_parse err 2785`
3. 人工构造半包场景，确认不会误报
4. 高速连续发送多帧，确认不会丢失中间帧
5. 验证之前丢失的 `415` 包现在能够被正常转发

## 9. 最终结论

该问题的本质不是蓝牙业务协议错误，而是 `bluetooth-test` 中 socket 接收侧缺少流式拆包逻辑。

修复方式是正确的工程手段：

- 保持发送协议不变
- 在接收侧补齐粘包/半包处理
- 继续复用原业务解析函数

这样改动范围最小，且能直接解决本次日志中 `msg_parse err 2785`、`msg_parse err 2586` 这类异常。
