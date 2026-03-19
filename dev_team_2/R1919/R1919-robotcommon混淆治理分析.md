# robotcommon Android 混淆治理改造计划

## 1. 文档目的

本文档基于 `code-obfuscation-governance-plan-android.md`，结合 `robotcommon` 当前工程现状，给出一版可执行、可裁剪的项目改造方案。

本文档重点回答 3 个问题：

- 当前项目处于什么阶段
- 距离 3 个阶段目标还有哪些差距
- 建议按照什么顺序推进改造、排期和验收

## 2. 当前项目结论

当前项目尚未达到治理方案中的“第一阶段，建立基线”。

判断依据如下：

- Android release 未开启 R8 混淆，`minifyEnabled false`、`shrinkResources false`
- 当前 `proguard-rules.pro` 中存在 `-dontshrink`、`-dontoptimize`
- 规则未按模块分层，仍是单文件堆积
- 存在较多宽泛 `keep` 规则，削弱了后续治理空间
- Flutter release 构建链未启用 `--obfuscate` 与 `--split-debug-info`
- release 产物中仍保留明显 debug/test 语义与入口
- 仓库中仍存在高价值明文常量、调试地址、推送配置、密钥材料

## 3. 当前现状分析

### 3.1 配置层现状

当前 Android 配置的主要问题：

- `release` 未开启混淆
- `release` 未开启资源收缩
- 虽然配置了 `proguardFiles`，但由于 `minifyEnabled false`，实际未形成治理收益

涉及文件：

- `android/app/build.gradle`

当前判断：

- 基础基线未达成

### 3.2 规则层现状

当前混淆规则的主要问题：

- 单文件维护，无法区分业务规则和第三方规则
- 存在关闭 shrink/optimize 的全局规则
- 存在大范围保留规则
- 存在重复规则和历史遗留规则
- 缺少“为什么保留”的说明、负责人和清理计划

高风险表现包括但不限于：

- `-dontshrink`
- `-dontoptimize`
- `-keep public class * extends android.app.Activity`
- `-keep public class * extends android.app.Service`
- `-keep class com.tencent.android.tpush.** {*;}`
- `-keep class android.support.v4.** { *; }`

当前判断：

- 第二阶段要求的“规则分层治理”和“禁止偷懒型规则”尚未开始

### 3.3 Flutter/Dart 层现状

当前构建脚本中，Android 发布命令仍是普通 release 构建，没有启用 Dart 层混淆和符号拆分。

现状表现：

- `archive_app.sh` 使用 `flutter build apk --release`
- `up_app.py` 使用 `flutter build apk --release`
- 未看到 `--obfuscate`
- 未看到 `--split-debug-info`

当前判断：

- 当前治理基本只停留在 Android 原生层，Dart 层尚未纳入发布基线

### 3.4 语义暴露现状

当前项目在 release 语义暴露上风险较高，主要包括：

- debug 页面与测试页面仍在正式路由表中
- Mine 页面存在 debug 入口
- 路由名、页面名、模块名、控制语义命名可读性较高
- 网络、MQTT、SFTP、地图、remote control 等业务语义在代码中可较快定位
- 环境配置中保留较多 mock、test、ws 地址

当前判断：

- 第二阶段“削减语义残留”未开始

### 3.5 安全边界相关现状

结合治理原则，“混淆不是安全边界”，当前项目还有一些不能依赖混淆解决的问题：

- `android/app/build.gradle` 中存在推送配置和签名配置
- `lib/config/const.dart` 中存在 SFTP 私钥和厂商推送 secret
- 打包脚本中存在 webhook、上传 key
- AndroidManifest 仍允许 cleartext traffic

当前判断：

- 这部分需要并行做“秘密收口”和“发布链治理”，否则即便混淆开启，真实风险仍然较高

## 4. 对照三阶段目标的差距判断

### 4.1 第一阶段目标对照

第一阶段目标：

- release 必须开启 `minifyEnabled true`
- 产出 mapping 文件
- 业务代码默认允许混淆
- 规则只保留必要 keep

当前差距：

- release 未开启混淆
- mapping 虽理论可产出，但当前链路未形成有效治理闭环
- 业务代码尚未进入“默认允许混淆”的状态
- 规则保留范围明显过宽

结论：

- 第一阶段未达成

### 4.2 第二阶段目标对照

第二阶段目标：

- 规则按模块分层治理
- 禁止大范围偷懒 keep
- 高价值模块收敛包结构和类结构语义
- 敏感字符串开始治理

当前差距：

- 规则未分层
- 宽 keep 规则较多
- 路由、调试、环境和业务语义暴露较多
- 敏感字符串与秘密常量仍大量保留在仓库中

结论：

- 第二阶段尚未启动

### 4.3 第三阶段目标对照

第三阶段目标：

- 对高价值模块引入更强 R8 收口策略
- 必要时引入商业加固或字符串加密工具
- 建立逆向收益评估机制

当前差距：

- 还未完成基础基线
- 尚不适合直接进入商业加固阶段
- 尚未建立逆向验证与发布门禁

结论：

- 第三阶段暂无实施条件，需建立在前两阶段稳定完成之后

## 5. 建议改造方案

## 5.1 第一阶段，建立基线

建议周期：

- 1 到 2 周

建议目标：

- 让 Android release 和 Flutter release 都进入“可控混淆发布”状态

建议动作：

- 在 `android/app/build.gradle` 中开启 `release` 的 `minifyEnabled true`
- 评估并逐步开启 `shrinkResources true`
- 清理与 R8 目标冲突的全局规则
- 保留最小可用的第三方兼容规则
- 为 Flutter Android 发布命令补充：
  - `--obfuscate`
  - `--split-debug-info`
- 建立 mapping 和 Dart symbols 的版本归档目录
- 建立 release smoke test 清单

建议交付物：

- 一个可安装、可启动、核心流程可回归的混淆 release 包
- 一份 `keep` 规则分类表
- 一份 mapping/symbols 留存约定

## 5.2 第二阶段，削减语义残留

建议周期：

- 2 到 6 周

建议目标：

- 在不破坏业务的前提下，明显降低 release 中的业务语义残留

建议动作：

- 将 `proguard-rules.pro` 按模块和原因拆分
- 重点清理宽 keep 规则
- release 中移除 debug 页面、测试页面、隐式测试入口
- 将日志、测试 URL、mock/ws 地址、内部调试语义做 release 剥离
- 收敛高价值业务模块命名暴露
- 将敏感配置从仓库中迁出到 CI secret、未入库配置或服务端配置

建议优先治理模块：

- 路由与 debug 入口
- 网络与日志
- MQTT / SFTP / remote control
- 地图编辑与机器人控制相关模块
- 推送与厂商配置

建议交付物：

- 分层后的混淆规则目录
- release 入口裁剪清单
- 敏感字符串与秘密迁移清单
- 一版“反编译后语义残留对比记录”

## 5.3 第三阶段，增强逆向成本

建议周期：

- 1 到 3 个月

建议目标：

- 对高价值模块进行更强收口，并把治理机制固化到发布流程

建议动作：

- 对高价值模块试点更强 R8 收口策略
- 评估 `-repackageclasses`、`-flattenpackagehierarchy`
- 评估商业加固或字符串加密工具
- 建立固定的逆向验证流程
- 将混淆检查、symbols 留存、release 验收纳入 CI 门禁

建议交付物：

- 高价值模块强收口试点结果
- 逆向收益评估记录
- CI 门禁规则
- 是否引入商业工具的决策结论

## 6. 建议实施顺序

推荐按以下顺序执行：

1. 先打通可用的混淆 release 构建链
2. 再清理阻碍混淆收益的宽规则
3. 再削减 release 中的 debug/test 语义
4. 再治理仓库中的敏感字符串和秘密
5. 最后再做强收口和商业加固评估

原因：

- 如果先做商业加固，但 release 仍未开启 R8、Dart 仍未混淆，收益会非常有限
- 如果不先裁掉 debug/test 入口，反编译收益仍然很高
- 如果不先清理密钥与私钥暴露，混淆增强无法真正降低核心风险

## 7. 建议排期

以下排期按“可落地、可灰度、可回归”估算，后续可按资源调整。

### 第 1 周

目标：

- 建立项目基线

任务：

- 清点现有 `keep` 规则
- 输出规则分类表
- 改造 Android/Flutter 发布命令
- 建立 mapping/symbols 留存目录
- 产出首个混淆测试包

### 第 2 周

目标：

- 混淆兼容稳定

任务：

- 修复反射/JNI/序列化兼容问题
- 完成 rules 分层初稿
- 完成 release smoke case 回归
- 达成第一阶段目标

### 第 3 到 4 周

目标：

- 先完成语义裁剪第一轮

任务：

- 移除 debug 页面、测试页面、Mine 调试入口
- 治理日志打印与测试语义
- 收敛路由与调试命名暴露
- 迁移打包脚本中的 webhook 和上传 key

### 第 5 到 6 周

目标：

- 完成第二阶段主体工作

任务：

- 继续压缩宽 keep 规则
- 完成敏感字符串和配置迁移第一轮
- 对高价值模块做反编译对比
- 达成第二阶段目标

### 第 7 到 12 周

目标：

- 试点增强治理

任务：

- 对高价值模块做强收口试点
- 评估商业加固或字符串加密工具
- 建立逆向收益评估与 CI 门禁

## 8. 建议责任分工

建议至少拆成以下责任面：

- Android 构建负责人
  - R8、ProGuard、Gradle 发布链、mapping 留存
- Flutter 负责人
  - Dart obfuscation、release feature gating、调试入口治理
- 业务模块负责人
  - 配合确认反射、序列化、WebView、推送、SFTP 兼容范围
- QA 负责人
  - release 混淆回归矩阵和灰度验证
- 平台/DevOps 负责人
  - CI secret、构建产物归档、发布门禁

## 9. 风险与依赖

主要风险：

- 当前规则历史包袱较重，首轮开启 R8 后可能暴露较多兼容问题
- 第三方 SDK 规则若来源不清晰，容易出现“为了尽快通过而重新全保留”
- Flutter/Dart 层接入混淆后，问题定位方式要同步切换到 symbols 回溯
- 敏感常量迁移可能依赖服务端或运维配合

主要依赖：

- QA 可提供 release 回归窗口
- 构建链允许保留 mapping 和 symbols
- 业务方可接受 debug/test 入口从 release 中下线
- 必要时服务端配合完成秘密收口

## 10. 验收口径

### 第一阶段验收

- release 已开启 R8
- Flutter Android 发布链已开启 Dart obfuscation
- mapping 与 symbols 可留存并可追踪
- 核心功能 smoke test 可通过

### 第二阶段验收

- 规则完成分层
- 无明显整包偷懒 keep
- release 中 debug/test 语义显著下降
- 仓库中的高风险明文常量明显减少

### 第三阶段验收

- 高价值模块逆向可读性明显下降
- 已建立逆向收益评估记录
- 混淆治理进入 CI 和发布门禁

## 11. 建议的下一步动作

建议紧接着做以下 4 件事：

1. 输出当前 `keep` 规则分类清单
2. 设计新的混淆规则目录结构
3. 改造 Android/Flutter 发布命令
4. 列出 release 中需要下线的 debug/test 入口清单

这 4 件事完成后，就可以开始真正进入第一阶段实施。
