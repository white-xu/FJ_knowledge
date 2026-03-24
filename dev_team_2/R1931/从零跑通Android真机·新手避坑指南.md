# Android 真机运行指南

> 面向 iOS 开发者，首次在本项目跑 Android 真机的完整指南。
> 不只讲「做什么」，更讲「为什么这么做」。

---

## 目录

1. [先搞清楚这个项目的技术构成](#1-先搞清楚这个项目的技术构成)
2. [Flutter 与 iOS 开发的对比心智模型](#2-flutter-与-ios-开发的对比心智模型)
3. [环境准备](#3-环境准备)
4. [首次运行完整步骤](#4-首次运行完整步骤)
5. [首次编译为什么这么慢](#5-首次编译为什么这么慢)
6. [踩坑记录与解决方案](#6-踩坑记录与解决方案)
7. [日常开发工作流](#7-日常开发工作流)
8. [关于测试环境与生产环境](#8-关于测试环境与生产环境)
9. [adb 是什么](#9-adb-是什么)
10. [JDK 版本要求](#10-jdk-版本要求)

---

## 1. 先搞清楚这个项目的技术构成

这个项目不是纯原生 Android，而是一个**三层技术栈叠加**的工程：

```
┌─────────────────────────────────────┐
│         Flutter (Dart)              │  ← 主要业务代码，90% 的界面和逻辑
│     lib/ 目录下所有 .dart 文件       │
├─────────────────────────────────────┤
│    Android 原生层 (Kotlin/Java)      │  ← 蓝牙、传感器、设备通信等
│    android/app/src/main/java/        │
├─────────────────────────────────────┤
│      C/C++ 算法库 (NDK/JNI)          │  ← 挖掘机控制算法（EasyDig、RTK等）
│    android/app/src/main/cpp/         │
└─────────────────────────────────────┘
```

**对 iOS 开发者的类比：**

| Android 侧 | iOS 类比 |
|-----------|---------|
| Gradle | Xcode Build System + CocoaPods |
| `build.gradle` | `Podfile` + `project.pbxproj` |
| NDK (Native Development Kit) | Xcode + LLVM 编译 Objective-C/C++ |
| JNI (Java Native Interface) | Swift/ObjC 调用 C/C++ |
| `adb` (Android Debug Bridge) | Xcode 的设备管理 + `instruments` |
| APK | .ipa |
| `flutter run` | Xcode 点击 Run / `xcodebuild` |

---

## 2. Flutter 与 iOS 开发的对比心智模型

### Flutter 是什么？

Flutter 是 Google 的跨平台 UI 框架，用 Dart 语言写一套代码，可以同时跑在 Android 和 iOS 上。

**它不是 WebView，不是 React Native** — Flutter 自带一套渲染引擎（Skia/Impeller），直接绘制像素，不依赖系统原生控件。

### FVM 是什么？（类比 rbenv / nvm）

**FVM（Flutter Version Manager）** 是 Flutter 版本管理工具，类似 iOS 开发里用 `rbenv` 管理 Ruby 版本。

本项目固定使用 Flutter **3.32.8**，写在 `.fvmrc` 文件里。如果你电脑上装了其他版本的 Flutter，不用 FVM 会导致版本冲突。

**所以所有 flutter 命令都要加 `fvm` 前缀：**
```bash
fvm flutter run      # ✅ 正确：使用项目指定的 Flutter 版本
flutter run          # ⚠️  可能用了错误版本
```

### Gradle 是什么？（类比 CocoaPods + Xcode）

**Gradle** 是 Android 的构建工具。对应到 iOS，它同时承担了：
- CocoaPods 的角色（管理第三方依赖，从 Maven 仓库拉包）
- Xcode Build System 的角色（编译、链接、打包成 APK）

`android/app/build.gradle` 就像 iOS 里的 `Podfile` + Xcode 工程设置的组合体。

### Pigeon 是什么？

项目里 Flutter（Dart）代码需要调用 Android 原生的传感器、蓝牙等功能。Pigeon 是 Flutter 官方提供的**类型安全通信代码生成工具**，类比 iOS 里的 Method Channel，但会自动生成两端的接口代码，避免手写字符串匹配。

```
Flutter (Dart) ←── Pigeon 生成的接口 ──→ Android (Java/Kotlin)
```

---

## 3. 环境准备

### 3.1 安装 FVM

如果还没装 FVM：

```bash
dart pub global activate fvm
```

安装完后，进入项目目录安装指定版本的 Flutter：

```bash
cd /path/to/digital_construction
fvm install   # 读取 .fvmrc，自动安装 3.32.8
```

**验证：**
```bash
fvm flutter --version
# 应该显示 Flutter 3.32.8
```

### 3.2 初始化 Git 子模块

项目依赖三个内部插件（`flutter_plugin_login`、`flutter_plugin_tpm`、`flutter_plugin_appkit`），它们通过 Git 子模块（submodule）方式引入，相当于 iOS 里用 Git 子模块引入的私有 Pod。

**首次 clone 后必须执行：**

```bash
git submodule update --init --recursive
```

> 如果跳过这步，`plugins/` 目录下的三个插件目录会是空的，编译会报找不到包的错误。

### 3.3 获取 Flutter 依赖

相当于 iOS 的 `pod install`：

```bash
fvm flutter pub get
```

这会读取 `pubspec.yaml`（相当于 `Podfile`），把所有 Dart 依赖下载到本地缓存。

### 3.4 确认 Android SDK 工具

本项目需要：
- **Android SDK**（通过 Android Studio 安装）
- **NDK 25.2.9519653**（首次构建会自动下载）
- **CMake 3.18.1**（需要手动安装，见踩坑记录）

验证 `adb` 命令可用：
```bash
~/Library/Android/sdk/platform-tools/adb version
```

### 3.5 签名密钥

Android 打包需要签名密钥文件 `farm.jks`，放在 `android/` 目录下。这个文件不在 git 仓库里（属于敏感文件），需要从同事处获取。

对应 iOS 的 `.p12` 证书 + Provisioning Profile。

---

## 4. 首次运行完整步骤

### Step 1：手机开启 USB 调试

Android 默认关闭开发者模式，需要手动解锁：

1. 进入「设置」→「关于手机」
2. 连续点击「版本号」**7 次**（会提示已进入开发者模式）
3. 返回「设置」→「开发者选项」（通常在「系统」或「其他设置」里）
4. 打开「USB 调试」开关

> iOS 对应操作：在 Xcode 里「信任」设备，或开启开发者模式（iOS 16+）。

### Step 2：用 USB 连接手机

连接后手机会弹出「是否允许 USB 调试？」，点「允许」，勾选「始终允许」。

**验证设备已识别：**
```bash
~/Library/Android/sdk/platform-tools/adb devices
```

正常输出：
```
List of devices attached
XXXXXXXXXXXX    device
```

如果显示 `unauthorized`，检查手机上是否有授权弹窗未确认。

### Step 3：连接公司网络

本项目的 Android 依赖部分来自公司内部 Maven 仓库（`nexus.fjdynamics.com`）。首次构建 Gradle 会去拉这些包，**断网或没开 VPN 会失败**。

### Step 4：运行

```bash
# 先查看设备 ID
~/Library/Android/sdk/platform-tools/adb devices

# 运行到指定设备
fvm flutter run -d <设备ID>
```

首次运行会触发：
1. Gradle 下载 NDK（约 1GB）
2. Gradle 编译所有 Android 依赖
3. CMake 编译 C/C++ 算法库
4. Flutter 编译 Dart 代码
5. 打包 APK → 安装到手机 → 启动

**整个过程约 10~20 分钟，属于正常现象。**

---

## 5. 首次编译为什么这么慢

### 5.1 Gradle 要下载大量依赖

类比 `pod install` 第一次会下载所有 Pod 源码。Gradle 也会从 Maven 仓库拉取：
- Flutter 引擎的 Android 绑定库
- 所有第三方 Android 依赖（腾讯推送、DRouter 等）
- 内部私有 AAR 包

这些都会缓存在 `~/.gradle/caches/`，**后续构建不会重新下载**。

### 5.2 NDK 编译 C/C++ 代码

本项目包含挖掘机控制算法（EasyDig、FAST、RTK），用 C/C++ 写的，放在 `android/app/src/main/cpp/`。

NDK（Native Development Kit）是 Android 的 C/C++ 编译工具链，类比 iOS 里 Xcode 自带的 LLVM。首次使用需要下载 NDK 工具链（约 1GB）。

CMake 是 C/C++ 项目的构建工具（类似 iOS 里的 `cmake` 或 `ninja`），本项目要求版本 **3.18.1**，需要单独安装。

### 5.3 Kotlin 编译

Android 原生代码（蓝牙、Pigeon 接口实现等）用 Kotlin 写的，Gradle 会调用 Kotlin 编译器全量编译。

### 5.4 之后的编译为什么快？

因为 Gradle 和 Flutter 都有增量编译缓存：
- **Gradle**：只重新编译变动的模块
- **Flutter 热重载（`r`）**：只重新编译变动的 Dart 文件，不重启 App，约 1 秒内生效
- **Flutter 热重启（`R`）**：重新编译所有 Dart 代码并重启 App，约 3~5 秒

---

## 6. 踩坑记录与解决方案

### 坑 1：CMake 3.18.1 找不到

**报错：**
```
[CXX1300] CMake '3.18.1' was not found in SDK, PATH, or by cmake.dir property.
```

**原因：**
`android/app/build.gradle` 里指定了 CMake 版本为 `3.18.1`，但 Android SDK 里没有这个版本。这个版本需要通过 SDK Manager 单独安装，不会自动安装。

**解决：**
```bash
JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home" \
  ~/Library/Android/sdk/cmdline-tools/latest/bin/sdkmanager "cmake;3.18.1"
```

> **为什么要指定 JAVA_HOME？**
> `sdkmanager` 是个 Shell 脚本，它需要找到 JDK 来运行。Mac 默认的 `java` 命令可能找不到，手动指向 Android Studio 自带的 JDK（位于 `Android Studio.app/Contents/jbr`）即可。

**安装完成后重新运行 `fvm flutter run`，无需其他操作。**

### 坑 2：设备不识别

**现象：**
`adb devices` 输出为空，或显示 `unauthorized`。

**解决清单：**
1. 确认手机已开启 USB 调试（见 Step 1）
2. 手机屏幕是否有授权弹窗未确认
3. 换一根 USB 数据线（部分线只能充电，不能传数据）
4. 重新插拔 USB

### 坑 3：Gradle 拉包失败（网络错误）

**现象：**
编译过程中报 `Connection refused` 或 `Could not resolve` 之类的错误。

**原因：**
部分依赖在公司内网 Maven（`nexus.fjdynamics.com`），外网访问不到。

**解决：** 连接公司 WiFi 或开启 VPN 后重新运行。

### 坑 4：子模块目录为空

**现象：**
编译报 `plugins/flutter_plugin_login` 找不到。

**解决：**
```bash
git submodule update --init --recursive
```

---

## 7. 日常开发工作流

### 7.1 启动调试

```bash
# 确认设备已连接
~/Library/Android/sdk/platform-tools/adb devices

# 启动
fvm flutter run -d <设备ID>
```

### 7.2 代码修改后

| 修改内容 | 操作 | 耗时 |
|---------|------|------|
| Dart 代码（界面逻辑） | 按 `r` 热重载 | ~1 秒 |
| Dart 代码（新增类/路由） | 按 `R` 热重启 | ~5 秒 |
| Android 原生代码（Kotlin/Java） | 重新 `flutter run` | ~1 分钟 |
| C/C++ 代码 | 重新 `flutter run` | ~5 分钟 |
| `pubspec.yaml` 新增依赖 | `fvm flutter pub get` + 重新 `flutter run` | ~1 分钟 |
| Pigeon 接口变更 | 重新生成接口代码 + 重新 `flutter run` | 见下方 |

### 7.3 重新生成代码（改了 Pigeon 接口或数据模型后）

```bash
# 重新生成 JSON 序列化、依赖注入、Freezed 数据类
fvm flutter pub run build_runner build --delete-conflicting-outputs

# 重新生成国际化文件
fvm flutter gen-l10n

# 重新生成某个 Pigeon 接口（以 design_api 为例）
fvm flutter pub run pigeon --input pigeons/design_api.dart
```

> **什么是代码生成？**
> 项目里有大量 `*.g.dart`、`*.freezed.dart` 文件，这些是工具自动生成的，不要手动修改。
> 就像 iOS 里 Xcode 自动生成的 `xxx.generated.swift` 或 storyboard 的 `xxx.swift`。

### 7.4 退出调试

终端里按 `q` 正常退出。

---

## 8. 关于测试环境与生产环境

### 当前状态

**本项目（`v1.0.0_AndroidDigger304` 分支）固定跑测试环境**，代码写死，没有界面切换入口。

核心逻辑在：
```
plugins/flutter_plugin_login/lib/src/config/env_manager.dart
```

第 32 行：
```dart
EnvironmentType _environmentType = EnvironmentType.test;
```

第 74 行注释也明确写着：「登录组件当前固定使用测试环境」。

### 环境地址

| 配置项 | 地址 |
|-------|------|
| TSC（获取服务器配置用） | `http://tsc-test.fjdac.cn:10260/tsc/country` |
| 登录/注册 API（中国区）| `http://cloudapicn.fjdynamics.com` |
| IoT MQTT | `ssl://emq-iot-test.fjdac.cn:8883` |
| OTA 升级 | `http://ota-test.fjdac.cn` |

> **服务器地址不是写死的，而是由 TSC 动态下发。**
> App 启动时先访问 TSC 获取一份服务器配置 JSON，再用这份配置里的地址去做登录、注册等请求。这样不用发版本就能切换后端地址。

### 生产环境各区域地址（供参考）

| 区域 | 登录/注册 API |
|------|-------------|
| 中国 | `https://cloudapicn.fjdynamics.com` |
| 日本 | `https://measurement-jp.fjdac.com:20600` |
| 美国 | `https://measurement-us.fjdac.com:20600` |
| 欧洲 | `https://measurement-ne.fjdac.com:20600` |

---

## 9. adb 是什么

**adb（Android Debug Bridge）** 是 Android SDK 自带的命令行调试桥接工具，是 Mac 和 Android 设备之间的"通信管道"。

### 类比 iOS

| adb 功能 | iOS 对应 |
|---------|---------|
| 检测连接的设备 | Xcode → Window → Devices and Simulators |
| 安装 APK 到手机 | Xcode 把 .ipa 推送到设备 |
| 查看 App 实时日志 | Xcode Console / Console.app |
| 进入设备 Shell | 无直接对应（iOS 沙盒不开放） |
| 截图、录屏 | Xcode 的 Screenshot 功能 |
| 端口转发 | Xcode Instruments 的网络工具 |

**最贴切的类比：adb ≈ Xcode 的设备管理 + Console 日志查看器 + Instruments 的组合，只是以命令行形式提供。**

### 本项目用 adb 做什么

日常只需要一个命令——列出已连接设备，拿到设备 ID：

```bash
~/Library/Android/sdk/platform-tools/adb devices
```

`flutter run -d <设备ID>` 里的设备 ID 就从这里拿。

### 为什么路径这么长

用的是完整路径 `~/Library/Android/sdk/platform-tools/adb`，是因为系统 `PATH` 里默认没有配 Android SDK 路径。

可以在 `~/.zshrc` 里加一行，以后直接用 `adb`：

```bash
export PATH="$PATH:$HOME/Library/Android/sdk/platform-tools"
```

---

## 10. JDK 版本要求

### 结论

| | |
|--|--|
| 最低要求 | JDK 17 |
| 推荐 | Android Studio 自带的 JDK 21，无需单独安装 |
| 当前状态 | ✅ 已满足（Android Studio 自带 JDK 21.0.8） |

**不能用 JDK 8 或 JDK 11**，本项目用的 Gradle 8.6 要求 JDK 17+，低版本会在启动 Gradle 时直接报错。

### 配置来源

`android/app/build.gradle` 主模块明确声明：

```groovy
sourceCompatibility JavaVersion.VERSION_17
targetCompatibility JavaVersion.VERSION_17
```

根目录 `android/build.gradle` 里针对第三方依赖库有一段 `jvmTarget = "1.8"` 的配置，但那是给依赖库模块设置的字节码兼容级别，**不代表可以用 JDK 8 来运行**。

### 为什么用 Android Studio 自带的 JDK

你的 Mac 系统没有单独安装 JDK，但 Android Studio 自带了一个完整的 JDK（位于 `Android Studio.app/Contents/jbr`，版本 21.0.8）。

今天运行 `sdkmanager` 时也是手动指定了这个路径：

```bash
JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home" \
  ~/Library/Android/sdk/cmdline-tools/latest/bin/sdkmanager "cmake;3.18.1"
```

Gradle 构建时会自动找到 Android Studio 的 JDK，无需额外配置。

---

## 附录：常用命令速查

```bash
# 查看已连接设备
~/Library/Android/sdk/platform-tools/adb devices

# 运行到真机
fvm flutter run -d <设备ID>

# 安装 CMake 3.18.1（首次配环境用）
JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home" \
  ~/Library/Android/sdk/cmdline-tools/latest/bin/sdkmanager "cmake;3.18.1"

# 初始化子模块
git submodule update --init --recursive

# 获取 Flutter 依赖
fvm flutter pub get

# 重新生成所有代码（改了模型/接口后执行）
fvm flutter pub run build_runner build --delete-conflicting-outputs

# 代码静态检查
fvm flutter analyze
```
