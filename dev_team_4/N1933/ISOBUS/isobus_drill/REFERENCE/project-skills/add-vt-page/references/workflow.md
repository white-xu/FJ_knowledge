# VT 页面扩展工作流

## 1. 适用范围

用于新增或调整以下内容：

- 新的 `IopDM_*` 数据页面
- 新的 `IopAM_*` 报警页面
- 页面中的数值输入、字符串输入、按钮、软键
- 页面保存逻辑
- 页面单位刷新逻辑

## 2. 先读哪段代码

优先查看这些入口：

- `isobus/vt_application.cpp:316` `VTClientUpdateHelper_tracked_init()`
- `isobus/vt_application.cpp:870` `handle_vt_key_events()`
- `isobus/vt_application.cpp:1611` `handle_numeric_value_events()`
- `isobus/vt_application.cpp:1760` `handle_string_value_events()`
- `isobus/vt_application.cpp:3199` `update_DataMask()`
- `isobus/vt_application.cpp:3310` `saveParam_DataMask()`
- `isobus/vt_application.cpp:6542` `update_units()`

新增页面时，默认先对照：

- `isobus/vt_application.cpp:3278` / `3380` / `6612`
- `isobus/vt_application.cpp:3636` `saveParam_IopDM_SetSection()`
- `isobus/vt_application.cpp:5633` `update_IopDM_SetSection_objects()`
- `isobus/vt_application.cpp:6815` `update_units_IopDM_SetSection()`

## 3. 固定改动顺序

1. 确认对象池已经有新页面、对象和宏定义。
2. 在 `isobus/vt_application.hpp` 增加函数声明。
3. 在 `VTClientUpdateHelper_tracked_init()` 增加页面与 `SoftKeyMask` 的 tracked 关系。
4. 在 `handle_vt_key_events()` 增加页面导航、确认、返回、翻页、加减等按钮行为。
5. 在 `handle_numeric_value_events()` / `handle_string_value_events()` 增加页面输入事件分发。
6. 在 `update_DataMask()` 增加页面刷新分派。
7. 在 `saveParam_DataMask()` 增加页面保存分派。
8. 在 `update_units()` 增加页面单位刷新分派。
9. 实现 `update_IopDM_xxx_objects()`。
10. 实现 `saveParam_IopDM_xxx()`。
11. 实现 `update_units_IopDM_xxx()`。
12. 检查是否需要同步其他页面缓存或联动页面。

## 4. 写页面刷新函数时的约束

- 刷新函数负责把底层配置或缓存写入对象，不负责持久化。
- 读取来源优先用 `drl_intf_get_*`，不要直接跨层改 EEPROM。
- 如果页面支持不同 profile 或不同 index，刷新函数必须显式处理 `configIndex`。
- 页面对象中如果有 `ObjectPointer`、`OutputList`、`SoftKeyMask`，刷新函数要一起更新。

## 5. 写保存函数时的约束

- 保存函数负责把对象值写回 `drl_intf_set_*`。
- 需要持久化的项，必须沿现有接口触发 EEPROM 保存。
- 保存后如果页面还要继续显示，通常要立即刷新一次本页或相关页，避免 UI 仍显示旧值。
- 涉及 profile、section 数量、几何参数时，考虑是否会影响 TC/DDOP。

## 6. 写单位刷新函数时的约束

- 单位刷新函数只处理单位显示和相关文本、格式，不改业务值。
- 如果页面包含面积、距离、重量、速率，先核对底层 getter 的单位。
- 任何新增显示对象只要带单位，就必须补进 `update_units_IopDM_xxx()`。

## 7. 事件分发检查清单

新增页面后至少检查下面几处是否都有分支：

- 页面入口按钮
- 返回按钮
- 确认/保存按钮
- 数值输入对象
- 字符串输入对象
- 增减翻页按钮
- `update_DataMask()`
- `saveParam_DataMask()`
- `update_units()`

## 8. 常见漏改

- `tracked_init` 没补，导致软键或页面切换行为异常
- `update_DataMask()` 补了，但 `saveParam_DataMask()` 没补
- `handle_numeric_value_events()` 补了，但 `handle_vt_key_events()` 没有入口按钮
- 页面对象刷新函数写了，但单位函数没写
- 有两个页面共用一组对象，保存后另一个页面的缓存没有刷新
- 功能标签或 `objectID` 分支重复，后面的逻辑被前面的分支吞掉

## 9. 最小验证

1. 页面是否能从入口正确进入
2. 页面对象是否显示当前配置
3. 输入修改后点击保存是否生效
4. 返回再进入是否仍显示新值
5. 单位切换后该页单位对象是否同步更新
6. 如果页面改的是区段、几何、目标速率，检查是否影响 TC 同步
