# Tmr设备服务端通信物模型数据格式说明⽂档

⼀、装料套件 1. 属性上报
 {
"deviceSn":"SN123456789",
"taskId": 1660971131750776982, "fodderId": 1660971131750776982, "taskStatus": 1, "userId": 1660971131750776982
}

## 2. 事件

2.1 装料任务状态上报
 {
"deviceSn": "SN123456789", "taskId": 1660971131750776982, "fodder": [{
"fodderId": 1660971131750776982, "taskStatus": 2, "startTime": 1699494613627, "endTime": 1699494613627, "loadWeight": 12.0
}, {
"fodderId": 1660971131750776983, "taskStatus": 2, "startTime": 1699494613627, "endTime": 1699494613627, "loadWeight": 12.0
}], "userId": 1660971131750776982
}

## 3. 服务 3.1 ⼈员信息下发

 {
"deviceSn": "SN123456789",

| "batchId": 123123123123, "relevancySN": "SN123456788", "deviceType": 209, "isPage": 0, "total": 10, "pageNo": 1,   |
|--------------------------------------------------------------------------------------------------------------------|

"users": [{

| "nickName": "张三", "userId": 1660971131750776982   |
|-----------------------------------------------------|

}, {
"nickName": "王五",
"userId": 1660971131750776983
}
], "weightUnit": 0
}

# 3.2 装料任务信息下发

 {
"deviceSn": "SN123456789", "batchId": 124535353,
"taskName": "张三",
"shift": 1, "tmrDeviceName": "chehce", "taskId": 1660971131750776982, "feedTime": 1699495259379,
"recipeName": "配⽅名称1",
"allWeight": 10.0, "isPage": 0, "total": 10, "pageNo": 1, "fodder": [{
"fodderId": 1660971131750776982,
"fodderName": "饲料名称1",
"planWeight": 5.0, "loadJumpWeight": 10.0
}, {
"fodderId": 1660971131750776983,
"fodderName": "饲料名称2",
"planWeight": 5.0, "loadJumpWeight": 10.0
}
]
}

# ⼆、撒料套件

1. 属性上报
 {
"deviceSn":"SN123456789", "taskId": 1660971131750776982, "farmhouseId": 1660971131750776982, "taskStatus": 1, "practicalFeedTime": 1699495263381, "userId": 1660971131750776982
}

## 2. 事件 2.1 任务状态上报

 {
"deviceSn":"SN123456789", "taskId": 1660971131750776982, "gateId": 1660971131750776982, "taskStatus": 1, "startTime": 1699494613627, "endTime": 1699494613627, "feedWeight": 12.0, "userId": 1660971131750776982
}

## 3. 服务 3.1 ⼈员信息下发

 {
"deviceSn": "SN123456789", "deviceType": 209, "isPage": 0, "total": 10, "pageNo": 1, "users": [{
"nickName": "张三",
"userId": 1660971131750776982
}, {
"nickName": "王五",
"userId": 1660971131750776983
}
], "weightUnit": 0
}

## 3.2 任务信息下发

 {
"deviceSn": "SN123456789",
"taskName": "张三",
"shift": 1, "feedDeviceName": "chehce", "gateList": [{
"gateId": 1660971131750776982,
"gateName": "栏舍名称1",
"shiftWeight": 5.0
}, {
"gateId": 1660971131750776983,
"gateName": "栏舍名称2",
"shiftWeight": 5.0
}
], "taskId": 1660971131750776982, "feedTime": 1699495259379, "allWeight": 10.0, "isPage": 0, "total": 10, "pageNo": 1
}

## 三、整体任务下发 服务

 {
"deviceSn": "SN123456789", "taskId": 1660971131750776982, "feedTime": 1699495259379,
"taskName": "张三",
"shift": 1,
"recipeName": "配⽅名称1",
"allWeight": 10.0, "relevancySN": "123123123123", "loadDeviceName": "loadDeviceName", "feedDeviceName": "feedDeviceName", "feedCarName": "feedCarName", "gateList": [{
"gateId": 1660971131750776982,
"gateName": "栏舍名称1",
"shiftWeight": 5.0
}, {
"gateId": 1660971131750776983,
"gateName": "栏舍名称2",
"shiftWeight": 5.0
}
"fodder": [{
"fodderId": 1660971131750776982,
"fodderName": "饲料名称1",
"planWeight": 5.0, "loadJumpWeight": 10.0
}, {
"fodderId": 1660971131750776983,
"fodderName": "饲料名称2",
"planWeight": 5.0, "loadJumpWeight": 10.0
}
], "isPage": 0, "total": 10, "pageNo": 1
}
],