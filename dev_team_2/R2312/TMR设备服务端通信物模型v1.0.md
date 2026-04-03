## 附录
| 物模型数据格式范例说明文档 TMR设备服务端通信物模型数据格式说明文档 |
| --- |

## 属性
| 首要说明： 1. 本物模型采用JSON轻量级的数据交换格式 | Unnamed: 1 | Unnamed: 2 | Unnamed: 3 | Unnamed: 4 | Unnamed: 5 | Unnamed: 6 | Unnamed: 7 | Unnamed: 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| mqtt topic(终端关注): /sys/${productKey}/default/${deviceSn}/properties/report\nkafka topic(服务端关注): fjiot-sys-primitive-${productKey}-default-properties | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 模块 | 属性 | 功能描述 | 标识符 | 数据类型 | 数据说明（枚举） | 单位（如有） | 是否必传 | 备注 |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | 0.3需求改动 只改了名称 |

## 事件
| 首要说明： 1.  本物模型采用JSON轻量级的数据交换格式 2. 上行数据（终端上报）使用统一topic 3.  根据functionId区分事件类型 | Unnamed: 1 | Unnamed: 2 | Unnamed: 3 | Unnamed: 4 | Unnamed: 5 | Unnamed: 6 | Unnamed: 7 | Unnamed: 8 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| topic | NaN | NaN | NaN | NaN | eventKey说明 | NaN | NaN | NaN |
| mqtt topic(终端关注): /sys/${productKey}/default/${deviceSn}/event/${eventKey}\nkafka topic(服务端关注): fjiot-sys-primitive-${productKey}-default-event | NaN | NaN | NaN | NaN | 0：装料任务上报\n1：投料任务上报\n2：请求获取用户信息\n3：请求获取装料任务信息\n4：请求获取撒料任务信息\n5：修改频点成功信息上报\n6：测试连通性\n7：网关测试连通性\n8：APP请求桶信息\n9：APP心跳包\n10：告警信息上报\n11：日志采集信息上报\n12：获取推料机状态\n14：消息回执\n15：上报发料塔开关状态\n16：上报发料塔开关指令 | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 事件模型 | 功能 | 标识符 | 数据类型 | 数据说明（枚举） | 单位（如有） | 是否必传 | 备注 | 模块备注 |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 装料任务状态上报 | 消息唯一标识符 | messageId | Long | 消息唯一标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 | NaN |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | NaN |
| NaN | 任务id | taskId | Long | NaN | NaN | 是 | NaN | 1. 当任务开始时，上报一次，标注任务开始时间，任务状态是进行中；\n2. 当任务完成时，上报一次，标注任务结束时间，标注任务状态是已完成，标注实际装料重量。 |
| NaN | 饲料消息体 | fodder | JSON | NaN | NaN | 是 | NaN | NaN |
| NaN | 饲料id | fodderId | Long | NaN | NaN | 是 | NaN | NaN |
| NaN | 任务状态 | taskStatus | Integer | 0：未开始\n1：进行中\n2：已完成\n3: 异常终止 | NaN | 是 | NaN | NaN |
| NaN | 任务开始时间 | startTime | Long | 时间戳 | NaN | 否 | NaN | NaN |
| NaN | 任务结束时间 | endTime | Long | 时间戳 | NaN | 否 | NaN | NaN |
| NaN | 实际装料重量 | loadWeight | Double | 浮点数，保留1位小数 | NaN | 否 | NaN | NaN |
| NaN | 用户id | userId | Long | NaN | NaN | 是 | 当前操作人id | NaN |
| NaN | 事件类型 | eventKey | Integer | 0 | NaN | 是 | NaN | NaN |
| NaN | 任务版本 | version | Integer | NaN | NaN | 是 | 1.5添加 | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 投料任务状态上报 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 | NaN |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | NaN |
| NaN | 任务id | taskId | Long | NaN | NaN | 是 | NaN | 1. 当任务开始时，上报一次，标注任务开始时间，任务状态是进行中；\n2. 当任务完成时，上报一次，标注任务结束时间，标注任务状态是已完成，标注实际投料重量。 |
| NaN | 栏舍id | gateId | Long | NaN | NaN | 是 | NaN | NaN |
| NaN | 任务状态 | taskStatus | Integer | 0：未开始\n1：进行中\n2：已完成\n3: 异常终止 | NaN | 是 | NaN | NaN |
| NaN | 任务开始时间 | startTime | Long | 时间戳 | NaN | 否 | NaN | NaN |
| NaN | 任务结束时间 | endTime | Long | 时间戳 | NaN | 否 | NaN | NaN |
| NaN | 实际投料重量 | feedWeight | Double | 浮点数，保留1位小数 | NaN | 否 | NaN | NaN |
| NaN | 用户id | userId | Long | NaN | NaN | 是 | 当前操作人id | NaN |
| NaN | 事件类型 | eventKey | Integer | 1 | NaN | 是 | NaN | NaN |
| NaN | 任务版本 | version | Integer | NaN | NaN | 是 | 1.5添加 | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 终端（APP）请求获取用户信息与版本信息 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 | NaN |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | NaN |
| NaN | app 版本 | version | String | 1.1.1 | NaN | 是 | NaN | 0.4版本添加 |
| NaN | subKey | subKey | Integer | 0：不下发任何东西\n1：下发用户和版本信息\n2：下发版本信息，如果没有则下发版本0.0.0 | NaN | 否 | 可空默认为1 | 0.4版本添加 |
| NaN | iccid | iccid | String | NaN | NaN | 是 | NaN | 1.3版本添加 |
| NaN | 平板系统版本号 | adVersion | String | NaN | NaN | 是 | NaN | 1.3版本添加 |
| NaN | 平板固件版本号 | hwVersion | String | NaN | NaN | 是 | NaN | 1.3版本添加 |
| NaN | 事件类型 | eventKey | Integer | NaN | NaN | 是 | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 请求获取装料任务信息，或者全量数据 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 | NaN |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | NaN |
| NaN | 事件类型 | eventKey | Integer | 3 | NaN | 是 | NaN | NaN |
| NaN | subKey | subKey | Integer | 0：下发全量任务单\n1：只下发装料 | NaN | 否 | 可空默认为0 | 0.6版本添加 |
| NaN | 任务id列表 | taskList | Long数组 | 指定拉去的taskId | NaN | 否 | NaN | 0.6版本添加 |
| NaN | app本地任务清单id列表 | ownTaskList | Long数组 | app本地的任务清单列表 | NaN | 否 | NaN | 1.2版本添加 |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 请求获取撒料任务信息 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 | NaN |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | NaN |
| NaN | 事件类型 | eventKey | Integer | 4 | NaN | 是 | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 消息回复 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 回复前置消息带的messageId | NaN |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | NaN |
| NaN | 事件类型 | eventKey | Integer | 14 | NaN | 是 | NaN | NaN |
| NaN | subKey | subKey | Integer | 1：成功，0：失败 | NaN | 否 | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 频点更新成功回复 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 将下发的mesageId返回 | NaN |
| NaN | 事件类型 | eventKey | Integer | 5 | NaN | 是 | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 测试连通性回复 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 回复前置消息带的messageId | NaN |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | NaN |
| NaN | 事件类型 | eventKey | Integer | 6 | NaN | 是 | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 网关测试连通性 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 回复前置消息带的messageId | NaN |
| NaN | 设备SN | deviceSn | String | NaN | NaN | NaN | NaN | NaN |
| NaN | 事件类型 | eventKey | Integer | NaN | NaN | NaN | NaN | NaN |
| NaN | 是否要获取radio信息 | radio | Integer | 1 是 0 不需要 | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| APP请求COS桶信息 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 回复前置消息带的messageId | 1.3版本添加 |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | 1.3版本添加 |
| NaN | 事件类型 | eventKey | Integer | 8 | NaN | 是 | NaN | 1.3版本添加 |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| APP心跳包 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 回复前置消息带的messageId | 1.3版本添加 |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | 1.3版本添加 |
| NaN | 事件类型 | eventKey | Integer | 9 | NaN | 是 | NaN | 1.3版本添加 |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 告警信息上报 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 回复前置消息带的messageId | 1.3版本添加 |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | 1.3版本添加 |
| NaN | 告警类型 | type | Integer | 1001-网关连接异常\n1002-平板连接异常\n1003-称重数据连接异常\n1004-电台频道受到干扰\n1005-内存异常\n1006-磁盘异常 | NaN | 是 | NaN | 1.3版本添加 |
| NaN | 告警时间 | wTimestamp | Long | NaN | NaN | 是 | NaN | 1.3版本添加 |
| NaN | 事件类型 | eventKey | Integer | 10 | NaN | 是 | NaN | 1.3版本添加 |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 日志采集信息上报 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 回复前置消息带的messageId | 1.3版本添加 |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | 1.3版本添加 |
| NaN | 日志类型 | type | Integer | 0主动上报1 主动采集 | NaN | 是 | NaN | 1.3版本添加 |
| NaN | 事件类型 | eventKey | Integer | 11 | NaN | 是 | NaN | 1.3版本添加 |
| NaN | subKey | subKey | NaN | 0 - 采集成功；\n     -1 -不成功，工作模式无法上传；\n-2 - cos鉴权失败；\n-3 - 文件打包失败；\n-4 - CosXmlClientException；\n-5 - CosXmlServiceException；\n-6 网络未连接\n-7 其它错误\n-8 正在进行上传任务 | NaN | 是 | NaN | 1.3版本添加 |
| NaN | info | info | NaN | 采集成功则是地址；采集失败则是错误信息 | NaN | 否 | NaN | 1.3版本添加 |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 获取推料机状态 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 回复前置消息带的messageId | 1.5版本添加 |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | 1.5版本添加 |
| NaN | 事件类型 | eventKey | Integer | 12 | NaN | 是 | NaN | 1.5版本添加 |
| NaN | 任务id | taskId | Long | NaN | NaN | 是 | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 上报发料塔开关状态 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 | 2.1版本添加 |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | 2.1版本添加 |
| NaN | 事件类型 | eventKey | Integer | 15 | NaN | 是 | NaN | 2.1版本添加 |
| NaN | 发料塔开关状态 | status | Integer | 0：关闭，料塔控制关闭状态\n1：开启，料塔控制开启&全自动发料关闭状态\n2：开启-全自动，料塔控制开启&全自动发料开启状态 | NaN | 是 | NaN | 2.1版本添加 |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 上报发料塔开关指令 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 | 2.1版本添加 |
| NaN | 设备SN | deviceSn | String | NaN | NaN | 是 | NaN | 2.1版本添加 |
| NaN | 事件类型 | eventKey | Integer | 16 | NaN | 是 | NaN | 2.1版本添加 |
| NaN | 料塔序号 | feedTowerNo | Integer | 1~25 | NaN | 是 | NaN | 2.1版本添加 |
| NaN | 开关指令 | val | Integer | 0：关闭\n1：开启 | NaN | 是 | NaN | 2.1版本添加 |

## 服务
|  | Unnamed: 1 | Unnamed: 2 | Unnamed: 3 | Unnamed: 4 | Unnamed: 5 | Unnamed: 6 | Unnamed: 7 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| topic | NaN | NaN | NaN | NaN | NaN | functionId取值说明 | NaN |
| mqtt topic(终端关注):   \n/sys/${productKey}/default/${deviceSn}/function/invoke\n\n服务调用(服务端关注):  \nhttps://${hostAddress}/fj-pandas-iot/third/${productKey}/default/${deviceSn}/function/${functionId}?appId=${appId} | NaN | NaN | NaN | NaN | NaN | AX0：人员信息下发\nAX1：装料任务下发\nAX2：投料任务下发\nAX3：版本更新任务下发\nAX4:  频点更新下发\nAX5：全量任务信息下发\nAX6:  测试通路报文\nAX7:  网关测试通路报文\nAX8：任务清单下发\nAX9：文件桶下发\nAX10：网关-电台对应关系下发\nAX12：推料机状态下发\nAX13：发料塔控制结果下发\nAX100: 消息回复 | NaN |
| 服务模型 | 功能 | 标识符 | 数据类型 | 数据说明（枚举） | 单位（如有） | AA | 备注 |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 人员信息下发 | 消息唯一标识 | messageId | Long | 消息唯一标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 |
| NaN | 当前批次id | batchId | Long | 分包后统一批次标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 |
| NaN | 设备SN | deviceSn | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 设备类型 | deviceType | 数字枚举 | 2100：铲车\n2101：移动式TMR\n2102：固定式TMR\n2103：撒料车 | NaN | 是 | NaN |
| NaN | 总页数 | pageTotal | Integer | NaN | NaN | 是 | =1代表不分页 |
| NaN | 当前页码 | pageNo | Integer | NaN | NaN | 是 | 从0开始 |
| NaN | 用户列表JSON标识 | users | JSON | 包含下级json内容 | NaN | 是 | NaN |
| NaN | 用户名称 | nickName | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 用户唯一标识 | userId | Long | NaN | NaN | 是 | NaN |
| NaN | 用户密码 | userPass | String 字符串 | NaN | NaN | 是 | 1.1版本添加 |
| NaN | 当前设备关联SN | relevancySN | String 字符串 | NaN | NaN | 否 | NaN |
| NaN | 撒料自动跳转时间 | feedJumpTime | String 字符串 | NaN | NaN | 是 | 0.3版本添加 |
| NaN | 撒料跳转重量差 | feedJumpWeight | String 字符串 | NaN | NaN | 是 | 0.3版本添加 |
| NaN | 装料自动跳转时间 | loadJumpTime | String 字符串 | NaN | NaN | 是 | 0.3版本添加 |
| NaN | 装料跳转重量差 | loadJumpWeight | String 字符串 | NaN | NaN | 是 | 0.3版本添加 |
| NaN | 重量单位 | weightUnit | Integer | 1 磅\n0 KG | NaN | 是 | NaN |
| NaN | 是否有称重传感器 | connectType | Integer | 链接类型 0线束 1网络 | NaN | 是 | 0.4版本添加 |
| NaN | 密码 | sign | String | 修改频点需要的输入密码 | NaN | 是 | 0.4版本添加 |
| NaN | 删除标志 | delFlag | Integer | 1删除 0正常 | NaN | 是 | 1.1版本添加 |
| NaN | 跳转开关 | jumpSwitch | Integer | 1打开 0关闭 | NaN | 是 | 1.2版本添加 |
| NaN | 连接模式 | mode | Integer | 连接模式：0 电台连接 1 网络连接 | NaN | 是 | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 装料任务信息下发 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 |
| NaN | 当前批次id | batchId | Long | 分包后统一批次标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 |
| NaN | 设备SN | deviceSn | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 当前设备关联SN | relevancySN | String 字符串 | NaN | NaN | 否 | NaN |
| NaN | 任务删除标志 | delFlag | Integer | 1已删除\n0未删除 | NaN | 是 | NaN |
| NaN | 任务名称 | taskName | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 班次 | shift | Integer | 班次 1-6 早班1:1，早班2:2,中班1:3....晚班2:6 | NaN | 是 | 0.3版本添加 |
| NaN | 铲车名称 | loadDeviceName | String 字符串 | NaN | NaN | 是 | 0.3版本添加 |
| NaN | tmr车 | feedDeviceName | String 字符串 | NaN | NaN | 是 | 0.3版本添加 |
| NaN | 任务id | taskId | Long | 任务唯一标识 | NaN | 是 | NaN |
| NaN | 投料时间 | feedTime | Long | 时间戳 | NaN | 否 | 预计的投料时间 |
| NaN | 任务创建时间 | createTime | Long | 时间戳 | NaN | 是 | 0.3版本添加 |
| NaN | 配方名称 | recipeName | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 装载总重 | allWeight | Double | 浮点数，保留1位小数 | NaN | 是 | NaN |
| NaN | 总页数 | pageTotal | Integer | NaN | NaN | 是 | NaN |
| NaN | 当前页码 | pageNo | Integer | NaN | NaN | 是 | NaN |
| NaN | 下级饲料json标识 | fodder | JSON | NaN | NaN | NaN | NaN |
| NaN | 饲料名称 | fodderName | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 饲料id | fodderId | Long | 饲料唯一标识 | NaN | 是 | NaN |
| NaN | 饲料应装重量 | planWeight | Double | 浮点数，保留1位小数 | NaN | 是 | NaN |
| NaN | 装料跳转重量差 | loadJumpWeight | String 字符串 | NaN | NaN | 是 | 0.5版本新增 |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 投料任务信息下发 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 |
| NaN | 当前批次id | batchId | Long | 分包后统一批次标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 |
| NaN | 设备SN | deviceSn | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 任务删除标志 | delFlag | Integer | 1已删除\n0未删除 | NaN | 是 | NaN |
| NaN | 任务名称 | taskName | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 班次 | shift | Integer | 班次 1-6 早班1:1，早班2:2,中班1:3....晚班2:6 | NaN | 是 | 0.3版本添加 |
| NaN | tmr车 | feedDeviceName | String 字符串 | NaN | NaN | 是 | 0.3版本添加 |
| NaN | 发料地 | gateList | JSON | JSON格式详见附录示例 | NaN | 是 | 0.3版本添加 |
| NaN | 栏舍id | gateId | Long | 栏舍唯一标识，栏舍就是发料地 | NaN | 是 | 0.3版本添加 |
| NaN | 栏舍名称 | gateName | String 字符串 | 栏舍名称 | NaN | 是 | 0.3版本添加 |
| NaN | 当前发料地撒料量 | shiftWeight | Double | 浮点数，保留1位小数 | NaN | 是 | 0.3版本添加 |
| NaN | 任务id | taskId | Long | 任务唯一标识 | NaN | 是 | NaN |
| NaN | 投料时间 | feedTime | Long | 时间戳 | NaN | 是 | 预计的投料时间 |
| NaN | 任务创建时间 | createTime | Long | 时间戳 | NaN | 是 | 0.3版本添加 |
| NaN | 栋舍数量 | farmhouseCount | Integer | NaN | NaN | 是 | 0.3版本删除 |
| NaN | 投料总重 | allWeight | Double | 浮点数，保留1位小数 | NaN | 是 | NaN |
| NaN | 总页数 | pageTotal | Integer | NaN | NaN | 是 | NaN |
| NaN | 当前页码 | pageNo | Integer | NaN | NaN | 是 | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 版本更新任务下发 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 0.4版本添加 |
| NaN | 设备SN | deviceSn | String 字符串 | NaN | NaN | 是 | 0.4版本添加 |
| NaN | 版本号 | version | String 字符串 | 1.1.1 | NaN | 是 | 0.4版本添加 |
| NaN | 升级类型 | taskType | Integer | 1 有感\n0 静默 | NaN | 是 | 2.3版本添加 |
| NaN | 是否强制更新 | forceUpdate | Integer | 1 强制\n0 非强制 | NaN | 是 | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 消息回复 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 回复前置消息带的messageId |
| NaN | 设备SN | deviceSn | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 事件类型 | eventKey | Integer | 15 | NaN | 是 | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 频点更新下发 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | NaN |
| NaN | 修改的频点 | frequency | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 电台SN | radioSn | String 字符串 | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 网关测试连通性下发 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 发料塔控制结果下发 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 回复前置消息带的messageId |
| NaN | 设备SN | deviceSn | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 料塔序号 | feedTowerNo | Integer | 1~25 | NaN | 是 | NaN |
| NaN | 结果 | status | Integer | 0：成功\n1：失败 | NaN | 是 | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 1.1新版任务信息 | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 全量任务信息下发 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 |
| NaN | 当前批次id | batchId | Long | 分包后统一批次标识 | NaN | 是 | 生成规则：\n时间年月日时分秒+四位随机数\ne.g. \n202311141112000001 |
| NaN | 设备SN | deviceSn | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 任务删除标志 | delFlag | Integer | 1已删除\n0未删除 | NaN | 是 | NaN |
| NaN | 总页数 | pageTotal | Integer | NaN | NaN | 是 | NaN |
| NaN | 当前页码 | pageNo | Integer | NaN | NaN | 是 | NaN |
| NaN | 任务名称 | taskName | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 任务id | taskId | Long | 任务唯一标识 | NaN | 是 | NaN |
| NaN | 总重 | allWeight | Double | 浮点数，保留1位小数 | NaN | 是 | NaN |
| NaN | 铲车列表 | loadDevices | JSON | {deviceSn，deviceName,userId} | NaN | 是 | NaN |
| NaN | tmr车列表 | tmrDevices | JSON | NaN | NaN | 是 | NaN |
| NaN | 撒料车列表 | feedDevices | JSON | NaN | NaN | 是 | NaN |
| NaN | 任务创建时间 | createTime | Long | 时间戳 | NaN | 是 | NaN |
| NaN | 配料时间 | feedTime | Long | 时间戳 | NaN | 否 | NaN |
| NaN | 当前设备关联SN | relevancySN | String 字符串 | NaN | NaN | 否 | NaN |
| NaN | 班次 | shift | Integer | 班次 1-6 早班1:1，早班2:2,中班1:3....晚班2:6 | NaN | 是 | NaN |
| NaN | 发料地 | gateList | JSON | JSON格式详见附录示例 | NaN | 是 | NaN |
| NaN | 栏舍id | gateId | Long | 栏舍唯一标识，栏舍就是发料地 | NaN | 是 | NaN |
| NaN | 栏舍名称 | gateName | String 字符串 | 栏舍名称 | NaN | 是 | NaN |
| NaN | 当前发料地撒料量 | shiftWeight | Double | 浮点数，保留1位小数 | NaN | 是 | NaN |
| NaN | 下级饲料json标识 | fodder | JSON | NaN | NaN | 是 | NaN |
| NaN | 饲料名称 | fodderName | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 饲料id | fodderId | Long | 饲料唯一标识 | NaN | 是 | NaN |
| NaN | 饲料应装重量 | planWeight | Double | 浮点数，保留1位小数 | NaN | 是 | NaN |
| NaN | 搅拌时长 | stirTime | Double | 浮点数，保留1位小数 | NaN | 否 | NaN |
| NaN | 允许偏差 | deviation | Double | 浮点数，保留1位小数 | NaN | 否 | NaN |
| NaN | 自动发料 | autoFeed | Integer | 1是 0 否 | NaN | 否 | 2.1版本添加需求 |
| NaN | 料塔序号 | feedTowerNo | Integer | 1~25 | NaN | 否 | 2.1版本添加需求 |
| NaN | 备注 | remark | String 字符串 | NaN | NaN | 否 | 2.1版本添加需求 |
| NaN | 报文版本 | version | Integer | 不再传2而是服务器端的任务版本 | NaN | 是 | NaN |
| NaN | 平板的场景 | wfc | Integer | 1 三个平板 0 两个平板   2 一个平板（1.7版本添加需求） | NaN | 是 | NaN |
| NaN | 装料跳转重量差 | loadJumpWeight | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 服务器下发时间 | serverTimestamp | Long | 时间戳 | NaN | 是 | NaN |
| NaN | 配方名称 | recipeName | String | NaN | NaN | 是 | NaN |
| NaN | 任务顺序 | tOrder | Double | 任务顺序 | NaN | 否 | 1.2版本需求新增 1.8版本改动double |
| NaN | 任务执行日期 | taskDate | Long | 时间戳 | NaN | 是 | 1.8版本需求新增 |
| NaN | 栏舍跳转误差 | deviation | Double | 在gateList实体里面 | NaN | 否 | NaN |
| NaN | 饲料误差 | deviation | Double | 在fodder实体里面 | NaN | 否 | NaN |
| NaN | 速度数组字符串 | speedList | String 字符串 | "10,16,17,18" | NaN | 否 | 1.4版本需求 |
| NaN | 任务当前TMR对应频点 | frequency | String字符串 | NaN | NaN | 是 | NaN |
| NaN | 是否监控推料机状态 | checkPush | Integer | 0 否 1 是,默认0 | NaN | 否 | 1.5版本需求 |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 基础报文下发\n（测试通路报文） | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 回复前置消息带的messageId |
| NaN | 设备SN | deviceSn | String 字符串 | NaN | NaN | 是 | NaN |
| NaN | 服务器下发时间 | serverTimestamp | Long | 时间戳 | NaN | 是 | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 任务清单下发 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 0.6版本添加 |
| NaN | 设备SN | deviceSn | String 字符串 | NaN | NaN | 是 | 0.6版本添加 |
| NaN | 任务id列表 | taskList | Long数组 | NaN | NaN | 是 | 0.6版本添加 |
| NaN | 服务器下发时间 | serverTimestamp | Long | 时间戳 任务清单最后修改时间 | NaN | 是 | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 文件桶下发（包含是否开始采集指令） | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 1.3版本 添加 |
| NaN | 设备SN | deviceSn | String 字符串 | NaN | NaN | 是 | 1.3版本 添加 |
| NaN | 是否开始上传日志 | upload | Integer | 0否1是 | NaN | 是 | 1.3版本 添加 |
| NaN | tmpSecretId | tmpSecretId | String 字符串 | NaN | NaN | 是 | 1.3版本 添加 |
| NaN | tmpSecretKey | tmpSecretKey | String 字符串 | NaN | NaN | 是 | 1.3版本 添加 |
| NaN | sessionToken | sessionToken | String 字符串 | NaN | NaN | 是 | 1.3版本 添加 |
| NaN | requestId | requestId | String 字符串 | NaN | NaN | 是 | 1.3版本 添加 |
| NaN | expiration | expiration | String 字符串 | NaN | NaN | 是 | 1.3版本 添加 |
| NaN | startTime | startTime | Long | 时间戳 | NaN | 是 | 1.3版本 添加 |
| NaN | expiredTime | expiredTime | Long | 时间戳 | NaN | 是 | 1.3版本 添加 |
| NaN | buckets | buckets | String数组 | NaN | NaN | 是 | NaN |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 网关-电台对应关系下发 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 1.4版本 添加 |
| NaN | 网关SN | deviceSn | String 字符串 | NaN | NaN | 是 | 1.4版本 添加 |
| NaN | 电台SN列表 | radioList | String数组 | NaN | NaN | 是 | 1.4版本 添加 |
| NaN | NaN | NaN | NaN | NaN | NaN | NaN | NaN |
| 推料机状态下发 | messageId | messageId | Long | 消息唯一标识 | NaN | 是 | 1.5版本 添加 |
| NaN | 网关SN | deviceSn | String 字符串 | NaN | NaN | 是 | 1.5版本 添加 |
| NaN | 任务id | taskId | Long | NaN | NaN | 是 | 1.5版本 添加 |
| NaN | 状态 | status | Integer | 0 不需要提醒 1 需要提醒 | NaN | 是 | 1.5版本 添加 |