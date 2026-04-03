## XML 处方图 LINKLIST.xml 兼容技术设计

### 0. 线上问题背景（包含 LINKLIST 的 ZIP 导入失败原因）

- **现象**  
  - 部分平台下发的 XML 处方图 ZIP 包中同时包含：`TASKDATA*.XML`、`*.BIN` 以及 `LINKLIST.xml`；  
  - 在当前版本中，这类 ZIP 包在终端导入时会出现“处方导入失败”的报错。

- **根因（结合 TransmissionModel.importPrescriptionFile 实现）**  
  - 在当前版本的实现中，含 LINKLIST 的处方 ZIP 在导入时，`TransmissionModel.importPrescriptionFile` 解压过程存在逻辑缺陷：  
    - 对部分平台导出的 ZIP 包，只将 `TASKDATA*.XML` 从 ZIP 中解压/复制到临时目录；  
    - 与 `TASKDATA*.XML` 配套的 `*.BIN` 文件 **未被正确解压/落盘**（即 BIN 丢失）；  
    - 随后 `IsoXmlStrategy.importFile` 仅能拿到 `TASKDATA.XML`，在加载 ExternalFile 引用的 bin 数据时失败，最终返回错误。  
  - 由于 XML 处方导入对 `TASKDATA.XML` 与其引用的 `*.BIN` 文件有**同时存在**的硬性要求：  
    - 缺 `TASKDATA.XML` → 无法确定任务结构和 ExternalFile 引用，导入必然失败；  
    - 缺对应的 bin 文件 → 虽然 `TASKDATA.XML` 存在，但 ExternalFile 所指向的二进制内容缺失，`IsoXmlStrategy.importFile` 在解析中报错，导入同样失败。  
  - 本质上，本次线上问题可以总结为：**含 LINKLIST 的 ZIP 包在解压阶段只产出了 TASKDATA.XML 而没有正确解压出对应的 BIN 文件，导致后续处方解析阶段因为缺 BIN 而整体导入失败。**

下面的技术方案即是在不改变 TASKDATA+BIN 硬约束前提下，调整 ZIP 解压与目录扫描逻辑，使包含 LINKLIST 的 ZIP 包也能稳定找到正确的 TASKDATA.XML 与 BIN 文件，或在确实结构不完整时给出更明确、可追溯的错误原因。

---

### 1. 目标与范围

- **目标**
  - 在不改变现有 XML/ISOXML 处方导入主流程的前提下，为包含 `LINKLIST.xml` 的处方包提供兼容支持：
    - 正常解压与识别包含 `LINKLIST.xml` 的 ZIP 包；
    - 保证主任务/处方 XML（`TASKDATA*.XML`）以及其对应的 `*.bin` 文件按现有规则导入；
    - `LINKLIST.xml` 作为辅助文件存在时，不影响主 XML + bin 的识别与导入；

- **适用范围**
  - `TransmissionModel.importPrescriptionFile` 所处理的 **XML 处方 ZIP 包**（`*.zip`，内部为 ISOXML/TASKDATA 结构）；
  - 配套工具类与策略类：
    - `GisFileUtil`（目录/文件扫描与类型识别）
    - `ZipUtil`（解压）
    - `IsoXmlStrategy`（`TASKDATA.XML` + `*.bin` 解析）
    - `TransmissionDataUtil`（导入落库）

---

### 2. 现有导入流程回顾

#### 2.1 文件类型分派（`importFiles`）

```java
public void importFiles(List<PartialFailureBean> selectUsbFiles) {
    ...
    String fileName = selectUsbFiles.get(0).fileName.toLowerCase(Locale.ENGLISH);
    if (fileName.endsWith(TransmissionDataUtil.SHAPE_FILE_SUFFIX)) {
        importShapeFile(selectUsbFiles);
    } else if (fileName.endsWith(TransmissionDataUtil.ISO_XML_NAME_SUFFIX)) {
        importXmlFile(selectUsbFiles);
    } else if (fileName.endsWith(TransmissionDataUtil.KML_FILE_SUFFIX) ||
               fileName.endsWith(TransmissionDataUtil.KMZ_FILE_SUFFIX)) {
        importKmlFile(selectUsbFiles);
    } else if (fileName.endsWith(TransmissionDataUtil.BIN_FILE_SUFFIX)) {
        // bin 文件直接跳过，通过 XML 去解析
    } else if (fileName.endsWith(TransmissionDataUtil.XML_FILE_END_ZIP_SUFFIX)) {
        importPrescriptionFile(selectUsbFiles);
    } else if (...) {
        ...
    }
}
```

- ZIP 格式 XML 处方包会进入 `importPrescriptionFile`。

#### 2.2 ZIP 导入主流程（`importPrescriptionFile`）

核心逻辑（简化）：

```java
public void importPrescriptionFile(List<PartialFailureBean> originNodes) {
    threadExecutor.execute(() -> {
        List<ErrorBean> list = new ArrayList<>();
        UsbFileBean usbFileBean = (UsbFileBean) originNodes.get(0);
        ...
        String unzipPath = Constants.TMP_PATH + File.separator + "tmp_" + System.currentTimeMillis();
        ZipUtil.UnZipFolder(usbFileBean.filePath, unzipPath);

        Pair<String, Boolean> pair = GisFileUtil.getDirFiles(new File(unzipPath));
        if (!pair.second) {
            // 视为解析出错 → 处方导入失败
        } else {
            try {
                File parent = new File(pair.first);
                String taskFilename = "";
                for (File file : GisFileUtil.getAllFiles(parent)) {
                    if (file.length() > 0
                        && file.getName().toUpperCase().startsWith("TASKDATA")
                        && file.getName().toUpperCase().endsWith("XML")) {
                        taskFilename = file.getAbsolutePath();
                        break;
                    }
                }
                if (TextUtils.isEmpty(taskFilename)) {
                    // 未找到 TASKDATA.XML → 视为处方解析失败
                } else {
                    // 以 taskFilename 构造 UsbFileBean + Node
                    IsoXmlStrategy isoXmlStrategy = new IsoXmlStrategy();
                    GisResult<ISO11783_TaskData> isoResult = isoXmlStrategy.importFile(node.node);
                    // IsoXmlStrategy 会在内部根据 ExternalFile 引用加载 bin 文件
                    // 然后 TransmissionDataUtil.importIsoXml(...) 落库
                }
            } catch (Exception e) {
                ...
            }
        }
        // 删除解压后的文件
        FileUtil.deleteDir(unzipPath);
        ...
    });
}
```

- `TASKDATA*.XML` 是主入口，`*.bin` 由 `IsoXmlStrategy.importFile` 按 ISOXML 协议加载；
- 目前 `LINKLIST.xml` 不参与上述逻辑，也**不会**主动打开。

---

### 3. 与 LINKLIST.xml 相关的问题与设计目标

#### 3.1 问题来源（结合 PRD）

- 平台可能下发的 XML 处方 ZIP 包结构示例：

```text
/tmp_xxx/
  TASKDATA.XML
  DATA.BIN
  LINKLIST.XML
  [其它 XML 或配置文件...]
```

或：

```text
/tmp_xxx/
  Prescription/
    TASKDATA.XML
    RATE.BIN
    LINKLIST.XML
```

- 已知问题场景：
  - ZIP 内存在 `LINKLIST.xml` 和 `.bin`，但目录扫描/类型判定逻辑不严谨时，可能：
    - 将仅包含 `.bin` 或包含 `LINKLIST.xml` 的目录误识别为“处方根目录”；  
    - 在该目录下未找到 `TASKDATA.XML`，进而报“未找到解压后的 TASKDATA.XML”，导致处方整体导入失败；


#### 3.2 兼容性设计目标（结合 PRD）

1. **LINKLIST.xml 存在时，若其本身可被正常打开为 XML**：
   - 不参与主 XML 寻址和 bin 加载；
   - 不改变任务/处方导入结果；
   - 不触发任何“阻断型”错误。

2. **LINKLIST.xml 自身严重损坏/无法打开**：
   - 在 ZIP 导入过程中，如检测到 `LINKLIST.xml` 完全无法作为 XML 文件打开且工具层显式抛错，可将其视为处方包损坏；
   - 报错信息中需要明确：“LINKLIST.xml 文件损坏或格式错误”，整体导入失败。

3. **TASKDATA.XML 与 bin 的强依赖关系不改变**：
   - 没有 TASKDATA.XML → 仍视为处方导入失败；
   - TASKDATA.XML 存在但缺少引用的 bin 文件 → 依赖 `IsoXmlStrategy.importFile` 的返回码决定失败，报错原因归为 XML/ISO 结构问题，而非 LINKLIST。

---

### 4. 技术方案设计

#### 4.1 ZIP 解压与目录扫描策略调整

现状中 `GisFileUtil.getDirFiles(new File(unzipPath))` 返回了一个 `pair`（目录路径 + bool 标记），然后 `importPrescriptionFile` 在该目录下递归搜索 `TASKDATA.XML`。  

为降低被 `.bin` 或 `LINKLIST.xml` 干扰的风险，建议在 `importPrescriptionFile` 层面做如下增强：

1. **不依赖单一“选中目录”来决定主 XML 范围**：
   - 使用解压根目录 `unzipPath` 作为搜索起点，而不是 `pair.first`；
   - 新增一个专用的递归方法 `findTaskDataXmlRecursively(File root)`，只负责查找 `TASKDATA*.XML`。

2. **排除 LINKLIST 和 bin 对主 XML 的影响**：

伪代码示意：

```java
private String findTaskDataXmlRecursively(File root) {
    if (root == null || !root.exists()) return null;
    if (root.isFile()) {
        String name = root.getName().toUpperCase(Locale.US);
        if (name.startsWith("TASKDATA") && name.endsWith("XML") && root.length() > 0) {
            return root.getAbsolutePath();
        }
        // 其它 XML（包括 LINKLIST.XML）一律忽略，不作为主入口
        return null;
    }
    File[] files = root.listFiles();
    if (files == null) return null;
    for (File file : files) {
        String task = findTaskDataXmlRecursively(file);
        if (!TextUtils.isEmpty(task)) {
            return task;
        }
    }
    return null;
}
```

在 `importPrescriptionFile` 中改为：

```java
String taskFilename = findTaskDataXmlRecursively(new File(unzipPath));
if (TextUtils.isEmpty(taskFilename)) {
    // 未找到 TASKDATA.XML → 处方导入失败
} else {
    // 使用 taskFilename 构造 UsbFileBean + Node，交给 IsoXmlStrategy.importFile
}
```

**说明**：

- 这样无论 `LINKLIST.xml` 与 `.bin` 在 ZIP 内部的具体位置如何，都不会干扰 TASKDATA 寻址；
- 即使 `GisFileUtil.getDirFiles` 内部逻辑存在“先看到 .bin 或 LINKLIST 就返回目录”的瑕疵，`findTaskDataXmlRecursively` 也能直接从解压根开始寻找真正的 TASKDATA。

#### 4.2 LINKLIST.xml 文件损坏检测策略

根据 PRD 的要求：“当 ZIP 包中包含 `LINKLIST.xml` 且文件本身损坏到无法被识别为合法 XML 时，应允许导入失败并给出明确错误提示”，可以在**目录解析工具层**或 `importPrescriptionFile` 流程中增加以下逻辑：

1. 在解压后的根目录或处方目录下，递归查找 `LINKLIST.xml`：

```java
private File findLinkListXml(File root) { ... }
```

2. 如果找到了 `linklist.xml` 文件：
   - 尝试使用同一套 XML 解析库加载（只需检查是否能正常 parse，不必读取节点内容）：

```java
boolean isValidLinklist = XmlUtil.canOpenAsXml(linklistFile);
if (!isValidLinklist) {
    // 认为整个处方包损坏：返回错误码 GisErrorCode.FAILURE_CODE_PRESCRIPTION_IMPORT
    list.add(new ErrorBean(usbFileBean.filePath, GisErrorCode.FAILURE_CODE_PRESCRIPTION_IMPORT, true));
    // 错误文案：“LINKLIST.xml 文件损坏或格式错误”
}
```

3. 若 `LINKLIST.xml` 可正常打开为 XML，即使内容/结构与平台预期不符：
   - 不中断导入；
   - 不参与任何任务/田块匹配逻辑；
   - 仅可在 debug 日志中记录其存在与路径。

> 注意：具体是否在 `importPrescriptionFile` 内调用此校验，可由实现方案决定。推荐在 `GisFileUtil.parsePrescriptionDir` 或类似集中处理目录结构的工具中插入这一校验，以便未来其他模块重用。

#### 4.3 保持 TASKDATA + bin 对导入成功的硬性约束

- 对于 XML 处方 ZIP 导入，成功条件仍为：
  1. 解压成功；
  2. 能在解压后的目录树中找到一个合法的 `TASKDATA*.XML` 文件；
  3. `IsoXmlStrategy.importFile(node.node)` 解析 `TASKDATA.XML` 成功，且内部按 ISOXML 规范加载到所需 `*.bin`；
  4. `TransmissionDataUtil.importIsoXml(...)` 返回成功或可容忍错误。

- 若出现以下任一情况，仍应视为导入失败，与 `LINKLIST.xml` 存在与否无关：
  - 不存在任何 `TASKDATA*.XML`；
  - `TASKDATA.XML` 结构严重错误或与 ISOXML 规范不符；
  - 与 `TASKDATA.XML` 引用匹配的 bin 文件缺失或损坏（由 `IsoXmlStrategy` 报错）。

---

### 5. 存储与清理策略

#### 5.1 本地存储

导入成功后，本地处方目录结构建议保持与平台包中一致：

- 处方目录中同时保留：
  - 主 `TASKDATA*.XML`；
  - 对应的 bin 文件；
  - `LINKLIST.xml`（若存在，作为只读元数据）；
- 不对 `LINKLIST.xml` 内容做解析或持久化到数据库，仅保留原始文件便于平台或后续工具使用。

#### 5.2 删除行为

当用户在终端侧删除某个 XML 处方图时：

- 应删除处方目录中所有相关文件，包括：
  - `TASKDATA*.XML`；
  - 所有关联的 bin 文件；
  - `LINKLIST.xml`；
  - 其他随包下发的辅助 XML/配置文件。

这样可避免残留的 `LINKLIST.xml` 在后续诊断或平台侧使用时造成混淆。

---

### 6. 开发与测试要点

**开发要点**

- 在 `importPrescriptionFile` 中增加独立的 TASKDATA 寻址逻辑（递归搜索），不依赖 `getDirFiles` 输出的单一目录；
- 将 `LINKLIST.xml` 的存在与否从“类型识别逻辑”中剥离，只在需要时做“文件是否可作为 XML 打开”的简单校验；
- 不在解析或落库过程中引入对 `LINKLIST.xml` 内容的任何依赖。

**测试要点**

1. ZIP 包结构覆盖：
   - `TASKDATA.XML + bin + LINKLIST.xml` 在同一目录；
   - `TASKDATA.XML + bin` 在子目录，顶层或其它目录存在 `LINKLIST.xml`；
   - 仅有 `TASKDATA.XML + bin`（无 `LINKLIST.xml`）；
   - 仅有 `LINKLIST.xml + bin`（无 `TASKDATA.XML`）应导入失败且提示缺少 TASKDATA。
2. `LINKLIST.xml` 质量：
   - 正常 XML 文件 → 导入成功；
   - 文件存在但为空、字段缺失、结构不符合平台预期 → 导入不失败，仅记录日志；
   - 文件严重损坏（无法作为 XML 打开）→ 按 PRD 要求导入失败，并提示相应错误。
3. `.bin` 相关：
   - `TASKDATA.XML` 引用的 bin 文件存在且有效 → 导入成功；
   - 缺少引用的 bin 文件或 bin 文件损坏 → 由 `IsoXmlStrategy.importFile` 报错，最终导入失败，错误原因归为处方文件问题。

