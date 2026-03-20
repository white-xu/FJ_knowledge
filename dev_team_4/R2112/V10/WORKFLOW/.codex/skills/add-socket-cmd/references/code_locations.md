# 代码定位指南

本文件帮助快速定位需要修改的代码位置。

## 关键文件路径

所有路径相对于 fjservice 目录：
- `fj_api.h` — CMD枚举定义、结构体声明、函数声明
- `fj_api.c` — AppMsgParse分发函数、CMD响应函数实现
- `fj_config.c/h` — 配置持久化
- `host/fj_host.c/h` — 系统级操作（WiFi/ADB等）

## fj_api.h 中 CMD 枚举插入位置查找

CMD枚举在 `enum CMD_MSG_TYPE` 中，按编号排序。查找插入位置：

```bash
# 查找当前枚举中最接近目标编号的位置
grep -n "0X01f" fj_api.h   # 查找0x01Fx附近的SET命令
grep -n "0X02"  fj_api.h   # 查找所有QUERY命令
grep -n "0X03"  fj_api.h   # 查找所有REPORT命令
```

## fj_api.c 中 AppMsgParse case 插入位置查找

AppMsgParse 函数中的 switch-case 按CMD类别分组：

```bash
# 定位AppMsgParse函数
grep -n "void AppMsgParse" fj_api.c

# 查找特定CMD附近的case
grep -n "case SET_DEV_LOCK_STATUS" fj_api.c    # SET命令区域末尾
grep -n "case DEV_SELF_INFO_REQ" fj_api.c      # QUERY命令区域
```

case插入规则：
- SET命令(0x01xx)：插入到其他SET case附近
- QUERY命令(0x02xx)：插入到其他QUERY case附近
- REPORT命令(0x03xx)：通常不需要在AppMsgParse中添加case

## 函数声明位置

- 如果函数在 `fj_api.c` 中实现 → 在 `fj_api.h` 中声明
- 如果函数在其他模块实现（如 `fj_gnss.c`）→ 在对应头文件（`fj_gnss.h`）中声明
- 全局变量同理

## ProjectSpec文件位置

框架规格文件在两个位置（保持同步）：
- `ProjectSpec_*.json`（根目录）
- `agent/project/ProjectSpec_*.json`

新增CMD后需更新 `ProjectSpec_02_commands.json`。
