# FJDynamics 混淆治理分析报告

## 一、现状总结

### Android

| 检查项 | 现状 | 风险等级 |
|--------|------|----------|
| minifyEnabled | false — 混淆完全关闭 | 🔴 高 |
| shrinkResources | false | 🟡 中 |
| proguard-rules.pro | 存在，404行，但未生效 | 🟡 中 |
| mapping 文件产出 | 未配置留存路径 | 🟡 中 |
| Flutter --obfuscate | 未使用 | 🔴 高 |
| --split-debug-info | 未使用 | 🔴 高 |
| CI/CD 门禁 | 无 | 🔴 高 |

**根本问题**：build.gradle:106 注释写明「为了确保第三方库反射不出bug（如ssh2）」而关闭了混淆。这意味着 proguard-rules.pro 里 400 行规则全部形同虚设，release 包是完全未混淆的明文产物。

**proguard-rules.pro 本身的问题（即使开启也存在）**：

- proguard-rules.pro:29 — `-dontshrink`，主动禁用了 shrink，与治理目标相悖
- proguard-rules.pro:31 — `-dontoptimize`，主动禁用优化
- 大量整包 keep，例如：
  - `com.fjdynamics.commonlibrary.** { *; }` (L248)
  - `com.fjdynamics.husbandrysaas.bean** { *; }` (L285)
  - `retrofit2.** { *; }` (L251)、`rx.** { *; }` (L254) — 第三方库整包保留
  - `com.fjdynamics.smartcollargps.modul.**.bean.** {*;}` 多个业务模块整包 bean 保留 (L291-L299)
- `-repackageclasses` 和 `-flattenpackagehierarchy` 被注释掉，包结构完全暴露
- proguard-rules.pro:24 — `-ignorewarnings`，掩盖了潜在配置问题
- 规则来自多个历史项目（husbandrysaas、smartcollargps、cowcollar、cattlemanagement），明显是历史遗留堆积，无分层治理

### iOS / Flutter Dart 层

| 检查项 | 现状 | 风险等级 |
|--------|------|----------|
| DART_OBFUSCATION | false (Generated.xcconfig:11) | 🔴 高 |
| flutter build ipa --obfuscate | 未使用 (archive_app.sh:110) | 🔴 高 |
| --split-debug-info | 未使用 | 🔴 高 |
| stripSwiftSymbols | true (ExportOptions_adhoc.plist:11) | ✅ 已配置 |
| TREE_SHAKE_ICONS | false，图标未裁剪 | 🟡 低 |

Flutter 的 Dart 代码编译为 AOT 产物，默认不混淆符号名。不加 `--obfuscate` 的情况下，反编译 snapshot 可以恢复大量类名、方法名、字符串常量。

---

## 二、核心风险点

1. **Android release 包完全未混淆**：反编译后业务结构、类名、包名、协议字符串全部可读
2. **Dart 层未混淆**：iOS 和 Android 的 Flutter 业务逻辑符号名均暴露
3. **proguard-rules.pro 是历史堆积**：多个已废弃项目的规则混在一起，无人维护，无分层
4. **包名直接暴露业务语义**：com.fjdynamics.smartcollargps、com.fjdynamics.cow.cowcollar、com.fjdynamics.cattlemanagement 等核心业务模块名清晰可见
5. **无 CI 门禁**：没有任何机制保证 release 构建的混淆状态

---

## 三、改善方案

### Android 方案

#### 第一步：解决 minifyEnabled 关闭的根本原因

关闭混淆的原因是 ssh2（jsch）反射问题。正确做法是**针对性 keep**，而不是全局关闭：

```proguard
# jsch / ssh2 反射保留
-keep class com.jcraft.jsch.** { *; }
-keep class com.github.mwiede.jsch.** { *; }
```

然后开启混淆：

```gradle
// build.gradle
release {
    minifyEnabled true
    shrinkResources true
    proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
}
```

#### 第二步：清理 proguard-rules.pro

移除以下问题规则：

```proguard
# 删除这两行 — 主动禁用 shrink 和 optimize 与治理目标相悖
-dontshrink
-dontoptimize
```

将整包 keep 收窄为精确 keep，例如：

```proguard
# 改前（过宽）
-keep class com.fjdynamics.commonlibrary.** { *; }

# 改后（只保留序列化/反射必要的类）
-keep class com.fjdynamics.commonlibrary.bean.** { *; }
-keep class com.fjdynamics.commonlibrary.net.response.** { *; }
```

删除已废弃项目的规则（husbandrysaas、smartcollargps、cowcollar、cattlemanagement 相关规则确认无用后清除）。

#### 第三步：启用包结构混淆

```proguard
# 取消注释，将所有重命名类打包到根包
-repackageclasses ''
```

#### 第四步：规则分层

将单一 proguard-rules.pro 拆分为：

| 文件路径 | 用途 |
|----------|------|
| android/app/proguard-rules.pro | 主入口，只做 include |
| android/proguard/rules-android.pro | Android 框架必要 keep |
| android/proguard/rules-push.pro | 推送 SDK（腾讯/华为/小米/OPPO/VIVO） |
| android/proguard/rules-thirdparty.pro | 其他第三方库 |
| android/proguard/rules-business.pro | 业务代码 keep（反射/序列化必要） |
| android/proguard/rules-temp.pro | 临时兜底规则（必须标注负责人和清理日期） |

### iOS / Flutter Dart 方案

在 archive_app.sh 的构建命令中加入混淆参数：

```bash
# 打包iOS — 加入 Dart 混淆
flutter build ipa --release \
  --build-name $appVersion \
  --build-number $appBuildNumber \
  --obfuscate \
  --split-debug-info=build/debug-info/ios \
  --export-options-plist="$curDir/ios/archiveConfig/ExportOptions_adhoc.plist"

# 打包安卓 — 加入 Dart 混淆
flutter build apk --release \
  --build-name=$appVersion \
  --build-number $appBuildNumber \
  --obfuscate \
  --split-debug-info=build/debug-info/android
```

> **注意**：`--split-debug-info` 产出的符号文件需要妥善保存，用于线上 crash 还原。建议上传到内部存储或与 mapping 文件一起归档。

---

## 四、排期计划

### 第一阶段：建立基线（1~2 周）

| 任务 | 负责人 | 产出 |
|------|--------|------|
| 确认 jsch 反射问题的精确 keep 规则，验证开启 minifyEnabled 后构建通过 | Android 开发 | 可用的 keep 规则 |
| 清理 proguard-rules.pro 中废弃项目规则（husbandrysaas 等） | Android 开发 | 精简后的规则文件 |
| 删除 -dontshrink / -dontoptimize | Android 开发 | — |
| archive_app.sh 加入 --obfuscate --split-debug-info | Flutter 开发 | 混淆后的 ipa/apk |
| 确认 debug-info 符号文件归档位置 | 团队 | 归档方案 |

### 第二阶段：削减语义残留（2~4 周）

| 任务 | 负责人 | 产出 |
|------|--------|------|
| 将整包 keep 收窄为精确 keep | Android 开发 | 更新后的规则 |
| 启用 -repackageclasses '' | Android 开发 | 包结构混淆 |
| 规则按模块拆分为多文件分层管理 | Android 开发 | 分层规则文件 |
| 反编译 release 包验证混淆效果 | 安全/QA | 验收报告 |
| 排查 release 包中是否有 debug/test 语义残留 | 开发/QA | 排查结论 |

### 第三阶段：工程化与增强（1~2 个月）

| 任务 | 负责人 | 产出 |
|------|--------|------|
| 在 CI 中加入 release 混淆状态校验（检查 minifyEnabled、--obfuscate） | DevOps | CI 门禁 |
| mapping 文件和 debug-info 自动归档到构建产物 | DevOps | 自动归档 |
| 建立发布前自查清单（对照治理方案文档） | 团队 | checklist |
| 评估敏感字符串（域名、协议码、设备动作名）的治理方案 | 安全/开发 | 治理方案 |

---

## 五、验收标准对照

| 等级 | 标准 | 当前状态 |
|------|------|----------|
| 合格 | release 开启 R8 + Dart 混淆，规则有分层，mapping/debug-info 可留存 | ❌ 未达到 |
| 良好 | 高价值模块类结构语义下降，反编译无法快速看出业务骨架 | ❌ 未达到 |
| 优秀 | 混淆治理纳入 CI 门禁，定期复盘 keep 规则 | ❌ 未达到 |

**当前评级：不合格。**

两端（Android R8 + Flutter Dart）混淆均未开启，是最高优先级问题，应在第一阶段内解决。
