### 技术设计文档：任务 Shapefile 导出产量/湿度/作物属性

> 需求来源：`Shapefile导出产量湿度需求简要说明.md`  
> 代码实现位置：`ShapeFileStrategy.exportFile` 及其内部 `exportTaskByGeoLine`、`exportTaskByGeoPoint`（`fjgis` 模块）  
> 底层库：GDAL/OGR Java 绑定（`org.gdal.ogr.*`），通过 `ShapeUtil` 做封装。

---

## 一、功能与总体设计

- **功能目标**  
  在现有任务数据 Shapefile 导出能力基础上：
  - 当**产量/湿度监测开关 = ON** 时，任务数据按**点图层**导出，每个作业点一条记录，写入经纬高 + 产量 + 湿度 + 作物等属性；
  - 当**产量/湿度监测开关 = OFF 或获取失败** 时，保持原有**线图层（MultiLineString）导出逻辑**与字段结构不变。

- **设计要点**
  - 导出入口保持不变：`ShapeFileStrategy.exportFile(Node<String, FileNode> node, boolean containsTails)`；
  - 仅在 `bean.getType() == TYPE_TASK_DATA` 时引入“点/线模式”切换，其余类型（边界、基准线）不受影响；
  - 使用 GDAL/OGR 的**几何类型**区分模式：
    - 线图层：`wkbMultiLineStringZM`；
    - 点图层：`wkbPoint25D`；
  - 字段命名与类型稳定，对外 Shapefile 字段作为**数据契约**暴露给第三方 GIS / 分析工具。

---

## 二、接口输入 / 输出说明

### 1. 入口方法：`ShapeFileStrategy.exportFile`

```java
GisResult<String> exportFile(Node<String, FileNode> node, boolean containsTails)
```

#### 1.1 输入（Inputs）

- **显示输入**
  - `node: Node<String, FileNode>`
    - `node.bean: FileNode`
      - `type`: 文件节点类型，关键取值：
        - `TYPE_TASK_DATA`：任务数据（本需求仅处理该类型）；
        - 其他：边界、基准线等。
      - `sourceType` / `sourceContent`：数据来源信息，用于数据库查询。
    - `node.id`：任务类型或业务主键 ID 字符串；
    - `node.pId`：上层节点 ID（包含田块名等信息，用于推导 `tempFieldName`）。
    - `node.name`：展示用任务名称（作为输出文件名的一部分）。
  - `containsTails: boolean`  
    - 现有逻辑中该参数未参与任务数据导出模式选择，本需求不变更其含义。

- **隐式输入（依赖环境 / 全局配置）**
  - **存储路径**
    - `GisModuleManager.get().getUsbIntentPath()`：当前 U 盘挂载路径；
    - `GisFileUtil.USB_PATH_SEARCH`：导出目录占位路径，用于兼容不同设备路径。
  - **数据库与业务模块**
    - `AppDatabase.fieldDao()/workTypeDao()/...`：田块、任务类型、消息等；
    - `GisModuleManager.get().getEnabledTaskList(taskTypeID, node.getName())`：过滤后的启用任务列表；
    - `TransmissionDataUtil.getRoutesFromWorkPointsNewBean(...)`：将作业点数据转换为轨迹段集合。
  - **产量/湿度监测开关**
    - `YieldManager.getInstance().isYieldMonitorOpen()`：是否开启产量/湿度监测；
    - `YieldManager.getInstance().getDataBean().getCropType()`：当前作物类型 ID；
    - `CropType.fromId(...)`：将作物类型 ID 映射为可读名称。
  - **GDAL/OGR 及封装工具**
    - `ShapeUtil`：封装 GDAL 驱动、数据集和图层创建逻辑；
    - `org.gdal.ogr`：`Layer`、`Feature`、`Geometry`、`ogrConstants` 等。

#### 1.2 输出（Outputs）

- **返回值：`GisResult<String>`**
  - `code`：
    - `GisResult.RESULT_SUCCESS`：导出成功；
    - 其他 / 默认：导出失败。
  - `data`：
    - 成功时：导出的 Shapefile 主文件路径（`pathname`，即 `.shp` 文件完整路径）；
    - 失败时：为空字符串或未设置。

- **文件输出**
  - **物理文件集合（Shapefile 标准）**：
    - 至少包含：`xxx.shp`（几何）、`xxx.dbf`（属性）、`xxx.shx`（索引），可选 `xxx.prj`（投影）；
  - **目录结构**（任务数据）：
    - `<USB>/FJD/GIS_EXPORT/<Client>/<Farm>/<Field>/<TASK>/<TaskName>.shp`。
  - **内容差异**：
    - 开关 OFF：几何类型为 `MultiLineString`，属性字段为现有任务统计字段；
    - 开关 ON：几何类型为 `Point25D`，属性字段包含新增的产量、湿度、作物等点级字段。

---

## 三、核心流程与模式切换

### 1. 导出入口流程（`exportFile`）

1. 校验 `node.bean` 是否为空，为空则直接返回空结果。
2. 基于 U 盘路径、客户/农场/田块信息拼接 `pathname` 与 `fileName`。
3. 根据 `bean.getType()` 分支：
   - `TYPE_BOUNDARY`：调用 `exportBoundary(...)`；
   - `TYPE_TASK_DATA`：
     1. 设置 `fileName = ShapeUtil.LAYER_NAME_TASKDATA`；
     2. 依据路径规则构造任务数据导出路径 `pathname`；
     3. 调用 `YieldManager.getInstance().isYieldMonitorOpen()`：
        - `true` → 调用 `exportTaskByGeoPoint(...)`（点图层 + 产量/湿度/作物）；
        - `false` → 调用 `exportTaskByGeoLine(...)`（线图层 + 聚合统计）。
   - 其他类型：调用 `exportGuideLine(...)`。

### 2. 线图层导出（开关 OFF：`exportTaskByGeoLine`）

- 使用 GDAL 几何类型 `wkbMultiLineStringZM`（多条带 Z 的 LineString）：
  - `Geometry geometryAll = new Geometry(ogrConstants.wkbMultiLineStringZM);`
- 对每个任务数据（`TaskDataBean`）：
  - 获取对应作业点集 `WorkPointsNewBean`；
  - 通过 `TransmissionDataUtil.getRoutesFromWorkPointsNewBean(...)` 拆分为多条轨迹段 `List<List<ILatLng>>`；
  - 每条轨迹段生成一个 `LineString` 几何对象 `wkbLineStringZM` 并加入 `geometryAll`。
- 通过 `CustomAttribute` 汇总面积、里程、开始时间、持续时间、宽度、任务条数等统计信息，序列化为 JSON `custom`；
- 调用 `ShapeUtil.createTaskShapeFile(pathname, fileName, custom)` 创建线图层，内部使用 GDAL 驱动创建数据集和图层；
- 构建单一 `Feature`，设置：
  - `TASK_START_TIME`、`TASK_STATUS`；
  - `WIDTH`（宽度数组字符串）、`TASK_WORK_DURATION`（逗号分隔的持续时长）；
  - `DATE_TIME`、`ID`、`NAME`、`FIELD_NAME`、`FARM_NAME`、`CLIENT_NAME`、`AREA`、`TASK_TYPE`、`TASK_FLAG`；
  - `CUSTOM` 长文本字段；
- 调用 `layer.CreateFeature(featureTask)` 并 `layer.SyncToDisk()`，GDAL 写出 `.shp/.dbf/.shx` 等文件。

### 3. 点图层导出（开关 ON：`exportTaskByGeoPoint`）

- 使用 GDAL 几何类型 `wkbPoint25D`（带 Z 值的点）：
  - `Layer layer = ShapeUtil.createTaskShapeFile(pathname, fileName, custom, ogrConstants.wkbPoint25D);`
- 对每个任务数据 `TaskDataBean`：
  - 获取 `WorkPointsNewBean` 和对应轨迹段集合 `LSGList`；
  - 更新 `CustomAttribute` 中的面积、里程、开始时间、持续时间、任务条数、作业宽度等统计信息，与线图层结构保持一致；
  - 遍历每条轨迹段、每个点 `ILatLng latLng`：
    - 经纬高：`lon`、`lat`、`alt`；
    - 产量：`yield = getYieldForPoint(latLng)`（`LatLngTrx` 时取 `getYield()`，否则 0.0）；
    - 湿度：`moist = getMoistureForPoint(latLng)`（`LatLngTrx` 时取 `getMoisture()`，否则 0.0）；
    - 作物类型：`CropType.fromId(YieldManager.getInstance().getDataBean().getCropType()).getDisplayName()`；
    - 构造 GDAL 点几何：`Geometry point = new Geometry(ogrConstants.wkbPoint25D); point.AddPoint(lon, lat, alt);`；
    - 创建 `Feature` 并设置字段：
      - 空间字段：`LONGITUDE`、`LATITUDE`、`ALTITUDE`；
      - 新增业务字段：`YIELDVALUE`（产量）、`HUMIDITY`（湿度）、`CROPTYPE`（作物）、`TASKINDEX`（任务/轨迹索引）；
      - 任务字段：`TASK_START_TIME`、`TASK_STATUS`、`WIDTH`、`TASK_WORK_DURATION`；
      - 元数据：`DATE_TIME`、`ID`、`NAME`、`FIELD_NAME`、`FARM_NAME`、`CLIENT_NAME`、`AREA`、`TASK_TYPE`、`TASK_FLAG`；
      - `CUSTOM`：写入统计 JSON；
    - 调用 `layer.CreateFeature(feature)` 写入，并释放 `feature` 与 `point` 对象；
- 所有点写入完成后，调用 `layer.SyncToDisk()` 落盘。

---

## 四、输入 / 输出摘要（对接 PRD 与测试）

### 1. 输入（整体视角）

- **业务输入**
  - 当前选中的农场、田块、任务类型/任务；
  - 系统产量/湿度监测开关状态；
  - 设备已挂载可写 U 盘。
- **数据输入**
  - DB 中的田块、任务类型、任务数据（含作业点）、边界/基准线数据；
  - 实时/历史产量与湿度采集数据（`LatLngTrx`）。
- **配置与依赖**
  - Shapefile 字段定义与 GDAL/OGR 运行环境。

### 2. 输出（整体视角）

- **函数返回**
  - `GisResult<String>`：`code = RESULT_SUCCESS` 表示导出成功，`data` 为 `.shp` 主文件路径。
- **物理文件**
  - `<USB>/FJD/GIS_EXPORT/.../<TaskName>.shp` 及对应 `.dbf/.shx/.prj`。
- **内容特性**
  - 开关 OFF：几何为 `MultiLineString`，仅导出任务聚合统计字段；
  - 开关 ON：几何为 `Point25D`，除保留任务/田块元数据和统计 JSON 外，新增点级 **产量 (`YIELDVALUE`)**、**湿度 (`HUMIDITY`)**、**作物 (`CROPTYPE`)**、**任务索引 (`TASKINDEX`)** 等字段。

