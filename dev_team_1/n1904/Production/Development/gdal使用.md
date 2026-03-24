# GDAL 库使用流程（结合本项目 ShapeFileStrategy）

本页把 `new 1.txt` 的 7 条流程，落到项目实际代码调用链上，帮助你理解“从 Driver -> DataSource -> Layer -> Feature -> Geometry -> SyncToDisk”的完整闭环。

## 0. 你在项目里直接用到的是 OGR Java（经 fjshp 封装）

- 你的业务入口类是 `fjgis/src/main/java/com/fjdynamics/fjgis/ShapeFileStrategy.java`
- 该类里真正创建 `Driver/DataSource/Layer/Feature/Geometry` 的底层实现，基本由依赖模块 `fjshp` 的 `com.fjdynamics.shp.ShapeUtil` 封装完成
- 你在业务侧能看到并直接调用的关键落盘动作是：`layer.CreateFeature(...)` + `layer.SyncToDisk()`

## 1. 初始化（GDAL/OGR 初始化）

`new 1.txt` 第 1 条“GDAL 库初始化”对应 Java 绑定常见做法：

- `ogr.RegisterAll()` 或 `gdal.AllRegister()`（注册所有驱动/格式）
- 可选：用 `gdal.SetConfigOption(...)` 处理中文文件名/编码兼容
- （并发注意）GDAL Java bindings 文档建议开启多线程支持配置

在本项目的导出路径里，你通常不直接写这些初始化代码，而是依赖 `fjshp` 内部完成。

## 2. 创建 Driver（驱动/格式）

`new 1.txt` 第 2 条“创建 Driver”对应抽象层：

- 选择驱动：常见如 `ESRI Shapefile`（shp）等
- 再由 Driver 创建 DataSource

在本项目里，Driver 的选择逻辑由 `ShapeUtil.getInstance().create*ShapeFile(...)` 承担。

## 3. 创建 DataSource（数据源）

`new 1.txt` 第 3 条“创建 DataSource”对应：

- Driver -> `CreateDataSource(path)`
- DataSource 管理多个 Layer

在本项目里，DataSource 对象一般不会暴露给 `ShapeFileStrategy`，所以你在业务代码里拿不到 `oDS`。

## 4. 创建 Layer + FieldDefn（表结构）

`new 1.txt` 第 4 条“创建 Layer，并给 Layer 添加 FieldDefn”对应 OGR 的“建表字段”动作：

- `layer.CreateField(...)`（定义字段/列）
- FieldDefn 描述每列的数据类型与名称
- 你可以理解为：OGR shapefile 的 attribute schema

在本项目里，`ShapeUtil.getInstance().createTaskShapeFile(...) / createBoundaryShapeFile(...) / createGuideLineShapeFile(...)` 会完成创建 Layer 与字段定义。

## 5. 创建 Feature + 设置字段（行数据）

`new 1.txt` 第 5 条“创建 Feature，并给 Feature 添加属性值”对应：

- `Feature feature = new Feature(defn)` 或项目封装：`ShapeUtil.getInstance().createFeature(layer)`
- `feature.SetField(fieldName, value)` 写入每列属性

在 `ShapeFileStrategy` 中体现为：

- 先 `Feature featureX = ShapeUtil.getInstance().createFeature(layer)`
- 然后不断 `featureX.SetField(...)`
- 最后 `layer.CreateFeature(featureX)`

## 6. 创建 Geometry + 设置坐标点

`new 1.txt` 第 6 条“创建 Geometry（点/线/面等）”对应：

- 点：`wkbPoint25D` / `wkbPoint`
- 线：`wkbLineStringZM` / `wkbMultiLineStringZM`
- 面：`wkbPolygon` / `wkbMultiPolygon`
- 通过 `AddPoint(...)` 或 `AddGeometry(...)` 组合几何

在 `ShapeFileStrategy` 中你能看到直接构造几何类型，例如：

- `new Geometry(ogrConstants.wkbLineStringZM)`
- `new Geometry(ogrConstants.wkbMultiLineStringZM)`
- `new Geometry(ogrConstants.wkbPoint25D)`

然后通过 `feature.SetGeometry(geometry)` 绑定到 Feature 上。

## 7. Layer 落盘与一致性（SyncToDisk）

`new 1.txt` 第 7 条“Layer 保存 Feature，并通过 layer.syncToDisk 同步到磁盘”对应 OGR：

- `layer.SyncToDisk()`：强制刷写该 layer 的 pending writes

在 `ShapeFileStrategy` 导出里，你看到多处一致的落盘做法：

- `layer.CreateFeature(feature);`
- `layer.SyncToDisk();`

### 为什么这里不调用 oDS.SyncToDisk()？

- 你的业务代码只持有 `Layer layer`，没有持有 `DataSource oDS` 引用（`DataSource` 在 `ShapeUtil` 内部创建，未向外暴露）
- 且 OGR Java 文档说明：`DataSource.SyncToDisk()` 的默认实现会遍历调用各个 layer 的 `SyncToDisk()`，因此只调用 `layer.SyncToDisk()`在语义上是等价的“逐层 flush”
- 更彻底的最终一致性通常依赖关闭/释放 DataSource（例如 `delete()`），但本项目在当前导出路径里由封装层处理生命周期

## 8. 本项目导出入口如何串起来（快速对照）

在 `ShapeFileStrategy#exportFile(...)` 中根据类型选择导出函数：

- 边界：`exportBoundary(...)` -> `createBoundaryShapeFile(...)` -> `createFeature(...)` -> `layer.CreateFeature(...)` -> `layer.SyncToDisk()`
- 任务（线）：`exportTaskByGeoLine(...)` -> `createTaskShapeFile(...)` -> `createFeature(...)` -> `layer.CreateFeature(...)` -> `layer.SyncToDisk()`
- 任务（点）：`exportTaskByGeoPoint(...)` -> `createTaskShapeFile(..., wkbPoint25D)` -> `layer.SyncToDisk()`
- 基准线：`exportGuideLine(...)` -> `createGuideLineShapeFile(...)` -> `layer.SyncToDisk()`

