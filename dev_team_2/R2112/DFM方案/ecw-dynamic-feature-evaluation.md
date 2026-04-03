# ECW Dynamic Feature Module 评估

## 1. 结论

ECW 相关功能适合优先尝试做成 Dynamic Feature Module。  
相比“整套 GDAL 能力”整体拆分，ECW 的功能边界更集中，业务入口更少，作为试点模块更稳。

结论细化如下：

- 适合做 Dynamic Feature
- 更适合先做 `ECW Feature`，而不是直接做“全量 GDAL Feature”
- 推荐先做 `install-time` 或受控灰度版本
- 稳定后再升级为 `on-demand`

## 2. 为什么 ECW 更适合单独拆

### 2.1 功能边界集中

ECW 的核心实现主要集中在以下文件：

- `app/src/main/java/com/fj/handgis/ecw/ECWFileManager.java`
- `app/src/main/java/com/fj/handgis/ecw/EcwRasterLayer.java`
- `app/src/main/java/com/fj/handgis/ecw/WKT.java`

业务入口也比较集中：

- `app/src/main/java/com/fj/handgis/mvvm/viewmodel/arcgis/ArcgisMapBaseViewModel.java`
- `app/src/main/java/com/fj/handgis/mvvm/fragment/survey/AddWmsServiceFragment.java`

这和 SHP/KML/GML/DXF 那类分散在多个 ViewModel、工具类、导入导出链路中的 GDAL 使用场景不一样。

### 2.2 是典型的可选重功能

ECW 功能有几个典型特征：

- 依赖 native
- 只在外部影像底图场景下使用
- 不是应用启动必需功能
- 用户感知明确，可以接受“首次使用时安装模块”

这类能力天然适合 Dynamic Feature。

### 2.3 业务入口容易拦截

当前 ECW 主要由用户主动触发：

- 添加 ECW 底图
- 打开已保存的 ECW 图层

这意味着可以在入口前统一做：

- feature 是否已安装检查
- 安装流程
- 安装失败提示
- 重试逻辑

相比一些启动即用、页面初始化即依赖的能力，ECW 更容易接入动态安装流程。

## 3. 当前代码现状

### 3.1 直接引用位置

主要引用点如下：

- `app/src/main/java/com/fj/handgis/mvvm/viewmodel/arcgis/ArcgisMapBaseViewModel.java:1048`
  - 直接 `new ECWFileManager()`
- `app/src/main/java/com/fj/handgis/mvvm/viewmodel/arcgis/ArcgisMapBaseViewModel.java:1049`
  - 调用 `openECWFile(filePath)`
- `app/src/main/java/com/fj/handgis/ecw/EcwRasterLayer.java:25`
  - 调用 `ecwFileManager.generateTile(...)`
- `app/src/main/java/com/fj/handgis/mvvm/fragment/survey/AddWmsServiceFragment.java`
  - 将 ECW 作为用户可选地图类型

### 3.2 native 依赖现状

ECW 当前依赖：

- `app/libs/ecwjp2-jni-release.aar`
- `app/libs/ecwjp2-common-release.aar`
- `app/libs/arm64-v8a/libNCSEcwJNI.so`

另外，`ECWFileManager` 自身还依赖了一部分 GDAL/OSR 能力：

- `org.gdal.gdal.gdal`
- `org.gdal.osr.SpatialReference`
- `org.gdal.osr.CoordinateTransformation`

对应代码位置：

- `app/src/main/java/com/fj/handgis/ecw/ECWFileManager.java:61`
- `app/src/main/java/com/fj/handgis/ecw/ECWFileManager.java:62`
- `app/src/main/java/com/fj/handgis/ecw/ECWFileManager.java:119`
- `app/src/main/java/com/fj/handgis/ecw/ECWFileManager.java:139`

因此，ECW 不是完全独立于 GDAL 的，它属于“ECW + 一小部分坐标转换能力”的组合模块。

## 4. 适合拆，但不建议直接硬迁

虽然 ECW 适合做 Dynamic Feature，但不建议立刻把当前代码原样搬进 DFM。

原因：

1. `:app` 当前直接依赖实现类
2. `ArcgisMapBaseViewModel` 直接 new `ECWFileManager`
3. `ECWFileManager` 内有 native 加载和 GDAL 初始化
4. 还没有安装前置检查和失败回退

如果直接搬，容易出现：

- 编译依赖断裂
- `ClassNotFoundException`
- `UnsatisfiedLinkError`
- 安装前误调用导致崩溃

## 5. 推荐拆分方式

## Phase 1: 先抽接口

建议新增一个 ECW 能力接口层，例如：

```java
public interface EcwService {
    EcwOpenResult open(String filePath);
    byte[] generateTile(String handleId, int zoom, int x, int y);
    void close(String handleId);
}
```

或者更贴近当前结构：

```java
public interface DynamicRasterProviderFactory {
    DynamicTiler createEcwTiler(String filePath);
}
```

原则：

- `:app` 不直接依赖 `ECWFileManager`
- `:app` 不直接 import `org.gdal.*`
- `:app` 不直接调用 `System.loadLibrary`

### 需要优先改造的文件

- `app/src/main/java/com/fj/handgis/mvvm/viewmodel/arcgis/ArcgisMapBaseViewModel.java`
- `app/src/main/java/com/fj/handgis/ecw/EcwRasterLayer.java`
- `app/src/main/java/com/fj/handgis/mvvm/fragment/survey/AddWmsServiceFragment.java`

## Phase 2: 先迁到普通模块

建议先落成普通模块，而不是直接 Dynamic Feature：

- `:ecw-api`
- `:ecw-impl`

其中：

- `:ecw-api` 只放接口和 DTO
- `:ecw-impl` 放 `ECWFileManager`、`EcwRasterLayer`、`WKT` 及相关依赖

这一步的目标是先验证：

- native 是否能正常打包
- `libNCSEcwJNI.so` 是否能正常加载
- GDAL/OSR 的坐标转换依赖是否稳定
- `ArcgisMapBaseViewModel` 能否通过接口正常工作

## Phase 3: 再升级为 Dynamic Feature

在普通模块跑通后，再升级为：

- `:feature_ecw`

建议第一版先做：

- `install-time`

原因：

- 先验证 DFM 打包结构
- 先验证 native 加载
- 先验证运行时类加载

稳定后再切：

- `on-demand`

## 6. 推荐模块边界

### Base 模块保留

- 添加地图入口 UI
- 文件选择页面
- 用户提示和 loading
- feature 安装控制逻辑
- 图层列表与业务状态管理

### ECW Feature 模块承载

- `ECWFileManager`
- `EcwRasterLayer`
- `WKT`
- ECW 解码相关 native 依赖
- GDAL OSR 坐标转换实现

## 7. 风险点

### 7.1 中风险

- ECW 当前依赖 GDAL 的坐标转换，而不是纯 ECW 解码
- 这意味着 feature 中仍要带一部分 GDAL 依赖

### 7.2 高风险

- `System.loadLibrary("NCSEcwJNI")` 在 DFM 中的加载时机
- AAR 内 native 和直接放在 `app/libs` 的 so 是否存在重复或冲突
- 已保存的 ECW 图层在应用重启后重新打开时，若 feature 未安装，恢复逻辑如何处理

### 7.3 产品交互风险

- 用户点击 ECW 图层时如果未安装模块，需要明确提示
- 安装过程如果耗时较长，需要 loading 和取消策略

## 8. 是否值得做

如果目标是控制基础包体积，并把“低频且重”的地图能力拆出去，ECW 是值得优先做的。

原因：

- 功能边界清晰
- 使用频率相对低
- 入口明确
- 收益比高

如果目标是先做一个 Dynamic Feature 试点模块，ECW 的优先级高于“全量 GDAL 模块化”。

## 9. 最终建议

推荐路线：

1. 先把 ECW 从 `:app` 里抽成接口
2. 再做 `ecw-api + ecw-impl`
3. 验证 native 和坐标转换稳定
4. 再升级为 `feature_ecw`
5. 最后视体验决定是否切成 `on-demand`

一句话结论：

ECW 适合做 Dynamic Feature，而且适合作为第一个试点；  
但要先做接口隔离，不能直接把当前实现类硬搬进去。
