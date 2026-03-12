#technical_solution.md（项目开发规范）

本规范为 handgis 项目开发规范的**唯一正式版本**，以本 skill  为准。

---

## 前置条件

1. 这是一个Android RTK 测量软件，主要用Java语言，以Android资深专家、GIS资深专家、CAD资深专家、传感器（接收机、IMU控制资深专家身份执行任务。
2. 代码需向下兼容到android8.0。
3. 谨慎执行编程，自动运行./gradlew app:clean app:assembleTrionDebug 检查并修复问题，确保最终编译能够通过。

## 架构原则

项目采用**分层模块化架构**，每层独立但通过接口协作，从上到下分为以下四层：

### 1. 显示层（Presentation Layer）
**路径**: `com.fj.handgis.mvvm`
**架构模式**: MVVM（Model-View-ViewModel）

**核心组件**:

| 组件 | 说明 |
|------|------|
| **fragment** | UI 渲染（Activity/Fragment/自定义 View），只负责布局、绑定 ViewModel 的 LiveData、转发用户操作到 ViewModel，不写业务逻辑。 |
| **IXXXViewModel** | ViewModel 的接口：暴露「UI 状态」的 LiveData getter 与「UI 事件」的 void 方法；View 只依赖此接口。 |
| **IXXXModel** | 实体对象|
| **viewmodel** | ViewModel 实现，负责 UI 逻辑处理 |
| **adapter** | RecyclerView 适配器 |
| **base** | 基础组件（BaseFragment、BaseAdapter 等）|
| **activity** | Activity 实现 |


**数据流**:
- **数据下推**: Repository（LiveData）→ ViewModel 订阅并映射为 UIStateBean → `postValue` 到 MutableLiveData → View 订阅并调用 `updateXxx(state)` 更新 UI。
- **事件上抛**: View 内用户操作 → 调用 `viewModel.onXxxClicked()`（UI 事件）→ ViewModel 内调用 `mCallback.onXxx()` → 宿主处理（如弹窗、导航）。

**包与文件约定**（以 `imagemeasure` 为例）:
- 功能子包内：`IXXXViewModel`、`IXXXCallback`、`XXXViewModel`、`XXXView`、`XXXRepository`（可选）。
- 状态类统一放在同包下 `uistate/`：如 `ImageMeasureUiState`。
- Model 类放在 `model/` 子包。
- 工具类放在 `util/` 子包。
- 事件类放在 `event/` 子包。

**参考实现**: `com.fj.handgis.mvvm.fragment.imagemeasure`（ImageMeasureFragment、ImageMeasureViewModel、model/*、util/*）。

**职责**:
- 处理用户界面和交互
- 管理 UI 状态（通过 ViewModel + Model）
- 响应用户事件（通过 IXXXViewModel 事件方法 + IXXXCallback）

---

### 2. 业务逻辑层（Domain/Business Layer - 可选）
**路径**: `com.fj.handgis.module`
**核心组件**:
- **业务模块**: 各功能模块的业务逻辑实现
  - `akg/`: 姿态角标相关功能
  - `road/`: 道路设计相关功能
  - `receiverconnect/`: 接收机连接功能
  - `receiversetting/`: 接收机设置功能
  - `survey/`: 测量相关功能
  - `giscollection/`: GIS采集功能
  - `drawing/`: 绘图功能
  - `line/`: 线路相关功能
  - `surface/`: 面相关功能
  - `project/`: 项目管理功能
  - `config/`: 配置管理功能
  - `cloud/`: 云服务功能
  - `bluetooth/`: 蓝牙功能
  - `wifimanger/`: WiFi管理功能
  - `server/`: 服务器功能
  - `coordiante/`: 坐标相关功能
  - `track/`: 轨迹记录功能
  - `ppk/`: PPK后处理功能
  - `lidar/`: 激光雷达功能
  - `exportimport/`: 导入导出功能
  - 等等...
**职责**:
- 封装核心业务规则
- 提供可复用的业务逻辑
- 协调多个Repository的数据操作

---

### 3. 数据层（Data Layer）
**路径**: `com.fj.handgis.db`, `com.fj.handgis.data`
**核心组件**:
- **com.fj.handgis.db.dao.**: 数据访问对象
  - 如：CodeMainDao、CoordinateDao、ProjectDao、LineDao、AreaByBoundaryPointDao 等
  - 定义数据获取规范
- **com.fj.handgis.db.model.**: 数据实体模型
  - `area/`: 面相关数据模型
  - `construction/`: 工程相关数据模型
  - `config/`: 配置相关数据模型
  - `share/`: 分享相关数据模型
  - `surveydraw/`: 测绘相关数据模型
  - `giscollection/`: GIS采集数据模型
  - `iotmodel/`: IOT数据模型（含cloud子包）
  - 等等...
- **com.fj.handgis.db.converter.**: 类型转换器
- **com.fj.handgis.db.boundary.**: 边界相关
**数据源（Data Sources）**:
- **Local（本地数据源）**:
  - `Room Dao`: 数据库操作
  - `File System`: 文件系统（GIS数据、CAD文件、影像数据等）
- **Remote（远程数据源）**:
  - `OkHttp`: HTTP网络请求（位于 `com.fj.handgis.http`）
  - `MQTT`: 消息队列通信（位于 `com.fj.handgis.mqtt`）
  - `AndServer`: HTTP服务器（用于设备间通信）
- **Memory（内存数据源）**:
  - `DataStore`: 轻量级存储
  - `Memory Object Pool`: 内存对象池
- **External（外部数据源）**:
  - `System Broadcast`: 系统广播（位于 `com.fj.handgis.module.broadcastreceiver`）
  - `Other Devices`: 其他设备（接收机、IMU、激光雷达等）
  - `Bluetooth`: 蓝牙数据（位于 `com.fj.handgis.module.bluetooth`、`blemanger`）
  - `WiFi`: WiFi数据（位于 `com.fj.handgis.module.wifimanger`）
  - `Serial Port`: 串口数据（位于 `com.fj.handgis.module.external`）
  - `OTG`: USB设备数据（OTG功能）
**职责**:
- 管理数据获取、缓存和持久化
- 提供统一的数据访问接口
- 协调多个数据源

---

### 4. 集成层（Base Layer）
**路径**: `com.fj.handgis` 根包下的各类通用模块
**核心组件**:
- **constants/**: 常量定义
  - `config/`: 配置常量
  - `enums/`: 枚举定义
  - `receiver/`: 接收机相关常量
  - `FunctionConstant.java`: 功能点常量定义
  - `CoordinateConstant.java`: 坐标常量
  - `UrlConstant.java`: URL常量
  - 等等...
- **custom/**: 自定义UI组件
  - `dialog/`: 自定义对话框
  - `popup/`: 自定义弹窗
  - `view/`: 自定义视图组件
    - `mapview/`: 地图视图
    - `colorpicker/`: 颜色选择器
    - `loadmore/`: 加载更多组件
    - `recyclerview/`: RecyclerView组件
    - 等等...
  - `gis/`: GIS相关组件
  - `other/`: 其他自定义组件
- **util/**、**utils/**: 工具类
- **uiutils/**: UI工具类
- **data/**: 数据处理相关
- **coordsys/**: 坐标系统相关
- **protocol/**: 协议相关
- **oda/**: ODA相关
- **oem/**: OEM配置相关
- **ecw/**: ECW图像格式支持
- **geotiff/**: GeoTIFF格式支持
- **wfs/**、**wms/**: Web地图服务
- **backcliprtk/**: RTK后台处理
- **vlc/**: VLC媒体播放相关
**职责**:
- 提供通用技术支持（非业务相关）
- 封装可复用的基础组件
- 统一网络、日志、权限等基础功能

---

## 项目构建配置

### 版本信息
- **compileSdk**: 33
- **minSdk**: 23 (Android 6.0)
- **targetSdk**: 34
- **Java版本**: Java 8 (VERSION_1_8)

### 产品变体
| 变体 | ApplicationId | 说明 |
|------|---------------|------|
| trion | 默认 | 全功能版本 |
| google | - | Google Play版本 |
| navmopo | com.navmopo.navsurvey | NavMoPo品牌版本 |
| sma | com.sma.smasurvey | SMA品牌版本 |
| smart | com.newdi.SmartPoint | Smart品牌版本 |
| hiroCam | com.hiroCam.hirosurvey | HiroCam品牌版本 |

### 编译指令
```bash
# 清理并编译debug版本
./gradlew app:clean app:assembleTrionDebug

# 清理并编译release版本
./gradlew app:clean app:assembleTrionRelease

# 编译指定变体
./gradlew app:clean app:assemble{Flavor}Debug
```

---

## 关键依赖

### FJ Dynamics 内部库
| 库名 | 版本 | 说明 |
|------|------|------|
| fjlog | 1.0.6 | 日志库 |
| fjthread | 1.0.10 | 线程库 |
| fjcommon | 1.5.43 | 通用库 |
| protocollibrary | 2.0.2.5 | 协议库 |
| fjconstructiontools | 1.0.5 | 工程工具库 |
| FJCoordSystem | 1.3.1.5 | 坐标系统库 |
| FJCoordSystemCalc | 1.0.2 | 坐标计算库 |
| FJConstructionGisParser | 1.1.1 | GIS解析库 |
| r2112_earthwork_calculation | 2.0.7.3 | 土方计算库 |
| r2112_road_design | 1.1.8.4.8.3 | 道路设计库 |
| video_codec | 1.0.3 | 视频编解码库 |
| parsenmea | 1.0.2-SNAPSHOT | NMEA解析库 |
| fjdepute | 1.0.4 | 地图相关 |

### 第三方库
| 库名 | 版本 | 说明 |
|------|------|------|
| Room | 2.3.0-alpha02 | 数据库 |
| LiveData/ViewModel | androidx | MVVM组件 |
| OkHttp | 4.9.3 | 网络请求 |
| Retrofit | 2.9.0 | REST API |
| Gson | 2.10.1 | JSON解析 |
| Glide | 4.15.1 | 图片加载 |
| XPopup | 2.10.0 | 弹窗库 |
| XXPermissions | 18.6 | 权限管理 |
| FastBle | 2.4.0 | 蓝牙库 |
| ArcGIS Android | 100.15.1 | GIS地图引擎 |
| JTS | 1.19.0 | 空间计算库 |
| MQTT | 1.3.3 | MQTT客户端 |

---

## 功能模块分类

### 项目管理（PROJ_）
- 项目管理、坐标系管理、编码管理、坐标库、线库、面库、CAD库、图像库、导入导出、道路编辑

### 设置（SET_）
- 通信设置、移动站设置、基准站设置、通用设置、设备信息、NMEA设置、静态模型、接收机关机/重启、校正、配置列表、外置电台、轨迹记录

### 测量（MEASURE_）
- 点测量、点放样、线放样、道路放样、区域放样、点校正、边坡、基站移动、CAD放样、CAD编辑、连续点测量、控制点测量、影像测量、点吊装、测绘放样、Trion扫描、新点校正、AKG、平坦地面、GIS采集、管线测量、行业应用、线导航

### 工具（TOOL_）
- 土方计算、坐标转换、面积计算、电离层预测、COGO、AI串口、RSSI

---

## 编码规范

### 命名约定
1. **包名**: 全小写，使用点分隔
2. **类名**: 驼峰命名法，首字母大写
3. **方法名**: 驼峰命名法，首字母小写
4. **常量**: 全大写，下划线分隔
5. **变量**: 驼峰命名法，首字母小写

### MVVM 层次约定
1. **Fragment/Activity**: 只负责UI渲染和事件转发
2. **ViewModel**: 处理UI逻辑，不持有View引用
3. **Dao**: 只负责数据访问
4. **Module/Service**: 业务逻辑实现

### 注释规范
- 公开API必须添加JavaDoc注释
- 复杂逻辑添加行内注释说明
- TODO/FIXME标记待办事项

---

## 测试与验证

### 编译检查
每次修改代码后需执行:
```bash
./gradlew app:clean app:assembleTrionDebug
```

### 兼容性要求
- 最低支持 Android 8.0 (API 26)
- 需在真实RTK接收机上测试
- 关键功能需多品牌接收机测试
