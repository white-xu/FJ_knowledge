---
name: add-vt-page
description: Add or modify a VT page, mask, soft key flow, save path, or unit refresh path in `applications/pdt/isobus_drill/isobus/vt_application.*`. Use when the task involves new `IopDM_*` or `IopAM_*` pages, new VT inputs or buttons, page navigation, tracked masks, page-level save logic, or changes to `update_DataMask`, `saveParam_DataMask`, or `update_units`.
---

# Add VT Page

先读：

- `references/workflow.md`
- `../../add_new_VT_page.txt`
- `../../design_VTObjectPool.md`
- `../../design_change_map.md`

按下面的规则执行：

1. 先找一个最接近的新页面模板，默认优先参考 `IopDM_SetSection`。
2. 只把 `isobus/objectpool/` 当成生成产物来源，读取对象 ID 宏即可，不在这个 skill 中修改对象池二进制导出内容。
3. 先补声明和分发入口，再补页面对象刷新、保存和单位函数，不要反过来写。
4. 同时检查页面跳转、软键掩码和输入事件三条链路，避免只补一半。
5. 完成后给出最小验证结果，至少覆盖：页面打开、输入保存、返回重进、单位刷新。

交付物必须包含：

- 新页面涉及的函数入口和声明
- 新页面对象刷新函数
- 新页面保存函数
- 新页面单位刷新函数
- 事件分发与页面跳转补点
- 漏改项自检结论
