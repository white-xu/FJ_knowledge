# 编译与构建问题处理工作流

## 1. 输入

主输入可以来自：

- `WORKFLOW/MODIFY/编号-描述.md`
- `WORKFLOW/REVIEW/编号-描述.md`
- 用户直接提供的编译错误日志

实际源码仓库：

- `D:\AAAWorkSpace\n1933_isobus_vcu_src_planter222`

## 2. 工程构建特征

该工程同时存在：

- `Debug/`
- 根目录 `Makefile`
- 根目录 `SConstruct`
- `.project` / `.cproject`

说明它兼容 RT-Thread Studio / Eclipse、Make、SCons 多种入口。

## 3. 构建选择顺序

优先级如下：

1. 用户明确指定的构建命令或工作目录
2. `Debug/` 下的 make 构建
3. 根目录 `make`
4. 根目录 `scons`

除非前一种明确不可用，否则不要擅自切换到下一种。

## 4. 常见入口

### 4.1 Debug make

适用条件：

- 问题来自 RT-Thread Studio / Eclipse
- `Debug/` 目录中存在可用 make 工程

常见动作：

- 清理
- 构建
- 定位编译和链接错误

### 4.2 根目录 Makefile

适用条件：

- 用户就是在根目录运行 `make`
- 或项目当前使用的是根目录 make 流程

### 4.3 SCons

适用条件：

- 用户明确使用 `scons`
- 错误与 `SConstruct`、`rtconfig.py`、SCons 规则相关

## 5. 修复原则

- 优先最小改动
- 先修直接错误，再看连带错误
- 如果需要改公共接口、宏定义、构建规则或模块边界，先判断是否超出本轮修复范围
- 如果问题源头其实是设计缺口，要在构建记录里明确指出

## 6. 输出位置

输出到：

- `WORKFLOW/BUILD/`

文件名：

- 与输入文件同名

## 7. 输出建议

至少记录：

1. 使用的仓库与构建入口
2. 执行的命令
3. 关键报错
4. 修复动作
5. 当前编译结果
6. 尚未处理的 warning
7. 是否建议回到 `REVIEW` 或 `DETAILDESIGN`
