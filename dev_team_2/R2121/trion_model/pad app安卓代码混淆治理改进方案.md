# 安卓代码混淆治理改进方案

- [背景与目标](#背景与目标)
- [当前现状审计](#当前现状审计)
- [关键风险与阻塞项](#关键风险与阻塞项)
- [治理原则](#治理原则)
- [分阶段治理计划](#分阶段治理计划)
- [优先级建议](#优先级建议)
- [验收标准](#验收标准)
- [结论](#结论)

## 背景与目标

当前项目是一个 Flutter + Android 原生混合工程，Android 侧至少包含以下三个模块：

1. `app`：主应用模块，同时承载 Flutter 容器与部分原生能力。
2. `arashivision`：Dynamic Feature 模块，承载按需下载的全景相关能力。
3. `modellib`：Android Library 模块，承载大量点云渲染、建图、JNI 与 Native 能力。

本方案的目标不是立即打开混淆开关，而是基于当前仓库实际情况，输出一份可安全落地的代码混淆治理计划，先补齐治理资产与发布闭环，再分阶段推进 `release` 混淆启用，避免一次性开启后引入反射失效、JNI 绑定失效、JSON 映射异常以及线上不可回溯等问题。

## 当前现状审计

### 1. 三个 Android 模块尚未真正启用混淆

当前仓库中，`app`、`arashivision`、`modellib` 三个模块的 `debug` 与 `release` 构建类型均未启用代码混淆与资源压缩：

- `android/app/build.gradle`
  - `release`: `minifyEnabled false`、`shrinkResources false`
  - `debug`: `minifyEnabled false`、`shrinkResources false`
- `android/arashivision/build.gradle`
  - `release`: `minifyEnabled false`、`shrinkResources false`
  - `debug`: `minifyEnabled false`、`shrinkResources false`
- `android/modellib/build.gradle`
  - `release`: `minifyEnabled false`、`shrinkResources false`
  - `debug`: `minifyEnabled false`、`shrinkResources false`

这说明项目当前并不是“混淆规则不够完善”的状态，而是整体仍处于“规则入口已预留，但尚未正式启用”的阶段。

### 2. 混淆规则文件基础薄弱

当前已存在的规则文件中，`android/app/proguard-rules.pro` 与 `android/modellib/proguard-rules.pro` 基本仍是 Android 默认模板内容，尚未沉淀项目级 keep 策略，也没有围绕反射、Pigeon、Gson、JNI、动态特性模块建立专项规则。

此外：

- `android/modellib/consumer-rules.pro` 当前为空文件。
- `android/arashivision/build.gradle` 中声明了 `consumerProguardFiles "consumer-rules.pro"`，但模块目录下未看到对应的 `consumer-rules.pro` 文件。

这说明当前模块级混淆治理资产并不完整，后续即使打开混淆，也缺乏足够的模块边界保护能力。

### 3. Flutter / Dart 构建侧未发现混淆配置

从当前仓库可见内容中，未发现 Flutter Android 发布构建中使用 `--obfuscate` 或 `--split-debug-info` 的相关配置，也未看到 Flutter 层的符号归档约束。

因此当前只能将 Dart 侧视为未启用混淆。即便未来仅开启 Android 原生侧 R8，Flutter 主体业务代码仍然缺少配套的混淆治理。

### 4. 发布侧排障闭环尚未建立

当前仓库内未见 release mapping、native symbol、Flutter split debug info 的归档与版本映射流程。同时 `android/app/build.gradle` 的 `release` 还配置了：

```gradle
ndk {
    debugSymbolLevel 'none'
}
```

这意味着一旦后续在 release 中启用混淆，若没有同步建立符号管理与崩溃还原链路，线上排障成本会明显升高。

## 关键风险与阻塞项

### 1. Dynamic Feature 反射调用风险

当前 `app` 侧通过反射方式访问 `arashivision` 模块入口：

- `DynamicFeatureHelper` 中使用 `Class.forName(...)`
- 通过 `getMethod(...)` 与 `invoke(...)` 调用 `ArashivisionModule.ensureSdkInited(Context)`

而项目内的 `android/DYNAMIC_FEATURE_BUILD.md` 也已经明确写明：如果 base 开启混淆，需要在 `proguard-rules.pro` 中保留被反射调用的入口类及接口。

因此这里是典型的高风险点：

- 一旦 `ArashivisionModule` 的类名被重命名，`Class.forName` 会直接失败。
- 一旦被反射调用的方法名或签名被改变，动态模块初始化链路会直接失效。
- 该类问题上线后通常表现为功能静默失效，不一定能快速暴露在编译期。

### 2. Gson 参数映射风险

当前原生层大量采用以下模式处理 Flutter 传参：

```java
Gson gson = new Gson();
String json = gson.toJson(arguments);
FJDProjectModel projModel = gson.fromJson(json, FJDProjectModel.class);
```

类似模式在多个 Handler 中存在，且对应 Bean 大量位于 `android/app/src/main/java/com/fjdynamics/trionmodel/bean` 包下。当前这些 Bean 普遍未使用 `@SerializedName` 或 `@Keep`，字段名主要依赖 Java 原始命名参与序列化与反序列化。

因此：

- 若字段名被混淆，JSON key 与 Java 字段名将不再稳定对应。
- 运行时可能出现字段丢失、默认值错误、复杂对象解析不完整等问题。
- 该类问题影响面通常较广，且会集中出现在核心业务参数传递链路中。

### 3. JNI 静态绑定风险

`modellib` 是当前最敏感的模块。仓库中可以看到大量 native 方法采用静态 JNI 命名绑定，例如：

- `Java_com_fjdynamics_trionmodel_FJDSlamMapping_startNewSlamMapping`
- `Java_com_fjdynamics_trionmodel_space_SpaceView_nativeCreateSpaceView`

这类绑定方式依赖 Java 包名、类名、方法名保持稳定。如果相关 Java 类或方法在混淆后被改名，会直接造成 JNI 找不到符号，导致 native 调用失败甚至功能不可用。

这意味着：

- `modellib` 当前不适合直接做激进混淆。
- 至少在第一轮 release 混淆治理中，需要将含 native 方法、且参与静态 JNI 绑定的类作为重点 keep 对象。
- 如果未来希望进一步提升 `modellib` 的真实混淆率，需要评估将部分 JNI 绑定逐步改造为 `RegisterNatives` 的可行性。

### 4. 可观测性与可回溯性风险

在当前缺少 mapping、native symbol、Flutter split debug info 的统一归档流程时，直接推进 release 混淆上线存在明显风险：

- Java / Kotlin 混淆后的堆栈无法稳定还原。
- Native 崩溃缺乏符号文件支撑时难以定位。
- Flutter 业务堆栈若后续启用 Dart 混淆，也缺少标准的还原基础。

因此，在建立发布治理闭环之前，不应直接推进正式混淆上线。

## 治理原则

后续治理建议遵循以下原则：

1. 先补齐治理资产，再开启 release 混淆。
2. 先保证稳定性和可回溯性，再追求混淆强度和压缩收益。
3. `app`、`arashivision`、`modellib` 三个模块分层治理，不采用一刀切策略。
4. 短期以“保守启用、重点 keep”为主，中长期再逐步收敛 keep 范围。
5. 所有混淆上线动作都必须与回归验证、符号归档、崩溃还原流程同步推进。

## 分阶段治理计划

### 阶段一：补齐治理资产

#### 目标

让当前工程具备“可以安全尝试 release 混淆”的基础能力，而不是直接修改构建开关。

#### 动作

1. 梳理 `app`、`arashivision`、`modellib` 三个模块的混淆规则职责边界。
2. 为 `arashivision` 新增 `consumer-rules.pro`，补齐模块级治理资产。
3. 梳理并补齐三类基础 keep：
   - 动态特性反射入口
   - Gson Bean 与关键字段
   - 含 native 方法、且参与静态 JNI 绑定的类
4. 将基础 keep 规则按模块归档，避免全部堆积到 `app` 的单一规则文件中。
5. 明确哪些规则属于短期保守保护，哪些规则是长期必须保留的结构性规则。

#### 交付物

- 模块规则文件齐备。
- 首版 keep 基线完成。
- 工程具备 release 混淆试构建的前置条件。

### 阶段二：保守启用 release 混淆

#### 目标

在可控风险下，验证当前工程能够产出启用混淆的 release 包，并保证核心业务链路稳定。

#### 动作

1. 仅对 `release` 打开 `minifyEnabled true`。
2. 将资源压缩与代码混淆一并纳入 release 验证，统一评估对产物体积、功能稳定性和构建可用性的影响。
3. `app` 与 `arashivision` 按“保守 keep”策略启用混淆。
4. `modellib` 采用更保守策略，不在第一轮追求深度改名，优先保证 JNI、Native 与核心渲染链路稳定。
5. 建立一轮完整的混淆回归测试清单，覆盖反射、JNI、JSON、Pigeon、点云渲染与动态模块下载等关键路径。

#### 交付物

- 能够产出可安装的 release 包。
- 关键业务链路回归通过。
- 无新增反射 / JNI / JSON 相关崩溃或静默失效问题。

### 阶段三：精细化收敛

#### 目标

在 release 混淆稳定运行后，逐步减少保守 keep 的覆盖范围，提升真实混淆率与规则可维护性。

#### 动作

1. 将关键 Gson Bean 逐步改造为注解化或规则显式化治理，减少对整包 keep 的依赖。
2. 逐步收敛阶段二中为了稳定性而放大的 keep 范围。
3. 识别“历史兼容型 keep”与“长期结构型 keep”，为后续规则清理提供依据。
4. 评估 `modellib` 是否需要逐步将部分 JNI 静态绑定改造为 `RegisterNatives`，为后续混淆收敛创造条件。

#### 交付物

- keep 范围缩小。
- 规则来源更清晰。
- 能区分哪些 keep 属于历史兼容，哪些属于长期保留。

### 阶段四：发布治理闭环

#### 目标

让混淆后的 release 产物具备持续发布、持续排障和持续维护能力。

#### 动作

1. 将 release 构建统一纳入以下产物归档：
   - `mapping.txt`
   - native symbol
   - Flutter `split-debug-info`
2. 建立版本号与上述符号文件之间的固定映射关系。
3. 明确线上崩溃的还原流程，包括 Java / Kotlin、Native、Flutter 三类问题的还原入口与归档位置。
4. 将符号管理要求纳入发布流程，避免出现“构建成功但不可回溯”的版本。

#### 交付物

- 每个发布版本都有完整符号归档。
- 崩溃具备可回溯能力。
- 混淆上线后具备长期可维护性。

## 优先级建议

建议按如下优先级推进：

- `P0`：动态特性反射 keep、JNI keep、规则文件补齐
- `P1`：Gson Bean 治理、release 构建归档链路
- `P2`：`modellib` 的 JNI 动态注册改造评估

推荐顺序：

1. 先完成规则治理与治理资产补齐。
2. 再灰度启用 release 混淆。
3. 最后做混淆强度优化与规则收敛。

## 验收标准

治理推进到可上线阶段后，至少应满足以下标准：

1. release 构建成功，且混淆启用后应用可正常安装运行。
2. 动态特性模块下载、安装、反射初始化链路正常。
3. 点云、建图、导出、全景相关核心能力回归通过。
4. Flutter 与原生通信链路正常。
5. mapping / symbol / split debug info 能按版本准确定位。
6. 研发团队能够基于归档产物完成线上崩溃还原。

## 结论

基于当前仓库现状，项目并不适合直接一键开启混淆。更合理的路径是先补齐规则资产、反射与 JNI 风险保护、发布符号归档能力，再按治理步骤分阶段推进 `release` 混淆启用。
