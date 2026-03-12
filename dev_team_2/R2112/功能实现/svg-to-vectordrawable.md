---
name: svg-to-vectordrawable
description: Converts Android UI SVG icons into VectorDrawable XML files in res/drawable using Android Studio's Svg2Vector engine. Use when the user asks to convert SVG to XML, replace icon drawables from design assets, or batch import UI icons from SVG.
---

# SVG To VectorDrawable

## 适用场景

- 用户要求把 `ui图` 下的 SVG 转为 Android `xml` 图标
- 需要批量替换 `app/src/main/res/drawable` 里的图标
- 需要尽量和 Android Studio `Vector Asset` 一致的转换结果

## 输入约定

- `svgDir`: SVG 源目录（例如 `E:/skills/功能实现/功能_APP显示X5板卡质量指示信息/ui图`）
- `drawableDir`: 输出目录（通常 `app/src/main/res/drawable`）
- `mapping`: 源 SVG 文件名 -> 目标 XML 文件名

示例映射（质量指示页面）：

- `iv_overall.svg` -> `ic_quality_overall.xml`
- `ic_quality_rf_power.svg` -> `ic_quality_rf_power.xml`
- `ic_quality_signals.svg` -> `ic_quality_signals.xml`
- `ic_quality_cpu.svg` -> `ic_quality_cpu.xml`
- `ic_quality_scintillation.svg` -> `ic_quality_scintillation.xml`
- `ic_quality_base_measurements.svg` -> `ic_quality_base_measurements.xml`

## 标准流程（强制）

1. 校验输入文件是否存在，先列出 `svgDir` 下的目标 SVG。
2. 使用 Android Studio 自带 `Svg2Vector` 引擎做转换（与 AS 工具链一致）。
3. 覆盖写入目标 `xml` 到 `drawableDir`。
4. 读取转换日志，标记不兼容特性（如 `mask`、`filter`）。
5. 运行 lints（至少检查改动的 drawable 文件）。
6. 回报“成功项 + 失败项 + 失败原因 + 建议”。

## 自动转换实现（命令行）

当需要无 UI 批量转换时，使用临时 Java 程序调用：

- `com.android.ide.common.vectordrawable.Svg2Vector.parseSvgToXml(File, OutputStream)`

依赖路径（Windows 示例）：

- `C:/Program Files/Android/Android Studio/plugins/android/lib/*`
- `C:/Program Files/Android/Android Studio/lib/*`

运行策略：

1. 在工作区创建临时 `SvgBatchConverter.java`
2. `javac` 编译临时类
3. 使用 Android Studio 自带 JRE 执行（优先 `.../Android Studio/jre/bin/java.exe`）
4. 转换后删除临时 `.java/.class` 文件

## 质量门禁

- 必须输出逐文件结果：`Converted` 或 `Convert warning/error`
- 出现以下告警时，不得声称“完全一致”：
  - `Semitransparent mask cannot be represented by a vector drawable`
  - `<filter> is not supported`
  - `feGaussianBlur/feBlend/... is not supported`
- 对告警文件给出明确结论：  
  - “已生成但会有视觉偏差”，或  
  - “需手工修图/替换简化版图标”

## 常见问题处理

- **Q: 为什么和设计图差很多？**  
  A: SVG 使用了 VectorDrawable 不支持的特性（mask/filter/复杂混合模式），AS 转换会降级。

- **Q: 如何兜底？**  
  A: 优先简化 SVG（去滤镜和半透明遮罩）再转；仍不满足时对单个 XML 手工微调。

## 输出模板

- 转换完成：`N` 个成功，`M` 个有兼容告警
- 告警清单：文件名 + 具体不支持特性
- 已更新文件路径列表
- 是否通过 lint
