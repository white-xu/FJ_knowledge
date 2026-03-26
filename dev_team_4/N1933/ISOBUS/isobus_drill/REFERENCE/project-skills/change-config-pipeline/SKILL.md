---
name: change-config-pipeline
description: Add or modify a configuration field that must flow through defaults, EEPROM, interface structs, VT pages, and optionally control or TC logic in `applications/pdt/isobus_drill`. Use when a change touches `drill_comm.*`, `drill_eeprom.*`, `drill_isobus.*`, profile data, section data, hopper, geometry, speed-source settings, or any persisted configuration exposed to VT.
---

# Change Config Pipeline

先读：

- `references/workflow.md`
- `../../design_overview.md`
- `../../design_change_map.md`

按下面的规则执行：

1. 先判断配置属于哪一层所有权：common、profile、section、hopper、geometry、speed source、other、license 或仅运行态。
2. 默认按 `drill_comm -> drill_isobus -> drill_eeprom -> vt_application -> drill_ctrl/TC` 的顺序扫描，不跳层。
3. 任何持久化配置都必须同时检查默认值、范围校验、EEPROM 镜像、VT 读写路径。
4. 任何带单位的配置都必须说明 UI 单位、接口单位和内部单位。
5. 完成后给出最小验证结果，至少覆盖：默认值、保存重进、重启保持、单位一致性。

交付物必须包含：

- 配置所有权分类
- 默认值和范围补点
- EEPROM 与接口补点
- VT 页面补点
- 控制或 TC 联动判断
