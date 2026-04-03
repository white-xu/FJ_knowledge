# prd-testcase-review 环境搭建与问题治理说明

## 1. 目的

本文档用于解决 `prd-testcase-review` 在新环境或 AI 自动执行时反复出现的环境问题，目标是：

- 让 PRD/PDF/CSV 相关能力一次性装齐
- 减少由于缺少依赖导致的降级执行
- 减少 PowerShell 中文乱码和编码不一致问题
- 给后续新机器、新虚拟环境提供一份可直接照抄的搭建说明

## 2. 本次实战中实际遇到的问题

### 2.1 缺少 PDF 渲染工具

当前环境未找到：

- `pdftoppm`
- `pdfinfo`

影响：

- 无法按 `$pdf` skill 的推荐方式对 PDF 做页面级渲染检查
- 只能退化为文本抽取或第三方转换

### 2.2 PDF Python 依赖不完整

当前环境已安装：

- `pypdf`
- `markitdown`

当前环境缺少：

- `pdfplumber`

影响：

- PDF 文本抽取能力不完整
- 不能按 `$pdf` skill 的推荐链路使用 `pdfplumber`

### 2.3 MarkItDown 未安装 PDF 扩展

当前环境的 `markitdown` 已安装，但缺少 PDF 额外依赖，导致：

- `python -m markitdown xxx.pdf -o out.md`
  - 会报“缺少 pdf 依赖”

影响：

- 看起来“装了 markitdown”，但实际不能转 PDF
- 容易让 AI 在执行时误判环境可用

### 2.4 缺少编码辅助库

当前环境缺少：

- `chardet`

影响：

- 无法方便地做 CSV / 文本编码探测
- AI 在判断中文 CSV 编码时更容易走手工兜底路径

### 2.5 PowerShell 控制台编码不是 UTF-8

当前环境观测值：

- `chcp` = `936`
- `$OutputEncoding.WebName` = `us-ascii`

影响：

- `Get-Content`、PowerShell 输出、Python 标准输出中都可能出现中文乱码
- 即使文件本身是 UTF-8，终端显示也可能是乱码
- AI 在读取终端回显时容易误判文件内容损坏

### 2.6 缺少项目级环境清单

当前 `prd-testcase-review` 目录中没有：

- `requirements.txt`
- `pyproject.toml`
- 专门的环境搭建文档

影响：

- 环境依赖靠“机器上碰巧装过什么”
- 新环境迁移时容易缺东少西

## 3. 建议的彻底治理方案

建议分三层治理。

### 3.1 第一层：固定 Python 虚拟环境

不要继续依赖系统全局 Python 环境。

建议在仓库根目录创建专用虚拟环境：

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -U pip setuptools wheel
```

### 3.2 第二层：一次性补齐 Python 依赖

建议至少安装以下包：

```powershell
.\.venv\Scripts\python.exe -m pip install pandas openpyxl pypdf pdfplumber chardet
.\.venv\Scripts\python.exe -m pip install "markitdown[pdf]"
```

推荐补齐但非强制：

```powershell
.\.venv\Scripts\python.exe -m pip install reportlab
```

各包用途：

- `pandas`
  - 读取和分析 CSV
- `openpyxl`
  - 处理 `.xlsx`
- `pypdf`
  - 轻量 PDF 抽取
- `pdfplumber`
  - 更稳的 PDF 文本抽取
- `chardet`
  - 编码探测
- `markitdown[pdf]`
  - 让 MarkItDown 真正支持 PDF
- `reportlab`
  - 如果后续需要生成 PDF 报告

### 3.3 第三层：安装系统级 PDF 工具

Windows 上建议安装 Poppler，并确保以下命令可直接使用：

- `pdftoppm`
- `pdfinfo`

如果使用 `winget`，推荐先查：

```powershell
winget search poppler
```

如果公司环境已有统一软件源，也可以直接用内部方式安装 Poppler for Windows。

治理完成后的验收标准：

```powershell
Get-Command pdftoppm,pdfinfo
```

应能返回可执行路径。

## 4. 推荐的新环境安装顺序

建议新机器严格按下面顺序执行。

### 步骤 1：准备 Python

建议使用：

- Python `3.12.x`

### 步骤 2：创建虚拟环境

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -U pip setuptools wheel
```

### 步骤 3：安装 Python 包

```powershell
.\.venv\Scripts\python.exe -m pip install pandas openpyxl pypdf pdfplumber chardet reportlab
.\.venv\Scripts\python.exe -m pip install "markitdown[pdf]"
```

### 步骤 4：安装系统工具

需要至少保证以下命令存在：

- `rg`
- `git`
- `pdftoppm`
- `pdfinfo`

其中：

- `rg`
  - 用于快速检索
- `git`
  - 用于变更核对
- `pdftoppm` / `pdfinfo`
  - 用于 PDF 渲染与页数检查

### 步骤 5：设置 PowerShell 为 UTF-8

当前最需要治理的是终端编码。

建议在 PowerShell profile 中加入：

```powershell
chcp 65001 > $null
[Console]::InputEncoding = [System.Text.UTF8Encoding]::new()
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new()
$OutputEncoding = [System.Text.UTF8Encoding]::new()
$env:PYTHONUTF8 = "1"
$env:PYTHONIOENCODING = "utf-8"
```

打开 profile：

```powershell
notepad $PROFILE
```

设置完成后，新开一个 PowerShell 窗口，再检查：

```powershell
chcp
$OutputEncoding.WebName
```

期望结果：

- `chcp` 显示 `65001`
- `$OutputEncoding.WebName` 显示 `utf-8`

## 5. 推荐验收脚本

新环境搭建完成后，至少执行以下验收命令。

### 5.1 Python 依赖检查

```powershell
.\.venv\Scripts\python.exe -c "import importlib.util as u; mods=['pandas','openpyxl','pypdf','pdfplumber','markitdown','chardet']; print({m: bool(u.find_spec(m)) for m in mods})"
```

### 5.2 MarkItDown PDF 能力检查

```powershell
.\.venv\Scripts\python.exe -m markitdown Prd\PRD_ISOBUS_VCU_Precision` Planter.pdf -o tmp\check.md
```

如果能正常生成 Markdown，说明 PDF 扩展已经齐。

### 5.3 PDF 工具检查

```powershell
Get-Command pdftoppm,pdfinfo
```

### 5.4 编码检查

```powershell
chcp
$OutputEncoding.WebName
```

## 6. 建议沉淀成固定依赖清单

除了本文档，建议后续再补一个项目级依赖文件，例如：

- `prd-testcase-review/requirements-prd-testcase-review.txt`

建议内容至少包括：

```text
pandas
openpyxl
pypdf
pdfplumber
chardet
reportlab
markitdown[pdf]
```

这样后续可以直接执行：

```powershell
.\.venv\Scripts\python.exe -m pip install -r prd-testcase-review\requirements-prd-testcase-review.txt
```

## 7. 需要区分的“环境问题”与“运行沙箱问题”

这次执行里有一类问题不属于你的本地依赖环境，而属于 AI 运行沙箱或工具层限制，例如：

- 某些 `apply_patch` 调用偶发失败
- 非 git 仓库目录下无法使用 `git diff`

这类问题不能仅靠装本地依赖彻底解决。

建议理解为两类问题：

- 本地可治理问题
  - Python 包缺失
  - Poppler 缺失
  - 终端编码错误
  - 无虚拟环境
- 平台侧问题
  - 沙箱刷新失败
  - 工具调用不稳定

本文档重点解决第一类，也就是你后续最容易重复遇到、且最值得提前治理的部分。

## 8. 推荐最终状态

如果希望后续 AI 使用过程中尽量少重复踩坑，推荐最终环境状态是：

- 使用项目级 `.venv`
- Python 依赖按固定清单安装
- `markitdown[pdf]` 可直接转换 PDF
- `pdfplumber` 可直接导入
- `pdftoppm` / `pdfinfo` 可直接调用
- PowerShell 默认 UTF-8
- 后续新增机器时，先看本文档再装环境
