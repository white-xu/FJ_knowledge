# CMD代码模式参考

本文件包含三种CMD类型的完整代码模式，从真实commit和代码中提取。

## 目录

1. [通用结构](#通用结构)
2. [SET命令模式 (0x01xx)](#set命令模式-0x01xx)
3. [QUERY命令模式 (0x02xx)](#query命令模式-0x02xx)
4. [REPORT命令模式 (0x03xx)](#report命令模式-0x03xx)

---

## 通用结构

### DEV_ACK_INFO 结构体

```c
typedef struct _DEV_ACK_INFO {
    uint16_t cmd;
    uint16_t seq_no;
    uint32_t version;
    uint8_t comm_flag;
} DEV_ACK_INFO;
```

### 通信通道标志

```c
#define WIFI_CHNL 0x01
#define BT_CHNL   0x02
#define LCD_CHNL  0x04
#define TTY_CHNL  0x08
#define LIDAR_CHNL 0x10
```

### 发送函数

```c
// 通用发送：组装EB90帧并发送
Fj_Protocol_CreateSendMsg(data_buff, data_len, dev_cmd_info, Fj_Protocol_SendMsg);

// 产测通道发送
Fj_Protocol_CreateSendMsg(data_buff, data_len, dev_cmd_info, factory_send_data);
```

### 数据组装工具函数

```c
// 大端序拆解/组装
void DisassembleUShortMSB(uint16_t value, uint8_t *buf);  // uint16 → 2字节大端
void DisassembleULongMSB(uint32_t value, uint8_t *buf);   // uint32 → 4字节大端
uint16_t AssmbUShortMSB(unsigned char *buf);               // 2字节大端 → uint16
uint32_t AssmbULongMSB(unsigned char *buf);                // 4字节大端 → uint32
```

---

## SET命令模式 (0x01xx)

方向：APP → 嵌软，需回复ACK/NACK。

### 参考: SET_HOSTAPD_BAND (0x01fd) — commit 651b9b71c510

#### Step 1: fj_api.h 枚举新增

```c
enum CMD_MSG_TYPE {
    // ... 按编号排序插入
    SET_DEV_LOCK_STATUS = 0X01fc,       // 设置设备加锁状态
    SET_HOSTAPD_BAND = 0X01fd,          // 设置hostapd热点频段，0：2.4G 1：5G
    // ...
};
```

#### Step 2: fj_api.c AppMsgParse switch-case 新增

```c
/** 设置hostapd热点频段 */
case SET_HOSTAPD_BAND:
    PRINT_INFO("SET_HOSTAPD_BAND %d\n", Recv_Buffer[12]);
    HandleAppSetRequestACK(dev_cmd_info, SET_HOSTAPD_BAND);
    set_hostapd_band(Recv_Buffer[12]);
    break;
```

#### Step 3: 业务函数实现（可在其他模块文件中）

```c
// host/fj_host.c
void set_hostapd_band(uint8_t band)
{
    // 业务逻辑实现
}
```

#### ACK/NACK 函数（已有，直接调用）

```c
// ACK: 成功应答 data={0x01, 0x01}
void HandleAppSetRequestACK(DEV_ACK_INFO dev_cmd_info, uint16_t _cmd);

// NACK: 失败应答 data={0x00, 0x01}
void HandleAppSetRequestNACK(DEV_ACK_INFO dev_cmd_info, uint16_t _cmd);
```

### SET命令关键点

- `Recv_Buffer[12]` 是payload第一个字节（CMD帧头12字节偏移后）
- 先回ACK再执行业务逻辑（非阻塞场景），或先执行再根据结果回ACK/NACK
- 如需在其他模块实现业务函数，需在对应 `.h` 文件声明

---

## QUERY命令模式 (0x02xx)

方向：APP → 嵌软，需返回请求的数据。

### 参考: N2N_IP_INFO_REQ (0x0290) — commit f66491aa93eb

#### Step 1: fj_api.h 枚举新增

```c
enum CMD_MSG_TYPE {
    // ... 按编号排序插入
    N2N_IP_INFO_REQ = 0X0290,            // 查询n2n本地IP
    // ...
};
```

#### Step 2: fj_api.c 响应函数实现

```c
/**< 接收机向APP上报n2n本地IP与远程地区码 */
void ReceiverReportN2nIPInfo(DEV_ACK_INFO dev_cmd_info)
{
    uint8_t data_buff[15 + 1] = {0};
    // ... 填充data_buff ...

    dev_cmd_info.cmd = N2N_IP_INFO_REQ;
    Fj_Protocol_CreateSendMsg(data_buff, sizeof(data_buff), dev_cmd_info, Fj_Protocol_SendMsg);
}
```

#### Step 3: fj_api.c AppMsgParse switch-case 新增

```c
/** 查询n2n本地IP信息*/
case N2N_IP_INFO_REQ:
    ReceiverReportN2nIPInfo(dev_cmd_info);
    break;
```

### QUERY命令关键点

- 响应函数命名惯例：`ReceiverReportXxxInfo(DEV_ACK_INFO dev_cmd_info)`
- 响应CMD与请求CMD相同（`dev_cmd_info.cmd = N2N_IP_INFO_REQ`）
- data_buff大小根据返回数据量定义
- 如请求带参数，从 `Recv_Buffer[12]` 开始解析

---

## REPORT命令模式 (0x03xx)

方向：嵌软 → APP，主动上报，不在AppMsgParse中处理。

### 参考: SATE_SEND_UPDATA (0x035C)

#### Step 1: fj_api.h 枚举新增

```c
enum CMD_MSG_TYPE {
    // ... 按编号排序插入
    SATE_SEND_UPDATA = 0X035C,          // 主动上报卫星数据
    // ...
};
```

#### Step 2: 上报函数实现

```c
void UpdatetoAppSateData(void)
{
    DEV_ACK_INFO dev_cmd_info;
    uint8_t data_buff[2048] = {0};
    uint16_t lenth = 0;

    // ... 填充data_buff，计算lenth ...

    dev_cmd_info.comm_flag = (WIFI_CHNL | BT_CHNL);  // 同时发WiFi和蓝牙
    dev_cmd_info.cmd = SATE_SEND_UPDATA;
    dev_cmd_info.seq_no = 1;
    dev_cmd_info.version = 1;
    Fj_Protocol_CreateSendMsg(data_buff, lenth, dev_cmd_info, Fj_Protocol_SendMsg);
}
```

#### Step 3: 在业务线程中周期调用

```c
// 在对应的处理线程中调用上报函数
// 例如在gnss_proc线程、imu_proc线程等
UpdatetoAppSateData();
```

### REPORT命令关键点

- 不需要在AppMsgParse中添加case（主动上报，不是APP请求触发）
- `comm_flag` 通常设为 `(WIFI_CHNL | BT_CHNL)` 同时推送WiFi和蓝牙
- `seq_no` 和 `version` 手动设置
- 如需控制上报开关，配合一个SET命令(0x01xx)控制开关状态
- 大数据包需分包发送，参考NMEA分包模式（每包≤1024字节）

---

## Recv_Buffer 帧偏移表

```
偏移  长度  字段
0     2    HEAD (0xEB 0x90)
2     4    version
6     2    seq_no
8     2    data_len
10    2    cmd
12    N    payload (data_buf)
12+N  1    checksum
13+N  2    TAIL (0x0D 0x0A)
```

payload从 `Recv_Buffer[12]` 开始。
