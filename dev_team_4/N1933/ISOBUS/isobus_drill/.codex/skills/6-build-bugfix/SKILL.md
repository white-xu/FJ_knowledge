---
name: 6-build-bugfix
description: Compile ISOBUS drill changes, close build failures, and handle MCU-style bugfix loops for the RT-Thread project, then save the record to `WORKFLOW/BUILD/`. Use when the user asks to compile after coding, fix build or link failures, analyze MCU compile issues, or continue from `WORKFLOW/MODIFY/*` or `WORKFLOW/REVIEW/*` into a build-verify-fix loop.
---

# 6 Build Bugfix

先读：

- `references/workflow.md`
- `../../../code/代码说明.md`
- `../../../WORKFLOW/README.md`

按下面的规则执行：

1. 先参考 `REFERENCE/global-skills/mcu-bugfix` 的构建闭环方法，再适配到 `n1933_isobus_vcu_src_planter222` 的 RT-Thread 工程。
2. 优先沿用户当前构建系统推进，不要无故在 `Debug make`、根目录 `make`、`scons` 之间切换。
3. 不停在“分析错误”阶段，默认进入“修复 -> 重编译 -> 再修复”的闭环，直到没有编译或链接错误，或者遇到需要用户决策的高风险改动。
4. 最终必须落盘到 `../../../WORKFLOW/BUILD/`，文件名与输入保持同名。

交付物至少包含：

- 使用的构建入口与命令
- 主要报错与修复结论
- 当前是否编译通过
- 未处理 warning 或风险
- 是否需要回退到设计阶段
