---
name: flutter-i18n-auto-translate
description: 当用户需要新增 Flutter 多语言需求时使用。负责在 scripts/i18n 下新增版本 CSV 子表，直接补齐全部语种的应用文案翻译，校验缺失值和英文占位，合并到 my_translations_v2.csv，同步 ARB，并生成 Flutter 本地化代码，避免提测后再补翻译。
---

# Flutter I18n Auto Translate

这个 skill 用于仓库里的 Flutter 多语言新增流程，目标是一次做完：

1. 从 `key + 中文` 最小输入生成标准 CSV 子表
2. 直接补齐全部语种
3. 校验不能有缺失值和英文占位
4. 合并进 `scripts/i18n/my_translations_v2.csv`
5. 同步 `lib/fj/digger/l10n/app_*.arb`
6. 生成 Flutter l10n 代码

## 何时使用

当用户表达以下意图时触发：

- “新增一批多语言 key”
- “补一个 vXXX 的 csv 子表”
- “自动翻译后并入总表”
- “同步 Flutter 的 arb / gen-l10n”

## 必须遵守的规则

- 子表文件放在 `scripts/i18n/`
- 文件名使用 `<scope>_new_keys_vXXX.csv`
- 语言列顺序必须固定为：
  `key,zh,en,bg,cs,de,el,es,fi,fr,hu,hy,it,ja,ko,pl,pt,ru,tr,tt,uz,zh_TW,lv,ar,id,th,da,vi,hi`
- 不允许用英文直接填充其它小语种
- 文案用于 app，翻译要短、自然、可点击，不要写成长句
- 必须保留占位符、变量、换行和标点，例如 `%s`、`%d`、`{name}`、`\n`
- 合并前必须跑校验，直到缺失值和英文占位都为 0

## 工作流

### 1. 从最小输入生成子表

如果用户只给了新增 key 和中文文案，不要手工拼 28 列，先用脚本生成标准子表。

支持两种输入：

- `key,zh` 两列表头的 CSV
- 每行一条的纯文本，格式为 `key,中文文案`

运行：

```bash
dart scripts/i18n/auto-translate/create_subtable_v2.dart \
  scripts/i18n/raw_v305.csv \
  scripts/i18n/new_keys_v305.csv
```

生成后的子表会：

- 自动写入固定表头
- 自动回填 `zh`
- 自动生成 `en` 初稿
- 其余语种先留空，随后由 Codex 直接补齐

固定表头如下：

```csv
key,zh,en,bg,cs,de,el,es,fi,fr,hu,hy,it,ja,ko,pl,pt,ru,tr,tt,uz,zh_TW,lv,ar,id,th,da,vi,hi
```

### 2. 直接补齐翻译

从生成后的子表继续补齐全部语种，不要先用英文占位再回头补。

翻译要求：

- 以 `zh` 为主语义源，`en` 用于交叉校准
- 优先简洁按钮文案、提示文案、错误文案
- 技术缩写如 `TPM`、`PIN`、`GPS` 可保留
- 品牌词和产品名保持现状，不要擅自本地化
- 若 `zh` 就是数字、字母缩写或专有名词，可允许多语种保持一致

### 3. 先做子表审计

运行：

```bash
dart scripts/i18n/auto-translate/audit_subtable_v2.dart scripts/i18n/<scope>_new_keys_vXXX.csv
```

修到通过为止。通过标准：

- 缺失翻译数为 `0`
- 英文占位数为 `0`
- 重复 key 为 `0`
- 坏行数为 `0`

### 4. 一键合并并同步

兼容两种入口。

已有标准子表时，单个或多个子表都用这一条：

```bash
dart scripts/i18n/auto-translate/auto_localize_v2.dart \
  scripts/i18n/my_translations_v2.csv \
  scripts/i18n/<scope>_new_keys_vXXX.csv
```

如果研发只给了 `key + 中文` 原始文件，也可以直接一条命令先生成子表再继续：

```bash
dart scripts/i18n/auto-translate/auto_localize_v2.dart \
  scripts/i18n/my_translations_v2.csv \
  --create-subtable scripts/i18n/raw_v305.csv scripts/i18n/new_keys_v305.csv
```

如果本次有多个子表，按用户要求顺序追加：

```bash
dart scripts/i18n/auto-translate/auto_localize_v2.dart \
  scripts/i18n/my_translations_v2.csv \
  scripts/i18n/new_keys_v304.csv \
  scripts/i18n/login_tpm_new_keys_v304.csv
```

这个脚本会做：

- 可选先调用 `scripts/i18n/auto-translate/create_subtable_v2.dart`
- 先审计每个子表
- 审计通过后调用 `merge_subtables_v2.dart`
- 自动同步 ARB
- 自动运行 `flutter gen-l10n --arb-dir lib/fj/digger/l10n`

脚本使用指南见 [USAGE.md](/Users/fjd/Documents/FJWork/workspace/codes/fjdrobot-arklink/scripts/i18n/auto-translate/USAGE.md)。

### 5. 需要时再补分析

如果用户要求收尾校验，再运行：

```bash
flutter analyze
```

当前仓库历史告警较多，分析结果要区分“本次 i18n 变更相关”和“仓库存量问题”。

## 交付口径

完成后要明确说明：

- 新增了哪个 CSV 子表
- 是否已补齐全部语种
- 审计结果是否为 0 缺失、0 英文占位
- 是否已并入 `my_translations_v2.csv`
- 是否已同步 ARB
- 是否已运行 `flutter gen-l10n`

## 失败处理

- 如果审计脚本报英文占位，继续改 CSV，不要直接合并
- 如果 CSV 有引号/逗号问题，先修结构，再继续翻译
- 如果 `merge_subtables_v2.dart` 或 `sync_translations_v2.dart` 失败，先修数据，不要绕过脚本
