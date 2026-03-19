# HandGIS Android 混淆治理分析

基于 `E:/skills/code-obfuscation-governance-plan-android.md` 对当前项目进行分析。

分析时间：2026-03-18  
项目路径：`E:/code/HandGIS/dev_2.1.8/handgis`

## 1. 结论摘要

当前项目不是“没有开启混淆”，而是“主包 `app` 已开启 R8，但被大量宽泛 `keep` 规则、明显业务语义残留、调试/测试语义暴露和敏感字符串明文保留，显著削弱了混淆收益”。

按治理方案的分级判断：

- 基础基线：部分达标
- 生产基线：未达标
- 增强基线：基本未开始

## 2. 项目构建现状

### 2.1 当前参与构建的模块

`settings.gradle` 当前包含：

- `:app`
- `:ReceiverParseData`
- `:special_constant`

以下模块虽然在仓库中存在，但当前未纳入构建：

- `:module_mxdraw`

证据：

- [settings.gradle](/E:/code/HandGIS/dev_2.1.8/handgis/settings.gradle#L1)

### 2.2 app 模块 release 已开启混淆

`app` 的 `release` 已开启 `minifyEnabled true`，说明主包已启用 R8：

- [app/build.gradle](/E:/code/HandGIS/dev_2.1.8/handgis/app/build.gradle#L168)

关键配置：

- `release` 开启 `minifyEnabled true`
- 使用默认 `proguard-android-optimize.txt`
- 追加 `proguard-rules.pro`

### 2.3 本地 library module 的 release 未开启混淆

当前纳入构建的两个本地 library module 中：

- `ReceiverParseData` 的 `release` 为 `minifyEnabled false`
- `special_constant` 的 `release` 为 `minifyEnabled false`

证据：

- [ReceiverParseData/build.gradle](/E:/code/HandGIS/dev_2.1.8/handgis/ReceiverParseData/build.gradle#L27)
- [special_constant/build.gradle](/E:/code/HandGIS/dev_2.1.8/handgis/special_constant/build.gradle#L18)

说明：

- 如果这些模块以 module 形式参与最终 release 构建，则按治理方案口径，治理范围仍不完整。
- 当前 `app` 中大量依赖通过 `libs/*.aar` 和 `libs/*.jar` 引入，本地 module 与最终产物的真实作用边界需要继续按发布链路再确认。

## 3. 按治理维度分析

### 3.1 release 是否真正启用混淆

判断：部分达标。

已有正向点：

- `app` 的 release 开启了混淆
- 主包配置了 `proguard-rules.pro`

存在问题：

- 本地 library module 的 release 未开启混淆
- 当前仓库内未看到明确的 CI / 发布门禁配置
- 当前构建目录下只看到了 debug APK，没有看到 release APK 或 mapping 文件落地产物

已发现产物：

- `app/build/outputs/apk/trion/debug/...-debug.apk`
- `app/build/outputs/apk/androidTest/trion/debug/...androidTest.apk`

结论：

- 从“app 是否开 R8”这个角度看，已达基础门槛。
- 从“所有 release 构建是否有统一治理和可验收留痕”角度看，仍不达标。

### 3.2 规则是否过宽

判断：明显过宽，属于当前最主要问题之一。

统计结果：

- `app/proguard-rules.pro` 中约有 `126` 条 `-keep`
- 其中业务相关 `keep` 约 `35` 条
- 另有约 `30` 条 `-dontwarn`

高风险信号与 skill 中描述高度一致：

- 整包 `keep`
- 大范围保留业务模块结构
- 为解决线上问题临时保留 fragment / module，且未见清理计划
- 第三方与业务规则混在同一个文件中

典型高风险规则示例：

- [app/proguard-rules.pro](/E:/code/HandGIS/dev_2.1.8/handgis/app/proguard-rules.pro#L24)
- [app/proguard-rules.pro](/E:/code/HandGIS/dev_2.1.8/handgis/app/proguard-rules.pro#L26)
- [app/proguard-rules.pro](/E:/code/HandGIS/dev_2.1.8/handgis/app/proguard-rules.pro#L62)
- [app/proguard-rules.pro](/E:/code/HandGIS/dev_2.1.8/handgis/app/proguard-rules.pro#L154)
- [app/proguard-rules.pro](/E:/code/HandGIS/dev_2.1.8/handgis/app/proguard-rules.pro#L213)
- [app/proguard-rules.pro](/E:/code/HandGIS/dev_2.1.8/handgis/app/proguard-rules.pro#L216)
- [app/proguard-rules.pro](/E:/code/HandGIS/dev_2.1.8/handgis/app/proguard-rules.pro#L226)
- [app/proguard-rules.pro](/E:/code/HandGIS/dev_2.1.8/handgis/app/proguard-rules.pro#L241)
- [app/proguard-rules.pro](/E:/code/HandGIS/dev_2.1.8/handgis/app/proguard-rules.pro#L261)
- [app/proguard-rules.pro](/E:/code/HandGIS/dev_2.1.8/handgis/app/proguard-rules.pro#L277)

典型表现包括：

- `com.fj.handgis.module.receiversetting.**`
- `com.fj.handgis.mqtt.**`
- `com.fj.handgis.oda.**`
- `com.fj.handgis.mvvm.fragment.cad.**`
- `com.fj.handgis.module.giscollection.**`
- `com.fj.handgis.module.flatground.**`
- `com.fj.handgis.wfs.**`
- `com.fj.handgis.wms.**`

结论：

- 当前规则文件更像“兜底排障集合”，而不是“最小必要保留集合”。
- 它会直接削弱 R8 对业务结构的收缩效果。

### 3.3 包结构是否泄露业务语义

判断：泄露明显。

当前主包目录本身就带有较强语义：

- `mqtt`
- `oda`
- `wfs`
- `wms`
- `module`
- `mvvm`
- `protocol`
- `db`
- `http`

说明：

- 即使不开源代码，仅从反编译后的包结构，也容易快速推断核心业务能力分层。
- 更严重的是，这些高语义模块中有相当一部分被 `keep`，导致包结构与类结构更容易保留。

当前未发现以下增强收口策略：

- `-repackageclasses`
- `-flattenpackagehierarchy`

结论：

- 当前项目在“包结构语义压缩”这一项上基本未开始治理。

### 3.4 字符串是否泄露关键语义

判断：泄露明显。

`UrlConstant` 中直接保留了多个关键字符串：

- 调试平台 ID
- 测试环境域名
- MQTT 测试地址
- 业务常量 / secret

证据：

- [UrlConstant.java](/E:/code/HandGIS/dev_2.1.8/handgis/app/src/main/java/com/fj/handgis/constants/UrlConstant.java#L31)
- [UrlConstant.java](/E:/code/HandGIS/dev_2.1.8/handgis/app/src/main/java/com/fj/handgis/constants/UrlConstant.java#L42)
- [UrlConstant.java](/E:/code/HandGIS/dev_2.1.8/handgis/app/src/main/java/com/fj/handgis/constants/UrlConstant.java#L46)
- [UrlConstant.java](/E:/code/HandGIS/dev_2.1.8/handgis/app/src/main/java/com/fj/handgis/constants/UrlConstant.java#L48)
- [UrlConstant.java](/E:/code/HandGIS/dev_2.1.8/handgis/app/src/main/java/com/fj/handgis/constants/UrlConstant.java#L60)

另外，项目虽然已经尝试把部分常量收口到 native：

- `MapBox token`
- `Receiver Wifi Password`
- `SDK Auth SN`
- `SDK Auth Code`
- 蓝牙升级密码

但当前 `special_constant` 的实现仍然是 native 层明文硬编码：

- [specialconstant.cpp](/E:/code/HandGIS/dev_2.1.8/handgis/special_constant/src/main/cpp/specialconstant.cpp#L14)
- [specialconstant.cpp](/E:/code/HandGIS/dev_2.1.8/handgis/special_constant/src/main/cpp/specialconstant.cpp#L20)
- [specialconstant.cpp](/E:/code/HandGIS/dev_2.1.8/handgis/special_constant/src/main/cpp/specialconstant.cpp#L26)
- [specialconstant.cpp](/E:/code/HandGIS/dev_2.1.8/handgis/special_constant/src/main/cpp/specialconstant.cpp#L33)
- [specialconstant.cpp](/E:/code/HandGIS/dev_2.1.8/handgis/special_constant/src/main/cpp/specialconstant.cpp#L46)

结论：

- 这是“提高逆向成本”的手段，但不构成安全边界。
- 当前做法更接近“把明文从 Java 挪到 native”，仍应视为敏感字符串未完成治理。

### 3.5 调试语义是否仍然暴露

判断：暴露明显。

manifest 中仍保留了调试/测试相关语义：

- `ACCESS_MOCK_LOCATION`
- `MockLocationService`
- `usesCleartextTraffic="true"`

证据：

- [AndroidManifest.xml](/E:/code/HandGIS/dev_2.1.8/handgis/app/src/main/AndroidManifest.xml#L53)
- [AndroidManifest.xml](/E:/code/HandGIS/dev_2.1.8/handgis/app/src/main/AndroidManifest.xml#L83)
- [AndroidManifest.xml](/E:/code/HandGIS/dev_2.1.8/handgis/app/src/main/AndroidManifest.xml#L101)

代码层也存在明显调试残留：

- `BuildConfig.DEBUG` 分支大量存在
- `DEBUG_URL`
- `DEBUG_EMQ`
- `PLATFORM_ID_DEBUG`
- `KEY_DEBUG`
- mock location 相关实现仍在主源集

结论：

- 这些内容不一定都是 bug，但从治理角度，它们都属于 release 语义残留。
- 如果 release 包中仍包含这些入口或明显命名，会提升逆向定位效率。

### 3.6 关键逻辑是否本来就不应留在客户端

判断：存在风险，需要专项梳理。

从命名上已经能看到以下高价值逻辑仍在客户端具有明显表达：

- 授权 / license
- MQTT 连接与设备链路
- 云端与平台路由
- 设备校验和通道配置
- ODA / CAD / WFS / WMS 相关业务流程

示例信号：

- `CheckReceiverLicenseUtil`
- `AuthService`
- `UserConfig`
- `EmqManager`
- `MqttClientForSubscribeRtcm`
- `ReceiverConnectUtil`

说明：

- 这里只能说明“逆向者很容易快速找到这些逻辑”。
- 是否应该迁移到服务端，需要结合真实业务职责进一步判断。

## 4. 评级

### 4.1 基础基线

评级：部分达标

原因：

- `app` release 已开启 R8
- 但并未看到完整的 mapping 留存、CI 校验、所有 release 构建统一治理

### 4.2 生产基线

评级：未达标

原因：

- 规则未按模块分层治理
- 存在大量宽泛业务 `keep`
- 高价值模块包结构语义未收敛
- 敏感字符串和调试语义残留明显

### 4.3 增强基线

评级：基本未开始

原因：

- 未发现更强的 R8 收口策略
- 未发现逆向收益评估机制
- native 常量收口仅为初步手段，不能视为完成治理

## 5. 当前最主要的三个问题

### 问题一：混淆开启了，但业务结构保留过多

这是当前最核心的问题。  
不是“R8 没开”，而是“R8 的收益被宽泛 `keep` 抵消了”。

### 问题二：高语义模块名、类名、路由与常量残留明显

即使经过混淆，逆向者仍可能快速识别：

- 设备接入链路
- MQTT / IoT 路径
- 地图与测绘能力
- WFS / WMS / ODA / CAD 相关核心模块

### 问题三：调试/测试/敏感信息仍在 release 语义表面可见

包括但不限于：

- mock location
- debug url
- debug 平台标识
- native 层明文 token / password / auth code

## 6. 建议的治理优先级

### P1：先清理业务宽规则

第一批优先清理：

- `com.fj.handgis.module.receiversetting.**`
- `com.fj.handgis.mqtt.**`
- `com.fj.handgis.oda.**`
- `com.fj.handgis.wfs.**`
- `com.fj.handgis.wms.**`
- `com.fj.handgis.mvvm.fragment.cad.**`
- `com.fj.handgis.module.giscollection.**`
- `com.fj.handgis.module.flatground.**`

要求：

- 每条规则都必须补“保留原因”
- 区分为反射 / JNI / 序列化 / 第三方 SDK / 临时兜底

### P1：把规则分层管理

建议从一个大文件拆成：

- `app-business.pro`
- `app-third-party.pro`
- `app-reflection.pro`
- `app-jni.pro`
- `app-temporary.pro`

其中：

- `app-temporary.pro` 里的规则必须标注负责人和清理计划

### P1：梳理 release 中的调试入口

优先检查：

- `MockLocationService`
- manifest 中的 mock / cleartext / debug 相关配置
- 是否能通过 build variant 或 manifest merge 在 release 中移除

### P2：开始治理敏感字符串

优先治理：

- 测试域名
- MQTT 测试地址
- 平台 ID
- token / auth code / 密码

注意：

- native 明文不是最终方案
- 如果必须保留在客户端，只能作为“提高逆向成本”的补充

### P2：建立发布门禁和留痕

建议补齐：

- release APK / AAB 构建校验
- mapping 文件留存
- 混淆规则变更评审
- 发布前自查清单

### P3：对高价值模块评估更强收口策略

建议评估：

- `-repackageclasses`
- `-flattenpackagehierarchy`

范围建议从高价值业务模块开始，而不是全量一次性推进。

## 7. 最终判断

如果按 skill 中的验收口径判断，当前项目状态更接近：

- 合格以下，接近“基础基线刚建立”

原因不是因为“没开混淆”，而是因为：

- 规则太宽
- 语义保留太多
- 调试残留明显
- 敏感字符串仍易恢复
- 治理尚未工程化

更准确地说，当前项目已经迈出了“启用 R8”的第一步，但还没有进入“真正的混淆治理”阶段。

## 8. 后续可执行动作

建议按以下顺序推进：

1. 先做 `app/proguard-rules.pro` 分层盘点
2. 标注每条业务 `keep` 的保留原因
3. 删除第一批明显过宽的规则
4. 清理 release 中的 mock / debug 语义
5. 建立 mapping 留存与发布门禁
6. 对高价值模块做一次逆向收益复盘

## 9. 解决方案

以下方案基于当前项目现状设计，目标不是“盲目把混淆拉满”，而是在不破坏业务的前提下，逐步降低逆向者恢复业务结构的效率，并把混淆治理纳入工程流程。

### 9.1 总体目标

治理完成后应达到以下状态：

- `app` release 的混淆收益不再被大量业务宽规则抵消
- 高价值业务模块不再以清晰包结构和类结构暴露
- release 包中显著减少 debug / mock / test 语义
- 敏感字符串不再集中以 Java 常量或 native 明文形式暴露
- mapping、规则审查、发布验收进入固定流程

### 9.2 分阶段实施方案

#### 第一阶段：建立治理基线

目标：

- 把“现在有哪些规则、哪些产物、哪些问题”整理清楚

实施项：

1. 盘点所有当前生效的 `keep` 规则
2. 按原因给规则打标签
3. 区分业务规则与第三方规则
4. 确认 release 产物中 mapping 的生成、保存和可追踪性
5. 确认所有参与最终打包的模块混淆状态

交付物建议：

- `proguard-rules` 规则清单表
- release 构建验收清单
- mapping 留存说明

#### 第二阶段：收缩宽规则

目标：

- 解决当前最明显的混淆收益流失问题

优先清理对象：

- `com.fj.handgis.module.receiversetting.**`
- `com.fj.handgis.mqtt.**`
- `com.fj.handgis.oda.**`
- `com.fj.handgis.wfs.**`
- `com.fj.handgis.wms.**`
- `com.fj.handgis.mvvm.fragment.cad.**`
- `com.fj.handgis.module.giscollection.**`
- `com.fj.handgis.module.flatground.**`

实施原则：

1. 不再接受“整包 keep 兜底”
2. 先缩到具体类，再缩到具体成员
3. 反射、JNI、Parcelable、序列化保留必须给出依据
4. 临时兜底规则必须标注负责人、原因、清理时间

建议做法：

- 把当前单个 `app/proguard-rules.pro` 拆分为多个职责文件
- 每次只收缩一个高价值模块，编译验证后再继续

#### 第三阶段：治理 release 语义残留

目标：

- 减少调试、测试和内部能力在 release 包中的可见性

实施项：

1. 梳理 manifest 中仅调试场景需要的能力
2. 将 mock/debug 组件迁移到 debug source set 或 debug manifest
3. 将仅测试使用的页面、服务、菜单从 release 构建中排除
4. 检查 `usesCleartextTraffic` 是否确有必要
5. 清理明显的 debug 标识、测试域名、测试平台 ID 暴露

针对当前项目的重点：

- `MockLocationService` 优先迁出 release
- `ACCESS_MOCK_LOCATION` 优先从 release manifest 剔除
- 明确哪些 `BuildConfig.DEBUG` 分支只是逻辑分支，哪些实际上暴露了可见入口

#### 第四阶段：治理敏感字符串

目标：

- 降低静态分析即可直接恢复业务关键参数的可能性

优先处理内容：

- 调试域名
- MQTT 测试地址
- 平台 ID
- token
- 设备密码
- 授权 SN / 授权码

实施原则：

1. 能迁服务端的优先迁服务端
2. 不能迁服务端的，至少不要以 Java 常量集中明文暴露
3. native 仅作为提高成本手段，不能误认为安全边界
4. 对高敏感信息评估按环境、按权限、按时效动态获取

针对 `special_constant` 的建议：

- 不建议继续简单新增 native 明文常量
- 已放入 native 的常量应进一步评估动态下发、拆分组装、使用时注入等方案

#### 第五阶段：增强混淆收口

目标：

- 进一步压缩高价值业务模块的逆向可读性

建议评估：

- `-repackageclasses`
- `-flattenpackagehierarchy`

建议范围：

- 优先针对 `mqtt`、`oda`、`wfs`、`wms`、设备接入链路、授权链路等高价值模块评估
- 不建议一开始全项目一次性启用

#### 第六阶段：建立工程化治理机制

目标：

- 让混淆治理从“个人经验”变成“团队流程”

实施项：

1. 建立规则变更评审机制
2. 建立 release 自查清单
3. 保证 mapping 可留存、可关联版本
4. 将 release 构建校验纳入 CI
5. 定期复盘临时兜底规则是否已可删除

## 10. 具体整改方案

### 10.1 ProGuard 规则整改方案

建议把当前规则拆成以下文件：

- `proguard-rules-app-business.pro`
- `proguard-rules-app-third-party.pro`
- `proguard-rules-app-reflection.pro`
- `proguard-rules-app-jni.pro`
- `proguard-rules-app-temporary.pro`

每类规则定义如下：

- `app-business`
  只保留业务代码中确有必要保留的类和成员
- `app-third-party`
  只放第三方 SDK 官方要求的保留规则
- `app-reflection`
  只放反射相关保留项
- `app-jni`
  只放 native 互调必须保留的类和方法
- `app-temporary`
  只放临时兜底项，并注明清理计划

每条 `keep` 规则建议增加注释格式：

```pro
# reason: Gson serialization
# owner: xxx
# cleanup: after model serialization refactor
-keep class com.fj.handgis.http.dto.SomeDto { *; }
```

不建议继续保留的规则形态：

```pro
-keep class com.fj.handgis.xxx.** { *; }
-keep public class com.fj.handgis.xxx.** { *; }
```

应优先改造成：

```pro
-keep class com.fj.handgis.xxx.SomeReflectClass
-keepclassmembers class com.fj.handgis.xxx.SomeReflectClass {
    <fields>;
}
```

### 10.2 调试语义治理方案

建议拆分调试能力到 debug 构建：

- `MockLocationService` 放入 `src/debug`
- `ACCESS_MOCK_LOCATION` 放入 debug manifest
- 仅测试使用的 `Activity`、`Service`、开关项通过 source set 或 manifest overlay 隔离

建议原则：

- release 包里不要出现显式 mock 命名组件
- release 包里不要出现明显的 test / debug 菜单入口
- release 中保留的调试日志应是“受控的、可配置的”，而不是“默认可见的”

### 10.3 敏感字符串治理方案

建议按敏感程度分三类处理：

第一类：必须迁移服务端

- 授权判断
- 风控判定
- 高价值密钥
- 可下发的业务配置

第二类：可改为运行期下发

- 平台路由
- 非固定环境地址
- 可动态变更的业务标识

第三类：必须在端上保留

- 本地正则
- 设备协商常量
- 启动所需最小参数

对于第三类：

- 不建议继续在 Java 常量中集中暴露
- 不建议仅通过 native 明文硬编码了事
- 可以结合拆分、混合组装、资源分散、运行期组合等方式降低直观暴露度

### 10.4 包结构与模块语义治理方案

建议对高价值模块做收口实验：

1. 先选一个模块试点，例如 `mqtt` 或 `oda`
2. 删除大范围业务 `keep`
3. 仅保留最小可运行规则
4. 评估是否启用 `-repackageclasses`
5. 对 release 包进行一次反编译验证

验证目标：

- 反编译后是否仍能快速看出该模块的完整业务骨架
- 是否还能快速从包路径中识别核心职责

### 10.5 构建与发布门禁方案

建议新增以下发布要求：

1. release 构建必须生成 mapping
2. mapping 必须与版本号、commit、产物绑定
3. 发版前必须回答混淆自查清单
4. 新增宽泛 `keep` 必须经过评审
5. 临时规则超过约定周期必须复盘

建议 CI 至少校验：

- release 是否开启 `minifyEnabled true`
- 是否生成 mapping
- 是否引入新的整包业务 `keep`
- 是否新增 mock/debug 组件进入 release manifest

## 11. 推荐实施顺序

为降低风险，建议按以下顺序执行：

1. 先整理规则，不先动高风险代码逻辑
2. 先删业务宽规则，再看是否需要更强 R8 策略
3. 先迁 mock/debug 组件出 release，再处理字符串治理
4. 先建立发布门禁，再推进更深层的收口优化

这样做的原因：

- 规则整改对收益最大
- 调试语义治理对 release 质量提升明显
- 字符串治理和更强收口策略风险更高，适合在基线稳定后推进

## 12. 针对当前项目的落地建议

如果按最小可执行集推进，建议本项目优先做下面 5 件事：

### 12.1 第一件事

将 `app/proguard-rules.pro` 拆分，并对每条业务 `keep` 补充保留原因。

### 12.2 第二件事

清理第一批高风险整包规则：

- `module.receiversetting`
- `mqtt`
- `oda`
- `wfs`
- `wms`
- `mvvm.fragment.cad`

### 12.3 第三件事

把 `MockLocationService` 和 `ACCESS_MOCK_LOCATION` 从 release 构建中移走。

### 12.4 第四件事

对 `UrlConstant` 与 `special_constant` 做一次敏感字符串专项治理。

### 12.5 第五件事

补齐 release mapping 留存和发布校验机制。

## 13. 预期效果

如果按上述方案推进，预期可以达到以下结果：

- release 已启用的 R8 开始真正产生收益
- 高价值业务模块不再一眼可见
- 业务整包结构不再大量保留
- debug / mock / test 语义明显减少
- 敏感常量不再集中裸露
- 混淆治理具备持续迭代能力

## 14. 发布计划
- 基础基线：（3月31日之前）
- 生产基线：（4月30日之前）
- 增强基线：（6月30日之前）
