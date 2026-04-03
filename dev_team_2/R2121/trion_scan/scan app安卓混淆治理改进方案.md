# Android 混淆治理改进方案

## 背景与现状

当前项目的 Android 发布链路已经具备基础的原生构建配置和少量 `ProGuard` 规则，但尚未形成完整、可落地、可回溯的混淆治理体系。结合当前仓库配置，现状如下：

1. `android/app/build.gradle` 中的 `release` 构建当前未开启 `minifyEnabled` 和 `shrinkResources`，即正式包并未真正启用 Android 原生层的代码压缩、混淆和资源收缩。
2. `android/app/proguard-rules.pro` 已存在，但规则数量较少，主要集中在个别第三方库和通用控件场景，尚不足以覆盖当前工程中的 JNI、Flutter 手动注册插件、Pigeon 通道、Gson 反射序列化和其他第三方 SDK 风险点。
3. `scripts/archive_android.sh` 作为当前 `scripts/` 目录下唯一的 Android 发布脚本，在 release 打包时尚未接入 Flutter Dart 层的 `--obfuscate` 和 `--split-debug-info`，因此 Dart 层也没有进入正式的混淆治理。
4. 仓库当前没有统一的 `mapping.txt`、Dart symbols 和构建元信息归档规范，发布完成后缺少稳定的反混淆材料留存机制。
5. 本方案明确仅覆盖 `scripts/` 目录下的 Android 发布脚本，当前目标脚本为 `scripts/archive_android.sh`，不讨论根目录下的 `build_app.sh`、`build_google_app.sh`。

## 当前问题与风险

基于上述现状，当前 Android 发布链路主要存在以下问题与风险：

1. 正式包未开启原生混淆，Java/Kotlin 层的类名、方法名和部分实现细节暴露在产物中，代码保护强度不足。
2. 正式包未开启 Dart 层混淆，Flutter 业务逻辑在发布产物中缺少进一步保护。
3. 即使后续直接开启 `R8`，现有规则也较难稳定支撑当前工程复杂度，容易在 JNI 调用、插件注册、Pigeon 通信、Gson 反射等位置引入运行时故障。
4. 发布产物缺少配套的反混淆材料归档，一旦线上出现混淆堆栈，将难以及时、准确地定位问题。
5. 当前发布成功的判定过于宽松，更接近“包文件已生成”，而不是“包和回溯材料已齐备”，不利于后续治理闭环。

## 治理目标

本次治理的目标不是立即改造代码，而是先明确 Android 混淆治理的正式方案，并以 `scripts/archive_android.sh` 为唯一治理入口建立清晰的实施方向。目标如下：

1. 在 Android release 构建中启用原生层混淆、压缩与资源收缩。
2. 在 Android release 构建中接入 Flutter Dart 层混淆和符号拆分。
3. 建立与 release 构建强绑定的 `mapping.txt`、Dart symbols 和构建元信息归档规范。
4. 将 Android 发布成功的定义升级为“安装包与反混淆材料齐全”。
5. 将 Android 发布链路收敛到 `scripts/archive_android.sh`，避免多脚本并行演化导致治理失焦。

## 治理方案

### 1. 原生层开启 R8 与资源收缩

在 `android/app/build.gradle` 的 `release` 构建类型中执行如下治理：

1. 开启 `minifyEnabled true`。
2. 开启 `shrinkResources true`。
3. 显式配置 `proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'`。
4. `debug` 构建继续保持不混淆，以避免影响日常开发和联调效率。

这样可以确保 Android 原生层的混淆治理仅作用于正式发布链路，不干扰开发态行为。

### 2. 重构 `proguard-rules.pro`

`android/app/proguard-rules.pro` 需要从“零散规则文件”升级为“面向当前项目的正式治理规则集”。重构方向如下：

1. 按类别整理规则，避免规则来源不明、作用范围模糊。建议至少划分为：
   - Manifest 入口类
   - Flutter 手动注册插件
   - JNI 桥接类
   - Pigeon / MethodChannel / EventChannel 相关类
   - Gson 反射序列化相关模型
   - 第三方 SDK
   - 通用控件或框架兼容规则
2. 针对 Manifest 明确引用的类保留必要规则，确保应用入口和 Provider 不因混淆出错。
3. 针对 `configureFlutterEngine()` 中手动注册的插件类保留必要规则，避免注册失败。
4. 针对声明 `native` 方法的 Java 类保留类名及必要签名，避免 JNI 绑定因重命名失效。
5. 针对通过 `Gson` 进行反射序列化的项目内模型和关键字段补充精确规则，避免序列化失败。
6. 保留当前确有依据的第三方库规则，逐步清理过宽、缺乏上下文说明的 `keep` 和 `dontwarn`。

治理原则应优先采用精确保留，而不是直接用大范围 `keep` 覆盖整包，以免削弱混淆收益。

### 3. 仅在 `scripts/archive_android.sh` 接入 Dart 混淆

本次方案明确只围绕 `scripts/archive_android.sh` 这一条发布链路展开。对于该脚本中的 release 打包命令，应统一接入：

1. `--obfuscate`
2. `--split-debug-info=<固定目录>`

适用范围包括：

1. `apk` 形式的 release 打包
2. `aab` 形式的 release 打包

本方案不讨论、也不治理根目录的 `build_app.sh` 和 `build_google_app.sh`，避免发布策略再次分叉。

### 4. 建立统一的 release 产物归档规范

建议为 Android release 构建建立统一的归档目录，示例结构如下：

```text
build/release-artifacts/android/<flavor>/<version>-<build>/
```

每次 release 构建至少归档以下内容：

1. 安装包产物
   - APK 或 AAB
2. 原生层反混淆文件
   - `mapping.txt`
3. Dart 层反混淆材料
   - `split-debug-info` 输出目录
4. 构建元信息文件
   - `build-metadata.json`

`build-metadata.json` 建议至少记录以下信息：

1. `flavor`
2. `env`
3. `version`
4. `buildNumber`
5. 构建时间
6. 对应产物路径
7. 对应 `mapping.txt` 路径
8. 对应 Dart symbols 路径
9. 可选的 git commit 信息

该归档目录的目标是建立“一个 release 版本，一套完整回溯材料”的对应关系。

### 5. 将 `scripts/archive_android.sh` 定义为唯一受治理的 Android 发布入口

本方案建议将 `scripts/archive_android.sh` 明确为唯一受治理的 Android 发布脚本，并作为后续发包的标准入口。治理完成后，该脚本应具备以下能力：

1. 统一承担 release APK 与 AAB 的正式构建。
2. 统一接入原生与 Dart 层混淆参数。
3. 统一收集并归档 `mapping.txt`、Dart symbols 和构建元数据。
4. 统一执行构建成功判定与产物完整性校验。

这样可以避免团队在多个脚本中重复实现发布逻辑，降低后续维护与排障成本。

### 6. 升级构建成功的判定标准

治理完成后，Android 发布成功不应再只以“包文件存在”为准，而应升级为“包与反混淆材料齐全才算成功”。建议 `scripts/archive_android.sh` 在 release 成功判定时至少校验：

1. 安装包存在
2. `mapping.txt` 存在
3. Dart `split-debug-info` 目录存在
4. `build-metadata.json` 存在

只有上述内容全部齐备，才应进入后续上传、通知或产物交付环节。

## 分阶段落地计划

为了降低风险，建议按以下阶段推进：

### 第 1 阶段：`china + apk + release`

目标是先在风险相对可控的路径上打通完整链路，内容包括：

1. 在 release 中开启原生 `R8` 和资源收缩。
2. 重构 `proguard-rules.pro` 的基础规则。
3. 在 `scripts/archive_android.sh` 中为 `china` flavor 的 `apk` release 接入 Dart 混淆和 symbols 输出。
4. 完成 `mapping.txt`、Dart symbols 和 `build-metadata.json` 的归档。
5. 通过安装与核心功能冒烟验证稳定性。

### 第 2 阶段：`google + aab + release`

在第 1 阶段稳定后，扩展到更接近生产发布形态的 `google + aab + release`。阶段重点包括：

1. 验证 `aab` 构建下的混淆与归档逻辑。
2. 补齐 `google` flavor 下可能出现的差异化规则问题。
3. 复核 AAB 产物、`mapping.txt`、Dart symbols 与 metadata 的完整性。

### 第 3 阶段：团队 Android 发布入口收敛到 `scripts/archive_android.sh`

在脚本能力成熟后，团队 Android 发布流程应收敛到 `scripts/archive_android.sh`，形成统一约束：

1. Android release 发包统一从该脚本入口发起。
2. Android release 成功必须同时具备安装包和反混淆材料。
3. 不再依赖其他脚本承担 Android 正式发布治理职责。

## 验证与验收标准

本方案后续实施时，建议按以下标准验收：

### 1. 构建验证

1. 通过 `scripts/archive_android.sh` 能成功构建 `china` flavor 的 release APK。
2. 通过同一脚本能成功构建 `google` flavor 的 release AAB。
3. 构建结束后，归档目录中存在安装包、`mapping.txt`、Dart symbols 和 `build-metadata.json`。
4. `debug` 构建行为保持不变。

### 2. 功能冒烟验证

至少验证以下关键链路：

1. App 冷启动
2. 原生库加载
3. Flutter 与原生 MethodChannel / EventChannel / Pigeon 通信
4. 点云或扫描相关页面进入
5. 导出、分享、下载等典型原生交互链路
6. 至少一条涉及 `Gson` 反射序列化的功能路径

### 3. 反混淆回溯验证

1. 使用对应 release 版本的 `mapping.txt` 能对 Java / Kotlin 混淆堆栈进行 retrace。
2. 使用对应 release 版本的 Dart symbols 能对 Flutter 混淆堆栈执行 `flutter symbolize`。
3. metadata 中记录的信息与实际构建产物一一对应。

### 4. 发布脚本验收

1. `scripts/archive_android.sh` 的成功判定已升级为“安装包与反混淆材料齐全”。
2. `inner` 与 `production` 的差异仅体现在上传与通知，不影响混淆治理和产物归档的一致性。

## 范围与假设

本方案的适用范围和前提假设如下：

1. 当前需求是先沉淀 Android 混淆治理方案文档，不执行代码改造。
2. 本方案只覆盖 `scripts/` 目录下的 Android 发布脚本，当前目标脚本为 `scripts/archive_android.sh`。
3. 本方案明确不讨论根目录的 `build_app.sh` 和 `build_google_app.sh`。
4. 本方案仅对 release 发布链路提出治理要求，`debug` 不纳入混淆改造范围。
5. 本方案优先关注仓库内发布链路与反混淆材料治理，不在本轮中展开外部崩溃平台上传能力设计。

