---
name: extend-tc-ddop
description: Extend or modify TC/DDOP structure, DDI mapping, section, bin, or boom modeling, or TC read/write callback behavior in `applications/pdt/isobus_drill/isobus/section_control_implement_sim.*` and related VT sync code. Use when the task changes DDOP elements, TC totals, target-rate commands, geometry, section control sync, or any TC-facing process data.
---

# Extend TC DDOP

先读：

- `references/workflow.md`
- `../../design_TCDDOP.md`
- `../../design_change_map.md`

按下面的规则执行：

1. 先判断需求属于“结构变化”还是“运行期值变化”，两者改动点不同。
2. 先补 DDOP 运行模型和参数初始化，再补 `create_ddop()`，最后补 callback。
3. TC 可写的值必须有清晰的落地路径，通常要继续核对 `DrillVtApplication::update_tc()`。
4. 涉及几何、区段数、料箱数、DDI 集合变化时，检查 DDOP 是否需要重发。
5. 完成后给出最小验证结果，至少覆盖：TC 读值、TC 写值、VT/控制层同步。

交付物必须包含：

- DDOP/运行模型的变更点
- 读写回调补点
- VT/TC 同步补点
- 单位或 DDI 说明
- DDOP 重发判断
