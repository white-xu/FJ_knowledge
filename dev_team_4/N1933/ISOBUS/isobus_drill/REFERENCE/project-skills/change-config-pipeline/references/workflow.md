# 配置链路变更工作流

## 1. 适用范围

用于新增或调整以下内容：

- 通用配置默认值
- profile 配置项
- section 配置项
- 几何、料箱、速度源、其他配置
- 需要 EEPROM 持久化并暴露到 VT 的业务参数

## 2. 关键代码入口

- `drill_comm.h/.c`：`DRILL_CFG_DFV_TYPE_E`、`drill_cfg_dfv[]`
- `drill_isobus.h`：`ISO_DRILL_CFG_*` 结构
- `drill_isobus.c`：`drl_intf_get_*` / `drl_intf_set_*`
- `drill_eeprom.c:1198` `drl_eeprom_init_default_profile()`
- `drill_eeprom.c:1255` `drl_eeprom_init_default_seed_profile()`
- `drill_eeprom.c:1277` `drl_eeprom_init_default_fert_profile()`
- `drill_eeprom.c:1294` `drl_eeprom_init_default_profile_section()`
- `drill_eeprom.c:1334` `drl_eeprom_value_check()`
- `drill_eeprom.c:1521` `drl_eeprom_init()`
- `drill_eeprom.c:938` `drl_eeprom_save_profile_common()`
- `drill_eeprom.c:973` `drl_eeprom_save_profile_section()`
- `drill_eeprom.c:1691` `drl_eeprom_save_seed_profiles()`
- `drill_eeprom.c:1707` `drl_eeprom_save_fert_profiles()`

## 3. 固定改动顺序

1. 明确配置归属和是否持久化。
2. 在 `drill_comm.h/c` 增加默认值、最小值、最大值。
3. 在 `drill_isobus.h` 的对应 `ISO_DRILL_CFG_*` 中补字段。
4. 在 `drill_isobus.c` 增加 getter/setter。
5. 在 `drill_eeprom.h/c` 补镜像字段、默认初始化、值校验和保存路径。
6. 在 `vt_application.cpp` 对应页面补刷新、保存和单位逻辑。
7. 如果该配置会影响控制计算或 TC/DDOP，再补 `drill_ctrl.c` 或 `section_control_implement_sim.cpp`。

## 4. 配置分类建议

优先判断配置属于哪一类：

- `profile_common`：速度源、单位、通用工作参数
- `seed profile`：株距、亩播量、排种相关
- `fert profile`：施肥目标、校准等
- `section config`：区段数、区段宽度、行距
- `hopper`：总量、余量、报警阈值
- `geometry`：挂接点、偏移、区段控制时延
- `other`：报警使能、演示模式等

这个分类决定字段应该放在哪个 EEPROM 镜像和哪个 VT 页面。

## 5. 单位检查

新增配置后至少回答这四个问题：

1. VT 输入单位是什么
2. `drl_intf_get/set_*` 暴露的单位是什么
3. `g_drl_info` 或 EEPROM 内部单位是什么
4. 是否需要同步到 TC DDI，若需要，TC 单位是什么

## 6. 常见漏改

- `drill_cfg_dfv[]` 补了，EEPROM 默认初始化没补
- getter 有了，setter 没有真正保存
- VT 保存后值写到缓存，但没有调用 EEPROM 保存函数
- 越界校验没补，重启后值被强制回退
- 一个字段同时存在于 common 和 profile，但只改了一处

## 7. 最小验证

1. 默认值是否正确装载
2. VT 页面能否显示和修改该配置
3. 保存后重新进入页面是否保持
4. 重启后是否保持
5. 控制逻辑是否真的消费了新配置
6. 如涉及 TC，TC 看到的值是否一致
