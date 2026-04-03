# 跨层通信技术解析：Flutter → Android → C/C++

> 本文档基于 ArkLink Digger 项目实际代码，分两个案例讲解跨层通信机制：
> - **案例一**：Flutter ↔ Android（以 GNSS 星空图数据为例，基于 Pigeon）
> - **案例二**：Android ↔ C/C++（以挖机铲斗坐标计算为例，基于 JNI）
>
> 撰写日期：2026-03-25

---

## 案例一：Flutter ↔ Android（Pigeon 通信）

### 1.1 整体架构

本项目使用 **Pigeon** 作为 Flutter 与 Android 之间的通信框架。核心思想是：**先写一份接口定义文件，由工具自动生成两端代码**，省去手写 MethodChannel 字符串，同时获得编译期类型安全。

```
开发者只维护一个文件
         │
         ▼
pigeons/gnss_data_api.dart          ← Pigeon 源定义（接口 + 数据结构）
         │
   run_pigeon.sh
         │
         ├──▶  lib/native/gnss_data_api.g.dart        ← Flutter 侧自动生成代码
         └──▶  android/.../FJDGnssDataApi.java         ← Android 侧自动生成代码
```

### 1.2 接口定义（pigeons/gnss_data_api.dart）

这个文件是双方的"合同"，定义了数据结构和方法签名：

```dart
// 数据结构：单颗卫星信息
class GnssSatelliteInfoDto {
  int? gnssType;    // 0=GPS 1=GLONASS 2=BDS 3=GALILEO 4=QZSS
  int? prn;         // 卫星编号
  int? azimuth;     // 方位角
  int? elevation;   // 仰角
  int? bestSnr;     // 最强信噪比
  List<GnssSatelliteFrequencyDto?>? frequencies; // 多频段数据
}

// @HostApi 表示"Android 实现，Flutter 调用"
@HostApi()
abstract class GnssServiceApi {
  GnssSkyPlotDataDto getSkyPlotData();      // Flutter 拉取缓存数据
  void setSatelliteTrackFilter(...);        // Flutter 设置卫星过滤
  void startListening();                    // Flutter 通知 Android 开始监听
  void stopListening();                     // Flutter 通知 Android 停止监听
}
```

`@HostApi` 的语义：**Android 是 Host（主人），负责实现；Flutter 是调用者**。

### 1.3 Android 侧实现（GnssServiceApiImpl.java）

Android 实现接口，处理真实硬件数据，采用"Android 侧推数据到缓存，Flutter 侧拉缓存"的设计：

```
GNSS 硬件/板卡
      │ NMEA 协议（GSV 语句）
      ▼
ReceiverDataService          ← 解析 NMEA，维护 OnGsvListener 回调列表
      │
      │  M925 私有协议（多频段，优先级更高）
      ▼
ResolveDataManager           ← 解析 M925，维护 OnReceiverSignalListener
      │
      ▼
GnssServiceApiImpl           ← 桥接层
  volatile cachedSkyPlot     ← volatile 保证多线程可见性的缓存
```

关键设计点：
- `startListening()` 被调用后才注册 GSV 和 M925 两个监听器（按需监听，避免后台资源消耗）
- 监听器回调在硬件数据线程写入 `volatile cachedSkyPlot`
- `getSkyPlotData()` 直接返回缓存，不做任何耗时操作，调用方不会被阻塞

### 1.4 注册到 FlutterEngine

在 `FlutterEngineManager` 初始化阶段：

```java
GnssServiceApiImpl.registerWith(flutterEngine.getDartExecutor().getBinaryMessenger());
```

内部调用 Pigeon 生成的 `setUp(messenger, instance)`，在 `BinaryMessenger` 上注册命名 Channel，把该 Channel 上的消息路由到对应方法。

### 1.5 Flutter 侧调用（satellite_info_tab.dart）

```dart
final GnssServiceApi _api = GnssServiceApi();   // Pigeon 生成的 Stub

void initState() {
  _api.startListening();   // 跨语言调用，通知 Android 开始收集数据
  _startPolling();
}

// 每秒定时拉取（拉模型）
Timer.periodic(Duration(seconds: 1), (_) {
  final data = await _api.getSkyPlotData();  // 返回 GnssSkyPlotDataDto
  _updateSatelliteData(data);                 // 仅数据变化时更新 ValueNotifier
});

void dispose() {
  _api.stopListening();   // 页面退出，通知 Android 移除监听器释放资源
}
```

### 1.6 完整数据流

```
GNSS 硬件
  │ NMEA / M925
  ▼
ReceiverDataService / ResolveDataManager
  │ 回调（数据线程）
  ▼
GnssServiceApiImpl.cachedSkyPlot  ←── volatile 写
  │
  │  Pigeon Channel（BinaryMessenger）
  │  ← getSkyPlotData() ← Timer.periodic(1s)
  ▼
GnssServiceApi（gnss_data_api.g.dart 生成代码）
  │ async/await
  ▼
satellite_info_tab.dart
  │ ValueNotifier + ValueListenableBuilder
  ▼
SkyPlotPainter（CustomPaint）+ 卫星列表
```

### 1.7 为什么用 Pigeon 而不直接用 MethodChannel？

| 维度 | MethodChannel（原始方式） | Pigeon |
|------|--------------------------|--------|
| 类型安全 | 运行时 dynamic，容易拼错方法名 | 编译期检查，接口定义即文档 |
| 代码量 | 双端各自手写解析逻辑 | 自动生成，只需维护定义文件 |
| 重构成本 | 改方法名需要两端同步手改 | 改定义文件后重新生成即可 |
| 调试体验 | 错误提示含糊（method not found） | 编译报错，定位清晰 |

Pigeon 定义文件位于 `pigeons/`，生成脚本为根目录的 `run_pigeon.sh`。

---

## 案例二：Android ↔ C/C++（JNI 通信）

### 2.1 整体架构：三层调用链

```
Flutter（Dart）
      │  Pigeon / MethodChannel
      ▼
Android（Java）
      │  JNI（Java Native Interface）
      ▼
C/C++（.so 动态库：libFJDiggerAlgorithm.so）
      │  纯函数调用
      ▼
算法核心逻辑（矩阵变换、空间几何、运动学正算…）
```

本案例以**挖机姿态正算（`ESEGEDSBGeoCompute`）**为例：给定 GNSS 坐标、臂架角度、机构尺寸，计算铲尖三维坐标。这是 Digger 引导系统的核心计算路径。

相关文件：
- `android/excavator/module_algo_jni/src/main/java/com/fj/construction/algo/digger/DiggerAlgoNative.java`
- `android/excavator/module_algo_jni/src/main/cpp/src/digger_algo_native.cpp`
- `android/excavator/module_algo_jni/src/main/cpp/include/jni_helper.h`

### 2.2 第一步：加载 .so 库

```java
// DiggerAlgoNative.java
static {
    System.loadLibrary("FJDiggerAlgorithm");  // 加载 libFJDiggerAlgorithm.so
}
```

`static {}` 在类第一次被使用时执行，JVM 把 `.so` 文件从 APK 中映射到内存，后续所有 `native` 方法都走这个库。

### 2.3 第二步：声明 native 方法

```java
// Java 侧只有声明，方法体在 C++ 里
public static native GeoComputeOutputData ESEGEDSBGeoCompute(GeoComputeInputData inputData);
```

`native` 关键字告诉 JVM：这个方法的实现在原生库中。编译器不要求提供方法体，运行时由 JNI 机制链接到 `.so` 中的对应函数。

### 2.4 第三步：JNI 函数命名规则（最关键）

C/C++ 中对应函数名必须严格遵守：

```
Java_<包名（. 换 _）>_<类名>_<方法名>
```

因此 `com.fj.construction.algo.digger.DiggerAlgoNative.ESEGEDSBGeoCompute` 对应：

```cpp
extern "C"                  // 禁止 C++ name mangling，保持函数名原样
JNIEXPORT jobject JNICALL   // JNIEXPORT/JNICALL 是平台相关的导出宏
Java_com_fj_construction_algo_digger_DiggerAlgoNative_ESEGEDSBGeoCompute(
    JNIEnv *env,        // JNI 环境指针，操作 Java 对象的唯一入口
    jclass clazz,       // 调用者的 Class 对象（static 方法用 jclass）
    jobject jobj_input  // Java 侧的 GeoComputeInputData 对象
) { ... }
```

> `extern "C"` 的必要性：C++ 编译器会把函数名改写成包含参数类型的乱码（name mangling），JNI 需要精确的原始名称才能找到函数，所以必须用 `extern "C"` 关闭这个机制。

### 2.5 第四步：Java 对象 → C++ 基础类型（拆包）

Java 对象（`jobject`）在 C++ 里是不透明指针，必须通过 `JNIEnv` API 反射读取字段。

项目在 `jni_helper.h` 中封装了宏简化操作：

```cpp
// 宏定义：通过字段名反射读取 double 字段
// "D" 是 JNI 类型签名：D=double, I=int, Z=boolean, Ljava/lang/String;=String
#define JNI_GetDoubleField(env, cls, obj, field_name) \
    env->GetDoubleField(obj, env->GetFieldID(cls, #field_name, "D"))

// 类似的：
#define JNI_GetIntField(...)     // 读取 int 字段
#define JNI_GetBooleanField(...) // 读取 boolean 字段
#define JNI_SetDoubleField(...)  // 写入 double 字段
```

实际拆包代码（`digger_algo_native.cpp`）：

```cpp
// 1. 找到 Java 类（全路径，/ 分隔）
jclass jclass_input = env->FindClass(
    "com/fj/construction/algo/digger/bean/easydig/GeoComputeInputData");

// 2. 逐字段反射读取（约 25 个字段）
jdouble dGnssMainX = JNI_GetDoubleField(env, jclass_input, jobj_input, dGnssMainX);
jdouble dGnssMainY = JNI_GetDoubleField(env, jclass_input, jobj_input, dGnssMainY);
jdouble dGnssMainZ = JNI_GetDoubleField(env, jclass_input, jobj_input, dGnssMainZ);
// ... 继续读取臂长、角度等所有输入字段
```

### 2.6 第五步：调用纯 C++ 算法

拆包完成后，组装 C++ 结构体，直接调用算法（此时已完全脱离 JNI 世界）：

```cpp
// 组装 C++ 输入结构体（纯 C++ 类型，与 JNI 无关）
EDSBGeoComputeInputData cppInput(
    dGnssMainX, dGnssMainY, dGnssMainZ,       // 主天线坐标
    dGnssSecondX, dGnssSecondY, dGnssSecondZ, // 副天线坐标
    dLenGN, dLenNZ, dLenZB,                   // 臂架各段长度
    dHeadingAngle,                             // 车身航向角
    // ... 共 25 个参数
);

// 初始化输出结构体（全 NAN，算法负责填写）
EDSBGeoComputeOutputData cppOutput(NAN, NAN, NAN, ...);

// 调用纯 C++ 算法（空间运动学正算，无任何 JNI 代码）
ESEGEDSBGeoCompute(cppInput, cppOutput);
// cppOutput 现在包含：铲尖坐标、各关节点坐标、铲斗到水平面距离…
```

### 2.7 第六步：C++ 结构体 → Java 对象（装包回传）

```cpp
// 1. 找到输出类
jclass jclass_output = env->FindClass(
    "com/fj/construction/algo/digger/bean/easydig/GeoComputeOutputData");

// 2. 找到无参构造方法
//    "<init>" 是 JNI 约定的构造方法名，"()V" = 无参返回 void
jmethodID jmethod_init = env->GetMethodID(jclass_output, "<init>", "()V");

// 3. 在 JVM 堆上新建对象
jobject jobj_output = env->NewObject(jclass_output, jmethod_init);

// 4. 逐字段写入（铲尖左/中/右坐标、各关节点坐标、铲斗高度差…）
JNI_SetDoubleField(env, jclass_output, jobj_output, dBPointX, cppOutput.dBPointX);
JNI_SetDoubleField(env, jclass_output, jobj_output, dBPointY, cppOutput.dBPointY);
// ... 共约 28 个字段

return jobj_output;  // 返回给 Java 调用方
```

### 2.8 两种 JNI 传参风格对比

本项目中 JNI 函数有两种风格，取决于参数复杂度：

**风格 A：拍平传参（参数少，最高效）**

```java
// Java 调用：直接传基础类型
double[] result = DiggerAlgoNative.UMTComputeParallelLineNative(
    lx, ly, lz, midx, midy, midz, rx, ry, rz, lenLR, angle, len);
```

```cpp
// C++ 接收：直接用 jdouble，零反射开销
JNIEXPORT jdoubleArray JNICALL
Java_..._UMTComputeParallelLineNative(JNIEnv *env, jclass clazz,
    jdouble d_point_lx, jdouble d_point_ly, ...) {
    // 计算完成后打包成 jdoubleArray 返回
    double buff[9] = { ... };
    jdoubleArray result = env->NewDoubleArray(9);
    env->SetDoubleArrayRegion(result, 0, 9, buff);
    return result;
}
```

**风格 B：对象传参（参数多，封装性好）**

```java
// Java 调用：传一个封装好的对象
GeoComputeOutputData result = DiggerAlgoNative.ESEGEDSBGeoCompute(inputData);
```

```cpp
// C++ 接收：jobject + 反射逐字段读写（就是 2.5~2.7 节分析的那段代码）
JNIEXPORT jobject JNICALL
Java_..._ESEGEDSBGeoCompute(JNIEnv *env, jclass clazz, jobject jobj_input) {
    // 反射拆包 → 算法调用 → 反射装包
}
```

### 2.9 完整调用链总结

```
Android 业务层（ExcavatorDataManager 等）
  │ 填充 GeoComputeInputData（GNSS 坐标、臂架角度、机构尺寸…）
  ▼
DiggerAlgoNative.ESEGEDSBGeoCompute(inputData)   ← Java native 声明
  │
  │  ① env->FindClass / GetFieldID / GetDoubleField  （反射拆包）
  │  ② 组装 EDSBGeoComputeInputData C++ 结构体
  │
  ▼
ESEGEDSBGeoCompute(cppInput, cppOutput)           ← 纯 C++ 算法
  │    矩阵变换 / 四连杆正算 / 坐标系旋转…
  ▼
edsbGeoComputeOutputData（铲尖 L/中/R 点坐标等）
  │
  │  ③ env->NewObject / SetDoubleField  （反射装包）
  │
  ▼
GeoComputeOutputData（Java 对象，返回给调用方）
  │ 经 Pigeon 传给 Flutter
  ▼
屏幕上显示铲斗深度引导信息
```

---

## 三层通信对照表

| 层次 | 通信机制 | 类型安全 | 出错时机 | 本项目工具/文件 |
|------|---------|---------|---------|--------------|
| Flutter ↔ Android | Pigeon | 编译期 | 编译报错 | `pigeons/*.dart` + `run_pigeon.sh` |
| Android ↔ C/C++ | JNI | **运行时** | 运行时 crash | `DiggerAlgoNative.java` + `digger_algo_native.cpp` |
| C++ ↔ 算法库 | 直接函数调用 | 编译期 | 编译报错 | `fjesexcavatorguidedalgorithm.h` 等头文件 |

JNI 是三层中**最脆弱的一环**：
- 函数命名写错 → 运行时找不到符号（`UnsatisfiedLinkError`）
- 字段名拼错 → `GetFieldID` 返回 null，`GetDoubleField` crash
- 类型签名写错（`"D"` vs `"I"`） → 读取错误内存数据

这也是项目封装 `jni_helper.h` 宏的原因：用宏把字段名和签名字符串绑定在一起，至少做到不会字段名和签名分离导致的隐性 bug。

---

## 附录：JNI 类型签名速查

| Java 类型 | JNI 签名 | C++ 类型 |
|-----------|---------|---------|
| `double` | `"D"` | `jdouble` |
| `int` | `"I"` | `jint` |
| `boolean` | `"Z"` | `jboolean` |
| `double[]` | `"[D"` | `jdoubleArray` |
| `String` | `"Ljava/lang/String;"` | `jstring` |
| 自定义类 | `"Lcom/pkg/ClassName;"` | `jobject` |
| 无返回值 | `"V"` | `void` |
