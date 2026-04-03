# FJDynamics 混淆治理分析报告

## 1. 文档目的

本文基于《Android App 代码混淆治理方案》的要求、目标和原则，对 FJDynamics Flutter 跨端项目当前的混淆治理情况进行盘点和分析，并分别给出 Android、iOS 的治理方案、优化建议和三阶段排期计划。

项目范围：

- Flutter 跨端应用
- Android 原生宿主 + Flutter/Dart 业务代码
- iOS 原生宿主 + Flutter/Dart 业务代码

本文目标：

- 判断当前 release 产物是否真正具备有效混淆能力
- 识别 keep 规则、调试语义、敏感字符串和产物留存方面的主要问题
- 输出 Android 和 iOS 分平台治理方案
- 给出三阶段推进计划

## 2. 治理基准

依据治理文档，混淆治理的核心原则如下：

- 混淆不是安全边界，只能提升逆向成本
- 治理目标不是“越乱越好”，而是在不破坏业务的前提下降低语义残留
- 混淆治理必须工程化，不能停留在单一 `proguard-rules.pro` 配置层
- release 必须具备真实可验证的混淆状态、可追溯的符号产物、可解释的 keep 规则

按治理文档要求，项目应分三阶段推进：

- 第一阶段：建立基线
- 第二阶段：消减语义残留
- 第三阶段：增强逆向成本

## 3. 项目概况

项目为 Flutter 方案的跨端应用，包含：

- Flutter/Dart 业务代码
- Android 原生工程
- iOS 原生工程
- Flutter 与原生桥接代码，包括插件、MethodChannel、Pigeon、平台视图等

本次盘点涉及的关键文件包括：

- [android/app/build.gradle](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\android\app\build.gradle:106)
- [android/app/proguard-rules.pro](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\android\app\proguard-rules.pro:1)
- [ios/Runner.xcodeproj/project.pbxproj](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\ios\Runner.xcodeproj\project.pbxproj:888)
- [ios/Flutter/Generated.xcconfig](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\ios\Flutter\Generated.xcconfig:11)
- [ios/Flutter/flutter_export_environment.sh](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\ios\Flutter\flutter_export_environment.sh:9)
- [archive_app.sh](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\archive_app.sh:110)

## 4. 总体结论

当前项目整体混淆治理成熟度偏低，尚未达到“基础基线”。

核心结论如下：

- Android release 当前未真正启用 R8 混淆，混淆治理在配置层面没有生效
- Android keep 规则历史包袱较重，业务规则与第三方规则严重混杂
- Flutter Dart 层在 Android 和 iOS 发布链路中均未启用 `--obfuscate`
- iOS 虽然生成 dSYM，但 Dart 业务语义仍然大面积暴露
- 发布脚本没有建立 mapping、dSYM、Flutter split debug info 的统一留存机制
- release 中仍存在较多调试语义、日志语义和敏感字符串暴露面

结论判断：

- Android：未达到治理文档中的“基础基线”
- iOS：部分满足崩溃符号化要求，但未达到 Flutter 跨端场景下的混淆基线
- 跨端整体：需要先建立基线，再逐步推进语义收口和逆向成本增强

## 5. Android 混淆治理现状分析

### 5.1 release 混淆状态

在 [android/app/build.gradle](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\android\app\build.gradle:106) 中，`release` 配置如下：

```gradle
release {
    signingConfig signingConfigs.release
    minifyEnabled false
    shrinkResources false
    proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
}
```

分析结论：

- `release` 未开启 `minifyEnabled true`
- `release` 未开启 `shrinkResources true`
- `proguard-rules.pro` 虽被引用，但由于 R8 未生效，release 产物实际不具备有效混淆收益

治理结论：

- 不满足“release 必须开启 R8”的治理要求
- 不满足“产出 mapping 并留存”的治理要求

### 5.2 keep 规则现状

规则文件位于 [android/app/proguard-rules.pro](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\android\app\proguard-rules.pro:1)。

盘点结果：

- `-keep` 约 88 条
- `-keepclassmembers` 约 14 条
- `-keepclasseswithmembers` 约 2 条
- `-dontwarn` 约 6 条
- 涉及 `com.fjdynamics` 业务包保留约 42 处
- 涉及腾讯、华为、小米、魅族、OPPO、VIVO、Firebase、Umeng 等第三方保留规则较多

主要问题：

- 第三方 SDK 规则和业务规则混在同一个文件里
- 存在大量大范围保留，如 `-keep class xxx.** { *; }`
- 存在明显历史项目残留规则，包含与 ArkLink 当前项目不直接对应的旧业务包名
- 规则中同时存在：
  - `-dontshrink`
  - `-dontoptimize`
  - 大范围 `-keep`
  - 混淆字典配置
- 规则缺少“为什么要 keep”的归因说明

风险判断：

- 即使后续打开 `minifyEnabled true`，当前规则也会显著削弱混淆收益
- 历史残留规则会增加兼容性排查成本，阻碍后续治理

### 5.3 业务语义暴露情况

当前 Android/Flutter 代码结构保留较强业务语义，包含但不限于以下模块命名：

- `excavator`
- `fjmower`
- `atkit`
- `fjlr`
- `onboarding`
- `design`
- `rtk`
- `imu`

这些模块名、页面名、服务名、桥接名在未混淆情况下会直接暴露业务能力边界。

此外，当前代码中存在较多：

- `Logger`
- `Log`
- `debugPrint`
- `print`
- 环境常量
- URL 配置
- 平台桥接通道名

风险判断：

- 逆向者可以快速恢复核心业务结构
- 远程控制、设备管理、地图、蓝牙、RTK、引导流程等能力边界较清晰

### 5.4 发布产物与符号留存

当前 Android 发布脚本 [archive_app.sh](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\archive_app.sh:125) 使用：

```sh
flutter build apk --release \
--build-name=$appVersion \
--build-number $appBuildNumber
```

问题：

- 未启用 Flutter Dart 层 `--obfuscate`
- 未使用 `--split-debug-info`
- 未建立 mapping 归档动作
- 未建立版本号、commit、mapping 产物的关联关系

治理结论：

- Android 当前没有形成完整的“构建 - 混淆 - 产物留存 - 问题追溯”闭环

## 6. iOS 混淆治理现状分析

### 6.1 iOS 原生发布配置

在 [ios/Runner.xcodeproj/project.pbxproj](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\ios\Runner.xcodeproj\project.pbxproj:888) 与 [ios/Runner.xcodeproj/project.pbxproj](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\ios\Runner.xcodeproj\project.pbxproj:889) 中，Release/Profile 具备：

- `DEBUG_INFORMATION_FORMAT = dwarf-with-dsym`
- `COPY_PHASE_STRIP = NO`
- `ENABLE_BITCODE = NO`

分析结论：

- dSYM 可以生成，具备崩溃符号化基础
- 但未将“逆向治理”和“符号留存”统一纳入发布规范
- 没有看到专门的 iOS 原生代码混淆/符号收口治理策略

### 6.2 Flutter Dart 层混淆状态

在 [ios/Flutter/Generated.xcconfig](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\ios\Flutter\Generated.xcconfig:11) 中：

```text
DART_OBFUSCATION=false
```

在 [ios/Flutter/flutter_export_environment.sh](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\ios\Flutter\flutter_export_environment.sh:9) 中同样为：

```sh
export "DART_OBFUSCATION=false"
```

分析结论：

- iOS 当前未启用 Flutter Dart 层混淆
- Flutter 业务层类名、方法名、业务结构仍然具备较强可读性

### 6.3 iOS 发布脚本现状

当前 iOS 发布脚本 [archive_app.sh](D:\ProjectCode\Arklink-Gerrit\fjdrobot-arklink\archive_app.sh:110) 使用：

```sh
flutter build ipa --release \
--build-name $appVersion \
--build-number $appBuildNumber \
--export-options-plist="$curDir/ios/archiveConfig/ExportOptions_adhoc.plist"
```

问题：

- 未使用 `--obfuscate`
- 未使用 `--split-debug-info`
- 未建立 Flutter 符号文件归档机制
- 未建立 IPA、dSYM、Flutter split debug info 的统一版本关联

治理结论：

- iOS 当前仅满足“原生 dSYM 可生成”的基础崩溃排障要求
- 未满足 Flutter 跨端场景下的混淆治理基线

## 7. 主要问题清单

### 7.1 配置层问题

- Android release 未开启 `minifyEnabled true`
- Android release 未开启 `shrinkResources true`
- iOS/Android 发布链路均未启用 Flutter `--obfuscate`
- 发布链路未接入 `--split-debug-info`
- 未建立 mapping、dSYM、Flutter 符号产物统一留存机制

### 7.2 keep 规则问题

- Android keep 规则未分层
- 第三方规则与业务规则混放
- 业务 keep 范围过宽
- 存在明显历史项目遗留规则
- 缺少规则归因说明和责任归属

### 7.3 语义残留问题

- 包名、模块名、类名可读性过强
- 日志语义明显
- 调试语义暴露较多
- URL、环境域名、webhook、设备动作名等敏感字符串可见

### 7.4 工程化问题

- 缺少 release 混淆状态台账
- 缺少 keep 规则治理机制
- 缺少 CI 校验
- 缺少版本级符号产物留存标准

## 8. Android 治理方案

### 8.1 目标

Android 治理目标分为三层：

- 恢复真实有效的 R8 混淆能力
- 清理和收敛 keep 规则，降低语义残留
- 对高价值模块进一步增强逆向成本

### 8.2 基线方案

第一步先让 release 真正具备混淆能力：

- `release` 改为 `minifyEnabled true`
- 评估后开启 `shrinkResources true`
- 确认 AGP/R8 正常产出 mapping
- 发布链路归档 mapping
- 版本号、构建号、commit 与 mapping 做关联

建议输出标准：

- 每个 release 版本均有唯一 mapping 包
- mapping 归档路径可追溯
- CI 对 release 配置进行自动校验

### 8.3 keep 规则治理方案

建议拆分规则文件，而不是继续维持一个总文件：

- `proguard-third-party.pro`
- `proguard-flutter-bridge.pro`
- `proguard-business.pro`
- `proguard-temp-compat.pro`

规则要求：

- 每条业务 keep 必须标记原因
- 每条临时兜底规则必须有清理计划
- 第三方规则仅保留官方文档要求部分
- 删除历史无关项目的遗留规则

建议治理顺序：

1. 先识别第三方 SDK 官方要求规则
2. 再识别 Flutter/反射/JNI/Pigeon/序列化必须保留规则
3. 再收缩业务 keep
4. 最后删除历史遗留包名规则

### 8.4 语义收口方案

针对 Android 原生侧建议执行：

- 清理 release 中的 debug 日志与诊断入口
- 审查 `Logger`、`Log`、`printStackTrace` 是否在 release 保留
- 收敛高价值模块包名、类名可读性
- 评估核心模块启用：
  - `-repackageclasses`
  - `-flattenpackagehierarchy`

注意：

- 这类收口要先在高价值模块试点，不建议一开始全局启用
- 需要先完成 keep 规则梳理，否则风险较高

### 8.5 Android 增强方案

对高价值模块进一步增强逆向成本：

- 对远程控制、设备控制、账户、支付、算法、协议解析模块做重点治理
- 评估更强 R8 收口策略
- 必要时引入商业字符串加密工具
- 必要时引入商业加固方案

增强策略适用范围建议：

- 只针对高价值模块
- 不建议一上来全量启用商业加固

## 9. iOS 治理方案

### 9.1 目标

iOS 治理重点不是照搬 Android R8 模式，而是围绕 Flutter 项目特点建立以下能力：

- Flutter Dart 层真实混淆
- dSYM 和 Flutter 符号产物可留存、可追溯
- 清理调试语义和敏感字符串
- 对高价值原生桥接层和常量进一步收口

### 9.2 基线方案

发布链路统一接入 Flutter Dart 混淆：

- `flutter build ipa --release --obfuscate --split-debug-info=<dir>`
- `flutter build apk --release --obfuscate --split-debug-info=<dir>`

建议留存产物：

- IPA
- dSYM
- Flutter `split-debug-info` 目录
- 构建元信息

关联关系建议：

- 版本号
- build number
- git commit
- 构建时间
- 发布渠道

### 9.3 iOS 原生收口方案

建议在 iOS 原生侧补齐以下治理动作：

- 确认 Release/Profile 构建无调试开关残留
- 统一 dSYM 归档和上传策略
- 审查 Objective-C/Swift/Pigeon/插件层敏感常量
- 收敛桥接接口命名的业务可读性
- 对 release 中无必要的日志和调试语义进行裁剪

### 9.4 iOS 增强方案

针对高价值模块，建议：

- 重点治理 Flutter 与原生桥接层的敏感字符串
- 收敛高价值原生插件和通道名语义
- 必要时对特定字符串、配置常量采用商业加密方案
- 对逆向样本进行收益验证，确认治理效果

## 10. 跨端优化建议

### 10.1 发布流程统一化

建议统一改造发布脚本：

- Android 和 iOS 同时启用 Flutter `--obfuscate`
- Android 和 iOS 同时启用 `--split-debug-info`
- mapping、dSYM、split debug info 一并归档
- 归档规则统一进入 CI/CD 或发布平台

### 10.2 语义资产盘点

建议建立“敏感语义清单”，重点包括：

- 域名
- webhook
- access key
- 设备动作名
- 协议码
- 路由名
- 模块名
- 算法策略名
- 调试入口名

### 10.3 客户端职责收口

治理文档强调，混淆不能替代架构治理。

因此建议同步排查：

- 权限决策是否留在客户端
- 风控判断是否留在客户端
- 授权决策是否留在客户端
- 计费与策略逻辑是否留在客户端

这些问题应优先通过服务端收口解决，而不是寄希望于更强混淆。

## 11. 三阶段排期计划

### 11.1 第一阶段：建立基线

建议周期：2 周

阶段目标：

- 建立 Android 和 iOS release 混淆基线
- 建立符号产物留存机制
- 建立 keep 规则盘点台账

阶段动作：

- 清点所有 release 版本的混淆状态
- 清点全部 keep 规则
- 区分业务代码和第三方代码保留规则
- 确保 mapping 产物留存
- 确保 iOS dSYM 产物留存
- 接入 Flutter `--obfuscate --split-debug-info` 的构建试跑
- 建立版本号、构建号、commit 与符号产物的映射关系

阶段交付物：

- Android 混淆状态清单
- iOS 混淆状态清单
- keep 规则盘点表
- 符号产物归档规范
- 发布链路改造方案

阶段验收标准：

- Android release 明确可验证是否开启 R8
- iOS release 明确可验证是否开启 Dart obfuscation
- mapping/dSYM/split debug info 均可追溯

### 11.2 第二阶段：消减语义残留

建议周期：3 到 4 周

阶段目标：

- 收敛业务结构语义
- 清理不必要 keep
- 降低 release 产物中的调试与敏感语义暴露

阶段动作：

- 清理大范围 keep
- 收敛核心模块类名和包名可读性
- 排查 release 中的调试语义
- 清理敏感字符串
- 删除历史项目残留的 keep 规则
- 拆分第三方规则、业务规则、临时兼容规则

阶段交付物：

- 新版分层规则文件
- 业务 keep 归因台账
- 语义残留治理清单
- 调试语义清理清单

阶段验收标准：

- 不再存在明显的大范围懒惰型 keep
- 高价值模块可读性显著降低
- release 产物中调试语义明显减少

### 11.3 第三阶段：增强逆向成本

建议周期：4 到 6 周

阶段目标：

- 针对高价值模块提升逆向门槛
- 建立治理效果验证机制

阶段动作：

- 对高价值模块评估更强 R8 策略
- 必要时引入商业字符串加密和加固
- 对关键路径做逆向收益验证
- 建立治理复盘与持续审查机制

阶段交付物：

- 高价值模块增强治理方案
- 商业方案评估报告
- 逆向收益验证报告
- 持续治理机制文档

阶段验收标准：

- 高价值模块逆向收益显著下降
- 团队具备持续审查 keep 规则和符号产物的机制
- 混淆治理纳入发布门禁

## 12. 优先级建议

建议按以下优先级执行：

- P0：Android release 真正启用 R8；iOS/Android 发布接入 Flutter `--obfuscate --split-debug-info`
- P0：建立 mapping、dSYM、split debug info 留存机制
- P1：拆分 keep 规则，移除历史遗留规则
- P1：清理 release 中的调试语义和敏感字符串
- P2：对高价值模块做更强逆向成本增强
- P2：评估商业字符串加密和加固方案

## 13. 最终判断

FJDynamics 当前的混淆治理状态，核心问题不是“混淆强度不够”，而是“基础链路还没有真正建立起来”。

因此治理建议不是直接追求更强加固，而是先完成以下三个基础动作：

- 让 Android release 真正开启 R8
- 让 Flutter Dart 层在 Android/iOS 发布链路中真正开启 obfuscation
- 让 mapping、dSYM、split debug info 成为标准发布产物

在基线建立之后，再推进规则收缩、语义清理和高价值模块增强，这样治理成本最低，收益也最稳定。
