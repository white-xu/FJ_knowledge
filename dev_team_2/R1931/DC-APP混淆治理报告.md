# DC-APP Android 混淆治理报告

日期：2026-03-18

## 一、背景

随着逆向工程工具能力持续提升，Android App 的业务结构、调试入口、协议语义和关键实现逻辑越来越容易被快速识别与重建。对 DC-APP 而言，单纯依赖当前已有的 release 构建配置，已经不足以支撑现阶段对逆向成本控制的要求，因此需要重新组织一轮面向生产环境的混淆治理。

需要说明的是，DC-APP 并不是没有做过混淆。项目此前已经做过一轮开启 release 混淆的尝试，也完成了部分规则适配和兼容性处理；但由于当时项目组没有给出完整的全量测试窗口，缺少足够的联调和回归时间，这轮工作最终只完成了一部分，没有形成真正可用于生产发布的治理闭环。

本次治理的目标也不是把混淆作为安全边界，而是在不影响正常业务交付的前提下，系统性降低客户端代码被快速恢复业务结构的效率，减少核心模块、调试能力和关键路径在 release 包中的语义暴露，并建立后续可以持续维护的治理机制。

## 二、当前状态

经对当前工程盘点，DC-APP 已经具备基础混淆能力，但尚未完成生产级治理。

当前状态如下：

- release 构建已经能够触发 R8 混淆。
- 当前可以产出 Android 侧 `mapping.txt`、`configuration.txt`、`seeds.txt`。
- 当前常用发布包为 `RobotCommmon_26.102.304.8_32272.apk`。
- Flutter 正式发布链路尚未纳入 `--obfuscate` 与 `--split-debug-info`。
- 当前规则文件仍是历史堆积文件，尚未形成按职责分层的治理体系。
- 项目已经在真实混淆验证中暴露出兼容性问题，说明当前处于“已开启混淆，但治理未完成”的状态。

综合判断，DC-APP 当前已经具备 release 混淆基础，但距离生产基线仍有明确差距。

## 三、项目当前引用的三方库情况

从下周开始，治理工作的第一步不是继续补规则，而是先把当前项目实际引用的三方库和私有 SDK 梳理清楚。原因在于，当前混淆验证中暴露的问题，本质上都与第三方库、平台桥接、JNI、反射、组件注入等能力有关，而不是单纯的业务代码问题。

### 1. Flutter 侧三方包与插件

主要包括：

- `connectivity_plus`
- `network_info_plus`
- `permission_handler`
- `app_settings`
- `mqtt_client`
- `flutter_easyloading`
- `shared_preferences`
- `hive`
- `hive_flutter`
- `path_provider`
- `dio`
- `flutter_screenutil`
- `flutter_plugin_login`
- `flutter_plugin_tpm`
- `flutter_plugin_appkit`

这部分需要重点确认：

- Android 原生桥接类是否依赖反射、固定方法名或固定类名
- MethodChannel、EventChannel、Pigeon 相关生成类是否需要保留
- Flutter embedding 是否存在不能被混淆的方法名
- Flutter 发布产物是否需要纳入 symbols 留存

### 2. Android 通用开源库

主要包括：

- `androidx.appcompat`
- `material`
- `play-services-maps`
- `constraintlayout`
- `cardview`
- `flexbox`
- `mmkv`
- `okhttp`
- `room-runtime`
- `room-compiler`
- `autosize`
- `rxjava`
- `rxandroid`
- `dom4j`
- `zip4j`
- `jts-core`
- `android-gif-drawable`
- `LiveEventBus`
- `BaseRecyclerViewAdapterHelper`
- `libaums`
- `XPopup`
- `FastBle`
- `fastcsv`

这部分需要重点确认：

- 是否依赖注解、反射、泛型签名、序列化信息
- 是否需要官方 keep 规则
- 是否属于重点功能回归区域，例如蓝牙、地图、USB、文件导入导出

### 3. 当前高风险开源库

当前优先级较高的库包括：

- `com.yanzhenjie:permission:2.0.3`
- `com.github.getActivity:XXPermissions:18.6`
- `io.github.didi:drouter-api:2.4.6`
- `org.eclipse.paho:org.eclipse.paho.client.mqttv3`
- `org.eclipse.paho:org.eclipse.paho.android.service`
- `com.umeng.umsdk:common`
- `com.umeng.umsdk:asms:+`
- `com.umeng.umsdk:apm:+`

这部分需要重点确认：

- 是否注入 Provider、Service、Receiver、Activity
- 是否依赖注解生成类、路由表、反射调用
- 是否在运行期查找固定方法名
- 是否需要锁定版本，避免 `+` 版本带来额外不确定性

### 4. 公司私有 SDK 与本地 AAR/JAR

主要包括：

- `com.fjdynamics.app:*`
- `com.fjdynamics.app.construction:*`
- `com.fjdynamics.algorithmgroup:*`
- `android/app/libs/*.aar`
- 本地模块 `module_algo_jni`
- 本地模块 `activation_lib`

这部分是后续治理难点，原因在于：

- 很多私有 SDK 没有现成的官方混淆说明
- 大量能力可能依赖 JNI、AIDL、反射、序列化、路由、WebView
- 如果边界不先梳理清楚，最终只能继续依赖大范围 keep，治理无法真正落地

## 四、治理目标

本轮治理目标与治理方案第 7 章的三个阶段一一对应。

### 1. 第一阶段目标：建立基础基线

- 梳理当前 release 混淆状态
- 梳理全项目三方库与私有 SDK
- 清点并分类现有 keep 规则
- 明确 Android、Native、Flutter 相关发布产物留存要求

### 2. 第二阶段目标：削减语义残留

- 清理大范围业务 keep
- 收敛核心模块类结构、包结构和调试语义暴露
- 排查 release 包中的调试、mock、远程调试和测试入口
- 开始治理敏感字符串和高语义常量

### 3. 第三阶段目标：增强逆向成本

- 对高价值模块引入更强的收口策略
- 建立规则分层与模块分级治理机制
- 对关键链路进行逆向收益验证
- 让治理结果具备持续维护能力

## 五、实施安排

为兼顾治理效果与版本稳定性，本轮治理从下周开始，按三个阶段推进。

### 第一阶段：建立基础基线
时间：2026-03-23 至 2026-03-30

主要工作：

- 梳理项目当前混淆状态
- 梳理全项目三方库和私有 SDK
- 分类现有规则并清理明显错误项
- 明确发布产物和留档要求

阶段目标：

- 让项目具备清晰、可管理的治理基线

### 第二阶段：削减语义残留
时间：2026-04-01 至 2026-04-15

主要工作：

- 清理大范围 keep 规则
- 收敛核心业务语义暴露
- 清理 release 调试语义和敏感入口

阶段目标：

- 使项目达到生产基线要求

### 第三阶段：增强逆向成本
时间：2026-04-15 至 2026-04-30

主要工作：

- 规则分层
- 高价值模块分级
- 评估增强策略并做逆向验证

阶段目标：

- 形成可持续维护的治理体系

## 六、发布计划
### 第一阶段 4月初 完成合入 V304.X
### 第二阶段 4月中 完成合入 V305.X
### 第三阶段 5月初 完成合入 V402.X

## 七、风险说明

本轮治理属于高耦合工程项，风险主要来自以下几个方面：

- 前一轮只做了部分混淆适配，没有完成全量测试
- 当前项目三方库和私有 SDK 边界复杂，很多规则仍未梳理清楚
- 混淆开启后已经暴露出真实运行时问题，说明后续仍可能继续暴露新问题
- 如果没有完整测试窗口，治理容易再次停留在“修一部分、留一部分”的状态

因此，本轮治理必须建立一个明确共识：

- 混淆治理不是开关配置项
- 必须给足全量测试和问题回归时间
- 否则项目只能长期停留在“已开启混淆，但治理不完整”的中间状态

同时需要说明，混淆治理可以显著提高逆向成本，但不能替代真正的安全边界建设。后续如果业务侧对安全、授权、协议保护有更高诉求，仍需结合服务端治理、敏感能力下沉、关键决策收口等架构措施同步推进。

## 八、结论

DC-APP 当前的事实不是“没做过混淆”，而是“做过开启混淆的尝试，但因为缺少完整全量测试窗口，只完成了部分治理”。

当前项目已经进入真实治理阶段，后续不适合继续按单点问题补规则，而应从 2026-03-23 起，按三个阶段推进：

1. 先完成第一阶段基础基线建设
2. 再完成第二阶段语义残留削减
3. 最后进入第三阶段增强治理

完成这一轮治理后，DC-APP 才能真正从“已经开混淆”推进到“混淆治理可用于生产发布”的状态。
