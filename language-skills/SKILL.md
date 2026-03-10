---
name: language-skills
description: Populate or update project multilingual string resources from spreadsheet documents (xlsx/csv/tsv), especially Android values-*/strings.xml files. Use when users ask to sync translations from Excel, bulk add i18n keys, fill missing locale strings, or update multilingual resources from tabular docs.
---

# Language Skills

## Goal

Safely convert translation tables into project string resources with minimal manual edits and clear change summaries.

## Supported input

- `.xlsx` (preferred)
- `.csv` / `.tsv`
- table-like docs that can be normalized into rows:
  - `key`
  - one or more locale columns

## Primary workflow

1. Inspect the source document structure:
   - sheet names
   - header row
   - key column
   - locale columns
2. Confirm locale mapping to project folders/files.
3. Do a dry-run summary first:
   - how many keys parsed
   - per-locale updates vs additions
   - missing target files
4. Apply updates in batch.
5. Validate:
   - XML escape safety
   - duplicate key conflicts
   - lints/diagnostics on touched resources
6. Report concise results with per-locale stats.

## Android strings.xml mode

When target is Android resources:

- default targets: `res/values*/strings.xml`
- update existing `<string name="...">...</string>` values
- append missing keys before `</resources>`

### Safe update rules

- Do not remove existing keys unless explicitly asked.
- Do not replace a non-empty existing translation with empty source text.
- Preserve unrelated content and ordering as much as possible.
- Escape XML-sensitive chars in values (`& < > " '`).
- Keep newline semantics explicit (`\\n`) when source has line breaks.

## Header-to-locale mapping

Prefer explicit header mapping from the spreadsheet. If ambiguous, ask once and proceed.

Common Android mapping examples:

- `en` -> `values`
- `zh-CN` -> `values-zh-rCN`
- `zh-rTW` -> `values-zh-rTW`
- `pt_BR` -> `values-pt-rBR`
- `pt-rPT` -> `values-pt-rPT`
- `ru` -> `values-ru`
- `uk-rUA` -> `values-uk-rUA`
- `tr` -> `values-tr`

## Implementation hints

- If `openpyxl` is unavailable, parse `.xlsx` via zip+xml fallback.
- Prefer scripted batch updates over manual per-file editing for consistency.
- Always print dry-run stats before applying.

## Output requirements

After applying, return:

- parsed key count
- touched files/locales
- per-locale `updated` and `added` counts
- any skipped keys and reason
- validation status

## Example prompts

- "Sync these xlsx translations into Android strings.xml."
- "Fill missing locale strings from this spreadsheet."
- "Bulk update values-* resources from translation table."
