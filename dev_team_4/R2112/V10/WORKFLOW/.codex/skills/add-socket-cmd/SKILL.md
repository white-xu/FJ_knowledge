---
name: add-socket-cmd
description: >
  在R2112接收机fjservice中新增socket CMD指令，修改fj_api.h/fj_api.c实现APP与嵌入式的数据交互。
  触发条件：(1) 用户要求新增socket CMD/指令/命令；
  (2) 技术方案中标注需要新增CMD；
  (3) 用户提到"新增指令"、"添加CMD"、"add command"；
  (4) parse-prd skill输出的技术方案中包含新增CMD任务。
  支持三种CMD类型：SET(0x01xx)设置指令、QUERY(0x02xx)查询指令、REPORT(0x03xx)主动上报指令。
---

# 新增Socket CMD

在fjservice中新增EB90协议CMD指令，实现APP与接收机的数据交互。

## 输入要求

执行前必须明确以下信息（来自技术方案或用户输入）：

1. CMD编号（如 `0x0153`）
2. CMD名称（如 `QI_CTRL_SET`）
3. CMD类型（由编号自动判定：`0x01xx`=SET, `0x02xx`=QUERY, `0x03xx`=REPORT）
4. Payload定义（字段名、类型、长度、说明）
5. 如为SET命令：是否需要额外业务逻辑（除ACK外）
6. 如为QUERY命令：需要返回的数据明细
7. 如为REPORT命令：上报触发条件和频率

## 执行流程

### Step 1: 在fj_api.h中新增CMD枚举

1. 读取 `fj_api.h`，定位 `enum CMD_MSG_TYPE`
2. 按CMD编号排序找到插入位置
3. 插入新枚举值，格式：
   ```c
   CMD_NAME = 0XHHHH,          // 中文注释说明
   ```
4. 如需新增宏定义、结构体或全局变量，也在此文件添加

定位方法见 [references/code_locations.md](references/code_locations.md)。

### Step 2: 实现CMD处理函数

根据CMD类型选择对应模式，详细代码模式见 [references/cmd_patterns.md](references/cmd_patterns.md)。

#### SET命令 (0x01xx)

```c
/** {中文注释} */
case CMD_NAME:
    PRINT_INFO("CMD_NAME %d\n", Recv_Buffer[12]);
    HandleAppSetRequestACK(dev_cmd_info, CMD_NAME);
    business_function(Recv_Buffer[12]);  // 如有业务逻辑
    break;
```

- 调用 `HandleAppSetRequestACK` 回复成功，或 `HandleAppSetRequestNACK` 回复失败
- 业务函数可在 `fj_api.c` 或其他模块文件中实现

#### QUERY命令 (0x02xx)

```c
// 响应函数
void ReceiverReportXxxInfo(DEV_ACK_INFO dev_cmd_info)
{
    uint8_t data_buff[SIZE] = {0};
    // 填充data_buff
    dev_cmd_info.cmd = CMD_NAME;
    Fj_Protocol_CreateSendMsg(data_buff, sizeof(data_buff), dev_cmd_info, Fj_Protocol_SendMsg);
}

// AppMsgParse中的case
case CMD_NAME:
    ReceiverReportXxxInfo(dev_cmd_info);
    break;
```

#### REPORT命令 (0x03xx)

```c
void UpdatetoAppXxxData(void)
{
    DEV_ACK_INFO dev_cmd_info;
    uint8_t data_buff[SIZE] = {0};
    // 填充data_buff
    dev_cmd_info.comm_flag = (WIFI_CHNL | BT_CHNL);
    dev_cmd_info.cmd = CMD_NAME;
    dev_cmd_info.seq_no = 1;
    dev_cmd_info.version = 1;
    Fj_Protocol_CreateSendMsg(data_buff, len, dev_cmd_info, Fj_Protocol_SendMsg);
}
```

- REPORT命令不在AppMsgParse中添加case
- 在业务线程中周期调用上报函数
- 如需开关控制，配合一个SET命令

### Step 3: 在AppMsgParse中注册（SET/QUERY）

1. 读取 `fj_api.c`，定位 `AppMsgParse` 函数中的 `switch (recv_cmd)`
2. 按CMD类别找到合适位置插入case
3. SET命令插入到其他SET case附近，QUERY命令插入到其他QUERY case附近

### Step 4: 函数声明

- `fj_api.c` 中实现的函数 → 在 `fj_api.h` 中声明
- 其他模块实现的函数 → 在对应 `.h` 文件中声明

### Step 5: 更新ProjectSpec

新增CMD后更新 `agent/project/ProjectSpec_02_commands.json`，添加：
```json
{
    "cmd": "0xHHHH",
    "name": "CMD_NAME",
    "desc": "中文描述",
    "handler": "handler_function_name"
}
```

插入到对应的命令类别数组中。

## 编码规范

- Linux C编码风格：4空格缩进（与项目现有风格一致）
- 函数命名：`HandleAppXxx` / `ReceiverReportXxx` / `UpdatetoAppXxx`
- 变量命名：`data_buff`、`dev_cmd_info`、`data_len`
- 注释格式：`/**< 中文注释 */` 或 `// 中文注释`
- 日志宏：`PRINT_INFO`、`PRINT_ERROR`、`DBG_PRINT`
- payload从 `Recv_Buffer[12]` 开始解析
- 大端序使用 `DisassembleUShortMSB` / `AssmbUShortMSB` 等工具函数
- data_buff声明时初始化为0：`uint8_t data_buff[SIZE] = {0};`

## 完成后检查

1. CMD编号无冲突（grep确认）
2. 枚举位置按编号排序
3. case分支有break
4. 函数已声明
5. ProjectSpec已更新
