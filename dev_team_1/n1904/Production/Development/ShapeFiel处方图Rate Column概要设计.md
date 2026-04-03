## 处方图配置技术设计_v2（基于重新解析 Shapefile）

### 1. 背景与目标

- **功能背景**  
  - 见《处方图配置功能定义.md》：为 Shapefile 处方图提供 Rate Column（作业量字段）选择能力，并在切换 Rate Column 时联动更新默认速率、最大值、最小值以及图例与地图渲染。
- **现状**  
  - Shapefile 导入逻辑集中在 `TransmissionDataUtil.copyPrescriptionShapeFile`；  
  - 几何与速率解析由 `GeoShpParser` 完成；  
  - 处方配置界面为 `PrescriptionActivity`，通过 `PrescriptionDataManager` 和 Mapbox 展示处方图与图例。
- **本版设计目标（最新方案）**
  - 在配置阶段按需重新解析 `.shp`，获取属性表与几何（`attributeMap + polygonJsonList`）；  
  - 在 `PrescriptionActivity` 中完成 Rate Column 选择与切换，并通过 `GeoShpParser` 动态重算 `ShpProvider`，更新默认/最小/最大速率与图例，再驱动 Mapbox 重新渲染。

---

### 2. 数据获取方式（配置阶段重新解析 .shp）

#### 2.1 导入阶段（保持现状）

`TransmissionDataUtil.copyPrescriptionShapeFile` 导入 Shapefile 处方时仍然：

- 使用 `shapeFileAll.getAttributeMap()` 和启发式规则选出速率字段，构造 `rateList`；  
- 拆分 `ShpBaseInfo`/`MultiSurfaceJson` 得到 `polygonJsonList`；  
- 通过 `GeoShpParser` 生成 `GeoParseBean` 并用 `GeoUtil.saveParseData2(path, GEO_OBJECT_NAME, geoInfo.getGeoParseBean())` 落盘；  
- 创建 `PrescriptionBean`（保存 `filePath`、`filename`、`parseType` 等基本信息）。

本方案**不对导入逻辑和 `PrescriptionBean` 结构做任何强制扩展**。

#### 2.2 配置阶段重新解析 shapefile

在 `PrescriptionActivity.parseBean(PrescriptionBean bean)` 中，增加对 shapefile 的轻量级重新解析步骤：

1. 获取 shapefile 路径与文件名：

```java
String dirPath = previewBean.getFilePath();  // 内部处方目录，如 /Prescription/Xml/Pres_1/
String shpFileName = ...;                    // 原始 .shp 文件名，导入时可存储在 PrescriptionBean 或通过目录扫描确定
```

2. 使用 Shapefile 解析工具重新解析（可复用 `ShapeFileStrategy.importFile` 中的逻辑，抽出一个“只读属性+几何”的方法）：

```java
ShapeFileAll shapeFileAll =
        ShapeFileStrategy.parseAttributesAndGeometry(dirPath, shpFileName); // 新增/重用的工具方法

Map<String, List<String>> attributeMap = shapeFileAll.getAttributeMap();
List<ShpBaseInfo> shpBaseInfoList = shapeFileAll.getShpBaseInfoList();
List<PolygonJson> polygonJsonList = buildPolygonJsonList(shpBaseInfoList);
```

3. `buildPolygonJsonList` 逻辑与 `TransmissionDataUtil.copyPrescriptionShapeFile` 中保持一致：

```java
private List<PolygonJson> buildPolygonJsonList(List<ShpBaseInfo> geoList) {
    List<PolygonJson> polygonJsonList = new ArrayList<>();
    for (ShpBaseInfo shpBaseInfo : geoList) {
        BaseGeo baseGeoInfo = shpBaseInfo.getBaseGeoInfo();
        if (baseGeoInfo instanceof PolygonJson) {
            polygonJsonList.add((PolygonJson) baseGeoInfo);
        } else if (baseGeoInfo instanceof MultiSurfaceJson) {
            MultiSurfaceJson multiSurfaceJson = (MultiSurfaceJson) baseGeoInfo;
            for (List<List<double[]>> coordinate : multiSurfaceJson.getCoordinates()) {
                PolygonJson polygonJson = new PolygonJson();
                polygonJson.setCoordinates(coordinate);
                polygonJsonList.add(polygonJson);
            }
        }
    }
    return polygonJsonList;
}
```

这样即可在配置界面获得**最新的属性集合 `attributeMap` 和几何集合 `polygonJsonList`**，无需依赖导入时缓存。

---

### 3. Rate Column 选择逻辑

#### 3.1 默认 Rate Column 选择

进入处方配置界面时，在 `PrescriptionActivity` 内部基于 `attributeMap` 和 `polygonJsonList` 选择默认 Rate Column：

1. 计算速率条数基准：

```java
int rateCnt = polygonJsonList.size(); // 或与导入逻辑保持一致的条数
```

2. 若项目中已有“上次选中的速率字段名”（可选，简单存在 `PrescriptionBean.rateColumnName` 中）：
   - 若 `attributeMap` 中存在该字段名，作为默认 Rate Column；
   - 对应速率列表：`rateList = attributeMap.get(rateColumnName)`；  
   - 否则视为无效字段，进入步骤 3。

3. 否则（首次配置或原字段失效）：
   - 调用已有的启发式规则 `TransmissionDataUtil.judgeShapeFileRateField(attributeMap, rateCnt)`：
     - 仅考虑 `value.size() == rateCnt` 且全部为数字的字段；
     - 排除字段名包含 `id/fid/area/zone/class` 等排除关键字；
     - 按字段名包含 `rate/app/target/dose/value/qty` 等关键字计分，选得分最高者。
   - 若启发式找到了字段名 `selectedRateFieldName`：
     - 默认选中该字段；
     - `rateList = attributeMap.get(selectedRateFieldName)`；
   - 若仍未找到合适字段：
     - Rate Column 下拉为空；
     - 提示「未按关键字匹配到作业量字段，请手动选择数值类型字段或检查源数据」。

#### 3.2 手动选择与合法性校验

当用户在 Rate Column 下拉中手动选择字段 `selectedFieldName` 时：

1. 取出速率列表：

```java
List<String> rateList = attributeMap.get(selectedFieldName);
```

2. 校验：
   - `rateList` 非空；
   - `rateList.size() == polygonJsonList.size()`（或与导入逻辑一致的条数）；
   - 所有非空字符串 `s` 满足 `StringUtil.isNumber(s)`。

3. 若校验失败：
   - 提示错误：「选中的属性列不能作为作业量字段，请选择数值类型且与区域数量匹配的字段」；
   - 保持当前 Rate Column 不变，不触发后续计算。

---

### 4. 切换 Rate Column 时的重算流程

当 Rate Column（默认选择或用户手动选择）发生变化时，`PrescriptionActivity` 需要：

1. 根据新列名，从 `attributeMap` 中获取新的 `rateList`；
2. 使用 `GeoShpParser` 基于 `rateList + polygonJsonList` 重新计算一个临时的 `ShpProvider`；
3. 使用新的 `ShpProvider` 更新：
   - 默认速率、最小速率、最大速率；
   - 图例（颜色区间与速率段）；  
   - Mapbox 渲染层。

#### 4.1 使用 GeoShpParser 重算 `ShpProvider`

构造新的 `GeoShpParser`：

```java
String dirPath = previewBean.getFilePath();  // 内部处方目录，如 /Prescription/Xml/Pres_1/
String shpFileName = ...;                    // 原始 .shp 文件名

GeoShpParser parser = (GeoShpParser) GeoParseFactory.createParser(
        ParseType.SHP, dirPath, shpFileName, RateMultiplierManager.DEFAULT_CURRENTMULTIPLIER);
parser.setRateList(rateList);                // 新选中的 Rate Column 对应速率列表
parser.setPolygonJsonList(polygonJsonList);  // 当前几何集合
ShpProvider geoInfo = (ShpProvider) parser.parse();
```

说明：

- `GeoShpParser.parse()` 内部会基于 `rateList + polygonJsonList` 重算 `rateMin/rateMax`、`RateColorModel` 列表以及 `GeoModel`；  
- 该 `geoInfo` 仅作为配置界面的预览与设置依据，不强制覆盖导入阶段已经落盘的 `GeoParseBean`。

#### 4.2 更新 UI 与 PrescriptionDataManager

用新的 `geoInfo` 更新界面与图例：

```java
double minRate = geoInfo.getMinRate();
double maxRate = geoInfo.getMaxRate();
double defaultRate = geoInfo.getDefaultRate();

binding.evPrescriptionDefaultRate.setValue(format(defaultRate));
binding.evPrescriptionMin.setValue(format(minRate));
binding.evPrescriptionMax.setValue(format(maxRate));

List<PrescriptionGridModel> models =
        PrescriptionDataManager.getModelListFromGeoInfo(geoInfo);
PrescriptionDataManager.getInstance().setPresMapData(models);

updateMap(BaseMapActivity.PRESCRIPTION_INDEX);
updateRateColorLayer(); // 内部调用 setPrescriptionLayer(geoInfo.getRateColor())
```

---

### 5. 落库与恢复逻辑

#### 5.1 保存配置

当用户在配置界面点击“确认处方图”时：

- 更新 `tmpEditingBean` / `previewBean`：
  - `previewBean.setDefaultSpeed((float) defaultRate)`；
  - （可选）`previewBean.setRateColumnName(currentSelectedColumnName)`：若希望记住上次选择的 Rate Column 列名。
- 调用现有逻辑将 `previewBean` 写回数据库；
- **同时，使用当前最新的 `geoInfo` 覆盖本地缓存**：

```java
// dirPath 即 previewBean.getFilePath()
GeoUtil.saveParseData2(dirPath, GeoUtil.GEO_OBJECT_NAME, geoInfo.getGeoParseBean());
```

这样可以保证下次进入配置界面时，`GeoUtil.getGeoBean2(dirPath)` 直接返回最近一次用户确认后的曲线/颜色/速率配置，而无需重新跑一次导入阶段的 `GeoShpParser`。

#### 5.2 下次进入配置界面

下次进入配置界面时：

- 优先尝试从本地缓存读取解析结果：

```java
GeoParseBean geoParseBean = GeoUtil.getGeoBean2(previewBean.getFilePath());
IGeoInfo geoInfo = null;
if (geoParseBean != null) {
    geoInfo = GeoFactory.createGeo(ParseType.SHP, geoParseBean);
}
```

- 若 `geoParseBean` 存在：
  - 直接用该 `geoInfo` 恢复处方图的 min/max/default 以及图例，无需重新解析 shapefile；
  - 同时根据 `geoParseBean` 中的 `GeoModel` 还原 `polygonJsonList`，与后续 Rate Column 切换逻辑配合使用。
- 若 `geoParseBean` 为空（例如缓存被清理或文件损坏）：
  - 回退到 2.2 小节的“重新解析 `.shp`”路径，重新获取 `attributeMap + polygonJsonList` 与初始 `geoInfo`；
  - 再按 3–4 小节逻辑进行默认 Rate Column 选择与重算。

---

### 6. 异常与测试要点

#### 6.1 异常场景

- Shapefile 重新解析失败（`ShapeFileAll == null` 或 `attributeMap` 为空）：
  - 配置界面不展示 Rate Column 下拉，提示“当前处方图不支持属性配置，请重新导入”；
- Rate Column 值列表与多边形数量不一致：
  - 提示“速率列数据与区域数量不匹配”，不更新 Default/Min/Max 与图例；
- Rate Column 列值中包含非数值字符串：
  - 提示“选中的属性列不能作为作业量字段，请选择数值类型字段”，阻止应用该列。

#### 6.2 测试要点

- 验证重新解析 `.shp` 得到的 `attributeMap` 与原始属性表一致（字段名、值数量、类型等）；  
- 验证启发式默认 Rate Column 在导入和配置阶段行为一致或在合理范围内可解释；  
- 多次切换 Rate Column 后，Default/Min/Max/图例如预期联动，且 Mapbox 渲染与图例数值一致；  
- 修改外部 Shapefile 后（字段名变更/删除），配置界面能够正确回退到默认匹配并给出提示；  
- 在异常 Shapefile（属性列缺失、数据不全）下，报错信息符合预期，且不会导致应用崩溃。

## 处方图配置技术设计（基于 attributeMap + GeoShpParser）

### 1. 背景与目标

- 功能背景见《处方图配置功能定义.md》：为 Shapefile 处方图提供 Rate Column（作业量字段）选择能力，并在切换 Rate Column 时联动更新默认速率、最大值、最小值以及图例与地图渲染。
- 当前工程中，Shapefile 导入逻辑集中在 `TransmissionDataUtil.copyPrescriptionShapeFile`，几何与速率解析由 `GeoShpParser` 完成，处方配置界面为 `PrescriptionActivity`。
- 本技术设计的目标：
  - 在导入阶段缓存 Shapefile 属性表（`attributeMap`）到 `PrescriptionBean`；
  - 在配置阶段由 `PrescriptionActivity` 基于 `attributeMap` 做 Rate Column 选择；
  - 切换 Rate Column 时，通过 `GeoShpParser` 重新计算 `ShpProvider`，联动更新最大/最小/默认速率与图例，并让 Mapbox 渲染最新效果。

---

### 2. 数据结构与存储扩展

#### 2.1 导入阶段产物（已有）

在 `TransmissionDataUtil.copyPrescriptionShapeFile(ShapeFileAll shapeFileAll, long fieldId, String filePath)` 中，当前已存在：

- `attributeMap: Map<String, List<String>> = shapeFileAll.getAttributeMap()`  
  - key：属性字段名（来自 `.dbf`）；  
  - value：该字段对应的值列表（每个多边形一条）。
- `polygonJsonList: List<PolygonJson>`  
  - 从 `ShpBaseInfo`/`MultiSurfaceJson` 中拆出的所有多边形几何。
- `rateList: List<String>`  
  - 通过 `judgeShapeFileRateField(attributeMap, rateCnt)` + 兜底逻辑选出的速率列；  
  - 经对 `MultiSurfaceJson` 的扩展处理后，与 `polygonJsonList` 一一对应。
- `GeoShpParser` + `GeoFactory` → `ShpProvider` + `GeoParseBean`  
  - 存储于 `GeoUtil.saveParseData2(path, GEO_OBJECT_NAME, geoInfo.getGeoParseBean())`。

#### 2.2 PrescriptionBean 扩展

在 `TransmissionDataUtil.copyPrescriptionShapeFile` 中构建 `PrescriptionBean` 时，增加字段：

- 新增字段（Java Bean + DB）：
  - `String attributeJson`：  
    - 内容：`attributeMap` 的 JSON 序列化（例如通过 `GsonUtil.toJson(attributeMap)`）。  
    - 用途：供 `PrescriptionActivity` 还原所有属性字段及其值。
  - `String rateColumnName`：  
    - 内容：导入时选中的速率字段名（启发式规则/兜底逻辑的最终 key）。  
    - 用途：配置界面默认选中该 Rate Column。
  - （可选）`Double rateColumnMin` / `rateColumnMax` / `rateColumnDefault`：  
    - 内容：导入时按 `rateList` 统计的最小/最大/默认速率；  
    - 用途：初始化配置页展示与校验。

更新代码示意（省略已有字段）：

```java
PrescriptionBean prescriptionBean = new PrescriptionBean();
...
prescriptionBean.setAttributeJson(GsonUtil.toJson(attributeMap));
prescriptionBean.setRateColumnName(selectedRateFieldName); // 当前使用的速率列
prescriptionBean.setRateColumnMin(rateMin);
prescriptionBean.setRateColumnMax(rateMax);
prescriptionBean.setRateColumnDefault(defaultRate);
```

---

### 3. Rate Column 选择逻辑

#### 3.1 默认列选择（导入 → 配置）

**导入阶段**：  
`TransmissionDataUtil.copyPrescriptionShapeFile` 已通过如下顺序选出速率列：

1. 启发式函数 `judgeShapeFileRateField(attributeMap, rateCnt)`：
   - 仅考虑 `value.size() == rateCnt` 且全部为数字的字段；
   - 排除字段名包含 `id/fid/area/zone/class` 等排除关键字；
   - 按字段名包含 `rate/app/target/dose/value/qty` 等关键字计分，选得分最高的为速率列。
2. 兜底逻辑：
   - 先尝试“shp 文件名前缀 == 字段名”的字段；
   - 再尝试“所有值为数字且数量匹配”的第一列。

最终选中的字段名记为 `selectedRateFieldName`，值列表记为 `rateList`。

**配置阶段（`PrescriptionActivity`）**：  
进入配置页时，默认 Rate Column 选择规则：

1. 若 `PrescriptionBean.rateColumnName` 非空：
   - 作为 Rate Column 默认选中项；
   - 对应值列表：`rateList = attributeMap.get(rateColumnName)`。
2. 否则（首次配置）：
   - 复用 `judgeShapeFileRateField(attributeMap, polygonJsonList.size())` 再跑一遍启发式；
   - 若仍找不到合适字段，Rate Column 下拉为空，并提示“未按关键字匹配到作业量字段，请手动选择数值类型字段或检查源数据”。

#### 3.2 手动选择与合法性校验

当用户在配置页手动选择某一字段 `selectedFieldName` 作为 Rate Column 时：

1. 取出 `List<String> rateList = attributeMap.get(selectedFieldName)`；
2. 校验：
   - `rateList` 非空且 `rateList.size() == polygonJsonList.size()`（与多边形数量一致）；  
   - 所有非空字符串都是合法数字（可用现有 `StringUtil.isNumber`）。
3. 若校验失败：
   - 提示错误：“选中的属性列不能作为作业量字段，请选择数值类型且与区域数量匹配的字段”；  
   - 不更新当前 Rate Column 和 UI。

---

### 4. 切换 Rate Column 时的重算流程

当 Rate Column 发生变化（默认匹配或用户手动选择）时，`PrescriptionActivity` 需要：

1. 根据新的 Rate Column 字段从 `attributeMap` 中取出 `rateList`；
2. 结合既有的 `polygonJsonList`，调用 `GeoShpParser` 重新计算 `ShpProvider`；
3. 使用新的 `ShpProvider` 更新配置界面的：
   - 默认速率、最小速率、最大速率；
   - 图例（颜色区间与速率段）；
   - Mapbox 渲染层。

#### 4.1 获取 polygonJsonList

配置阶段可以从两处获取多边形集合：

1. 从 `GeoUtil.getGeoBean2(prescriptionBean.filePath)` 读取 `GeoParseBean`，提取其中的 `GeoModel` 列表，再转换为需要的 polygon 集合；
2. 或在导入阶段额外缓存 `polygonJsonList` 到某处（不推荐修改存储结构过多，优先复用 `GeoParseBean`）。

推荐做法：  
在 `PrescriptionActivity.parseBean()` 中，解析完成后调用：

```java
IGeoInfo geoInfo = GeoParseFactory.parseData(...); // 已有逻辑
GeoParseBean geoParseBean = geoInfo.getGeoParseBean();
List<PolygonJson> polygonJsonList = extractPolygonJsonList(geoParseBean);
```

`extractPolygonJsonList` 为工具方法，根据 `GeoParseBean` 中的图层与 `GeoModel` 构造一个与导入阶段等价的多边形列表。

#### 4.2 使用 GeoShpParser 重算 ShpProvider

构造新的 `GeoShpParser`：

```java
String dirPath = prescriptionBean.getFilePath();  // 内部处方目录，如 /Prescription/Xml/Pres_1/
String shpFileName = ...;                         // 原始 .shp 文件名，导入时可存入 PrescriptionBean

GeoShpParser parser = (GeoShpParser) GeoParseFactory.createParser(
        ParseType.SHP, dirPath, shpFileName, RateMultiplierManager.DEFAULT_CURRENTMULTIPLIER);
parser.setRateList(rateList);                     // 新选中的 Rate Column 对应速率列表
parser.setPolygonJsonList(polygonJsonList);       // 当前几何集合
ShpProvider geoInfo = (ShpProvider) parser.parse();
```

> 注意：`GeoShpParser.parse()` 内部会基于 `rateList + polygonJsonList` 重新计算 `minRate/maxRate`、`RateColorModel` 列表以及 `GeoModel` 结构，但不会自动落盘覆盖原有 `GeoParseBean`，以免直接影响历史数据。配置界面可以只在内存中使用新的 `geoInfo` 作预览与设置依据。

#### 4.3 更新 UI 与 PrescriptionDataManager

基于新的 `geoInfo`：

```java
// 更新默认速率、最大/最小速率
double minRate = geoInfo.getMinRate();
double maxRate = geoInfo.getMaxRate();
double defaultRate = geoInfo.getDefaultRate();

binding.evPrescriptionDefaultRate.setValue(format(defaultRate));
binding.evPrescriptionMin.setValue(format(minRate));
binding.evPrescriptionMax.setValue(format(maxRate));

// 更新图例数据并通知 Mapbox 渲染
List<PrescriptionGridModel> models =
        PrescriptionDataManager.getModelListFromGeoInfo(geoInfo);
PrescriptionDataManager.getInstance().setPresMapData(models);
updateMap(BaseMapActivity.PRESCRIPTION_INDEX);
updateRateColorLayer(); // 内部调用 setPrescriptionLayer(geoInfo.getRateColor())
```

上述流程满足功能定义中“切换 Rate Column 列时同时更新 Default rate、最大值、最小值以及处方图图例，然后由 Mapbox 渲染”的要求。

---

### 5. 落库与恢复逻辑

#### 5.1 保存配置

当用户在配置界面点击“确认处方图”：

- 更新 `tmpEditingBean` / `previewBean`：
  - `previewBean.setDefaultSpeed((float) defaultRate)`；
  - `previewBean.setRateColumnName(currentSelectedColumnName)`；
  - 更新 `rateColumnMin` / `rateColumnMax` / `rateColumnDefault`（若有）。
- 调用现有逻辑将 `previewBean` 写回数据库。

#### 5.2 下次进入配置界面

- 从数据库加载 `PrescriptionBean`，直接读取：
  - `attributeJson` → 反序列化为 `attributeMap` 填充下拉；
  - `rateColumnName` → 默认选中上次保存的 Rate Column；
  - `rateColumnMin` / `Max` / `Default` → 作为初始显示值，随后可与 `GeoShpParser` 重算结果校验一致性。

若字段名不存在或属性结构变化（例如外部修改了 Shapefile）：

- 回退至默认匹配规则重新选择 Rate Column，并提示用户“原有作业量字段已不可用，已为你重新选择，请确认”。

---

### 6. 异常与测试要点（补充）

- **异常场景**：
  - `attributeJson` 为空或解析失败：配置界面不展示 Rate Column 下拉，提示“当前处方图不支持属性配置，请重新导入”；
  - 选中的 Rate Column 值列表与多边形数量不一致：提示错误“速率列数据与区域数量不匹配”，不更新 UI。
- **测试要点补充**：
  - 验证导入时选中的 Rate 列与配置界面默认 Rate Column 一致；
  - 在多次切换 Rate Column 后，Default/Min/Max/图例如期联动，且 Mapbox 渲染与图例数值一致；
  - 删除并重新导入同一 Shapefile 处方图时，`attributeJson` 与 Rate Column 行为符合预期。

