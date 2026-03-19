# Android 混淆治理现状分析与三阶段整改方案

本文档基于 [code-obfuscation-governance-plan-android.md](/Volumes/ExternalSSD/workspace/sweeprobot/code-obfuscation-governance-plan-android.md) 对当前 `sweeprobot` 项目进行现状分析，并给出可落地的三阶段修改方案、建议排期与执行计划，供后续继续调整。

## 1. 当前项目现状判断

### 1.1 已满足的基础项

- `release` 已开启 `minifyEnabled true`，见 [app/build.gradle](/Volumes/ExternalSSD/workspace/sweeprobot/app/build.gradle#L77)
- 当前只有 `product` flavor，混淆入口相对集中，见 [app/build.gradle](/Volumes/ExternalSSD/workspace/sweeprobot/app/build.gradle#L91)
- `release` 已接入默认 ProGuard 文件与自定义规则文件，见 [app/build.gradle](/Volumes/ExternalSSD/workspace/sweeprobot/app/build.gradle#L80)
- 当前已有 `keyword.txt`，说明历史上尝试过字典混淆，见 [app/keyword.txt](/Volumes/ExternalSSD/workspace/sweeprobot/app/keyword.txt)

结论：

- 项目不是“还没做混淆”，而是“已经开了混淆，但混淆治理质量不足”。

### 1.2 当前最核心的差距

#### 差距 A：规则数量多，但保留粒度过粗

当前 `app/proguard-rules.pro` 粗略统计结果：

- 约 `153` 条 `-keep`
- 约 `16` 条 `-keepclassmembers`
- 约 `2` 条 `-keepclasseswithmembers` / `-keepclasseswithmembernames`
- 约 `10` 条 `-dont*`

其中业务域存在大量整包保留，例如：

- [app/proguard-rules.pro](/Volumes/ExternalSSD/workspace/sweeprobot/app/proguard-rules.pro#L437)
- [app/proguard-rules.pro](/Volumes/ExternalSSD/workspace/sweeprobot/app/proguard-rules.pro#L454)
- [app/proguard-rules.pro](/Volumes/ExternalSSD/workspace/sweeprobot/app/proguard-rules.pro#L463)
- [app/proguard-rules.pro](/Volumes/ExternalSSD/workspace/sweeprobot/app/proguard-rules.pro#L466)
- [app/proguard-rules.pro](/Volumes/ExternalSSD/workspace/sweeprobot/app/proguard-rules.pro#L477)

对应风险：

- 类名、成员名、包结构大量保留
- 核心业务骨架在反编译后仍容易识别
- 规则文件可维护性较差，后续继续膨胀的概率高

#### 差距 B：R8 收缩和优化收益被主动关闭

当前规则文件中明确存在：

- [app/proguard-rules.pro](/Volumes/ExternalSSD/workspace/sweeprobot/app/proguard-rules.pro#L30) `-dontshrink`
- [app/proguard-rules.pro](/Volumes/ExternalSSD/workspace/sweeprobot/app/proguard-rules.pro#L32) `-dontoptimize`

对应风险：

- 无用代码不会被有效删除
- 包体、方法数、逆向暴露面都偏大
- 现阶段的 release 更像“做了重命名”，而不是完整的 shrink + obfuscate + optimize

#### 差距 C：调试能力直接进入主源码和 Manifest

主源码中 `view/debug` 目录约有 `16` 个文件，同时 Manifest 直接声明了多项 debug Activity，例如：

- [app/src/main/AndroidManifest.xml](/Volumes/ExternalSSD/workspace/sweeprobot/app/src/main/AndroidManifest.xml#L186)
- [app/src/main/AndroidManifest.xml](/Volumes/ExternalSSD/workspace/sweeprobot/app/src/main/AndroidManifest.xml#L202)
- [app/src/main/AndroidManifest.xml](/Volumes/ExternalSSD/workspace/sweeprobot/app/src/main/AndroidManifest.xml#L234)
- [app/src/main/AndroidManifest.xml](/Volumes/ExternalSSD/workspace/sweeprobot/app/src/main/AndroidManifest.xml#L413)
- [app/src/main/AndroidManifest.xml](/Volumes/ExternalSSD/workspace/sweeprobot/app/src/main/AndroidManifest.xml#L554)

同时常量与业务代码里也存在明显 debug 路由和文案引用，例如：

- [app/src/main/java/com/fjdynamics/sweeprobot/constant/ConstantRouter.java](/Volumes/ExternalSSD/workspace/sweeprobot/app/src/main/java/com/fjdynamics/sweeprobot/constant/ConstantRouter.java#L117)
- [app/src/main/java/com/fjdynamics/sweeprobot/constant/ConstantRouter.java](/Volumes/ExternalSSD/workspace/sweeprobot/app/src/main/java/com/fjdynamics/sweeprobot/constant/ConstantRouter.java#L163)

对应风险：

- release 语义暴露明显
- debug 能力与正式能力耦合
- 后续即使收紧 keep，调试域本身仍然容易被定位

#### 差距 D：单模块项目但业务域很重，规则复杂度已经接近多模块项目

当前虽然只有一个 Android 应用模块，但源码目录已明显形成多个能力域：

- `bean`
- `module`
- `net`
- `mqtt`
- `remotecontrol`
- `repository`
- `view.map`
- `view.mission`
- `view.debug`
- `xrouter`

例如 `bean` 目录下文件约 `137` 个，说明当前“单文件规则集中维护”的方式已经不适合长期治理。

## 2. 对照三阶段目标的现状结论

这里按三阶段目标来对照，不按文档里的五个执行动作拆。

### 2.1 阶段一目标：建立基础基线

目标要求：

- release 必须开启混淆
- 产出 mapping
- 业务代码默认允许混淆
- 规则只保留必要 keep

当前判断：

- `release` 开启混淆：已满足
- mapping 是否稳定归档：仓库内看不到明确流程，视为未闭环
- 业务代码默认允许混淆：未满足
- 规则只保留必要 keep：未满足

结论：

- 阶段一只完成了“开关打开”，尚未完成“基线治理”。

### 2.2 阶段二目标：达到生产基线

目标要求：

- 规则按模块分层治理
- 禁止大范围偷懒式 keep
- 高价值模块收敛包结构和类结构语义
- 敏感字符串开始治理

当前判断：

- 规则分层治理：未满足
- 大范围整包 keep：大量存在
- 高价值模块语义收敛：未满足
- 敏感字符串治理：仓库中未看到系统化方案

结论：

- 当前项目距离生产基线还有明显差距，尤其是规则边界和调试/业务语义收口。

### 2.3 阶段三目标：增强逆向成本

目标要求：

- 对高价值模块引入更强 R8 收口策略
- 必要时引入字符串加密或商业加固
- 建立逆向收益评估机制

当前判断：

- 更强 R8 策略：未启用
- 字符串加密/商业加固：未看到
- 逆向收益评估：未看到

结论：

- 阶段三目前基本尚未启动。

## 3. 建议修改方案

## 3.1 方案原则

- 先改规则治理，再谈高强度加固
- 先拆“业务整包 keep”，再碰深层优化
- 先补 release 验证与 mapping 留存，再扩大整改面
- 以低风险试点方式推进，避免一次性收紧导致发布阻塞

## 3.2 阶段一修改方案：把“已开混淆”变成“已建立基线”

建议目标：

- 在不破坏当前 release 稳定性的前提下，建立规则台账、回归清单和最小可治理边界

建议修改项：

1. 规则台账化

- 把 [app/proguard-rules.pro](/Volumes/ExternalSSD/workspace/sweeprobot/app/proguard-rules.pro) 中全部规则分为：
  - Android 组件
  - 反射 / 注解
  - WebView / JSInterface
  - 第三方 SDK
  - 历史业务兜底
- 给每条业务 keep 增加“保留原因、负责人、是否待删除”标记

2. 建立高风险规则清单

- 首批纳入整改候选的规则建议包括：
  - `com.fjdynamics.sweeprobot.base.**`
  - `com.fjdynamics.sweeprobot.constant.**`
  - `com.fjdynamics.sweeprobot.exception.**`
  - `com.fjdynamics.sweeprobot.module.**`
  - `com.fjdynamics.sweeprobot.net.**`
  - `com.fjdynamics.sweeprobot.response.**`
  - 各类 `view.*.adapter.**`

3. 建立 release 验证清单

- 至少覆盖：
  - 冷启动
  - 登录/鉴权
  - 地图加载与建图
  - 任务创建/编辑/执行
  - MQTT / 远控核心链路
  - OTA 或升级入口

4. mapping 闭环

- 明确 mapping 文件生成路径、归档位置、和版本号的关联方式
- 形成“发版前必须留存 mapping”的发布约束

阶段一产出建议：

- 一份规则台账
- 一份风险规则清单
- 一份 release 回归清单
- 一份 mapping 留存约定

## 3.3 阶段二修改方案：收紧规则并达到生产基线

建议目标：

- 让业务代码从“默认大面积保留”转到“默认允许混淆，按需保留”

建议修改项：

1. 先拆业务兜底 keep

- 先从低风险区域试点删除整包 keep：
  - `view.adapter`
  - `view.anima`
  - `view.setting.adapter`
  - `view.selfcheck.adapter`
  - `response`
- 删除策略不是一次性全删，而是：
  - 先改成按类保留
  - 再改成按成员保留
  - 最后尽量只保留反射依赖点

2. 对 `bean` 包做分类治理

- 当前 `bean` 数量大，不建议直接保留整包
- 可以按用途拆分：
  - Gson/Jackson/Room/Parcelable 实体
  - 纯业务临时模型
  - 仅页面传参模型
- 对真正依赖序列化框架的类使用注解或更精细 keep，而不是整包 `-keep class ...bean.** { *; }`

3. 逐步移除 `-dontshrink`

- 先在试点分支上移除
- 通过 release 构建与最小回归清单确认影响
- 如果失败，定位真实缺失 keep，而不是直接恢复整包保留

4. 逐步移除 `-dontoptimize`

- 优先在 shrink 稳定后执行
- 如果特定链路异常，补充精确兼容规则，不直接回退整个优化能力

5. 收敛调试能力

- 把 `view.debug` 相关页面与路由做一次梳理
- 目标不是立刻删掉全部 debug 能力，而是至少做到：
  - release 不直接暴露明显 debug 入口
  - debug 路由和页面从主功能路径剥离
  - 能迁到 `debug` sourceSet 或开关控制的能力优先迁移

阶段二产出建议：

- 一版明显收紧后的规则文件
- 一份“已删除 / 已替换 / 待验证”的规则迁移记录
- 一份 shrink/optimize 开启后的回归报告
- 一份 debug 能力收口方案

## 3.4 阶段三修改方案：高价值域增强治理

建议目标：

- 在规则已收紧的前提下，进一步降低高价值业务域的逆向可读性

建议修改项：

1. 聚焦高价值域

- 优先顺序建议：
  - `remotecontrol`
  - `mqtt`
  - `net`
  - `view.map`
  - 账号/鉴权相关链路

2. 引入更强 R8 收口策略

- 评估启用：
  - `-repackageclasses`
  - `-flattenpackagehierarchy`
- 这一步不要在阶段一、二就急着开，因为一旦规则基础没打牢，定位问题会非常痛苦

3. 敏感字符串治理

- 梳理：
  - debug 路由名
  - 关键接口路径
  - 动作码
  - 远控/地图/设备控制相关语义字符串
- 优先治理“高语义、低变更频率”的常量

4. 建立逆向抽检机制

- 每个大版本至少抽检一次 release 包
- 检查项：
  - 是否能快速定位 debug 域
  - 是否能快速看出 map / mission / remotecontrol / mqtt 骨架
  - 是否能从字符串中直接识别关键能力

阶段三产出建议：

- 高价值域整改清单
- 一份 release 反编译抽检报告
- 一份是否需要商业加固/字符串加密的决策建议

## 4. 建议排期

以下排期按“1 名 Android 主负责人 + 1 名协助开发 + 1 名测试支持”估算。你后续可以基于团队人力再压缩或拉长。

### 4.1 方案 A：稳妥版排期

总周期建议：`6 周`

第 1 周：

- 规则盘点
- 建立台账
- 输出高风险清单
- 确认 release 回归用例

第 2 周：

- 处理第一批低风险整包 keep
- 建立 mapping 留存流程
- 完成一次基线 release 验证

第 3 周：

- 继续收紧业务 keep
- 试点清理 `view.adapter`、`response`、部分 `base`
- 开始梳理 `bean` 分类

第 4 周：

- 移除 `-dontshrink`
- 跑完整回归
- 补精准 keep

第 5 周：

- 评估并移除 `-dontoptimize`
- 梳理 `view.debug` 能力，输出收口方案
- 处理第一批 debug 入口收敛

第 6 周：

- 聚焦高价值域收口
- 做一次 release 反编译抽检
- 固化发布检查项和 CR 规范

### 4.2 方案 B：更保守的发布友好排期

总周期建议：`8 周`

- 第 1 到 2 周：只做盘点、台账、回归清单、mapping 流程
- 第 3 到 4 周：只清理低风险整包 keep
- 第 5 周：移除 `-dontshrink`
- 第 6 周：稳定回归与补规则
- 第 7 周：移除 `-dontoptimize`
- 第 8 周：处理 debug 收口与高价值域抽检

适用场景：

- 版本发布压力高
- 缺少专职测试
- 业务回归成本较大

## 5. 建议执行计划

## 5.1 第一阶段执行计划

负责人建议：

- Android 主负责人 1 人
- 模块负责人按域认领

任务拆分：

1. 清点所有业务整包 keep
2. 给 keep 规则打标签
3. 建 release 回归清单
4. 明确 mapping 归档责任人

完成标准：

- 团队能回答“为什么这条规则要保留”
- 团队知道“删掉哪类规则风险最低”

## 5.2 第二阶段执行计划

负责人建议：

- Android 主负责人 1 人
- 测试支持 1 人

任务拆分：

1. 选 1 到 2 个低风险包试点收紧
2. 逐步删除整包 keep
3. 开启 shrink
4. 稳定后开启 optimize

完成标准：

- 业务规则明显减少
- release 构建与回归稳定
- 调试能力开始从正式路径剥离

## 5.3 第三阶段执行计划

负责人建议：

- Android 主负责人 1 人
- 架构/安全评审支持 1 人

任务拆分：

1. 选高价值域做语义收口
2. 做一次 release 反编译抽检
3. 评估是否需要字符串加密或商业加固

完成标准：

- 反编译后不再容易快速定位核心业务骨架
- 发布流程中形成混淆治理门禁

## 6. 风险与注意事项

- 不建议一开始就打开 `-repackageclasses` 或 `-flattenpackagehierarchy`
- 不建议直接删除整包 keep 后一次性全量发布
- 不建议在没有 release 回归清单前移除 `-dontshrink`
- `bean` 包和 `debug` 域会是本项目两块最容易拖慢进度的区域

## 7. 推荐的启动顺序

如果要尽快启动，我建议就按下面这个顺序走：

1. 先做规则台账和高风险清单
2. 然后选 `response`、`view.adapter`、`view.setting.adapter` 做第一批试点
3. 试点稳定后推进 `-dontshrink`
4. shrink 稳定后再推进 `-dontoptimize`
5. 最后处理 `bean` 包、`debug` 域和高价值业务域增强治理

这个顺序的好处是：

- 风险最容易控制
- 每周都有可见成果
- 不会一上来就卡在最难的 `bean` 和 `debug` 区域
