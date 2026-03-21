# Output Specification

## Language Rule

Default output language is Chinese.

Unless the user explicitly requests another language, use Chinese for:

- PRD audit reports
- requirement-to-testcase matrices
- issue summaries and issue logs
- smoke recommendations
- final review reports

CSV headers may also be written in Chinese so that the final artifacts can be used directly in Chinese-language review meetings.

## Encoding Rule For Tabular Text Files

For `.csv` and `.tsv` outputs:

- if the file contains Chinese text, write it in `GB2312`
- if the file contains only ASCII or non-Chinese content, UTF-8 is acceptable
- this rule is intended to reduce mojibake when users open the file directly in common local spreadsheet tools

This rule does not apply to `.xlsx`, which should continue to be produced in its native workbook format.

## Delivery Rule For Chinese CSV Or TSV

Before delivery, run the repository script below on every Chinese `.csv` or `.tsv` artifact:

- `prd-testcase-review/scripts/convert_chinese_tabular_encoding.py`

Recommended command:

```powershell
python prd-testcase-review\scripts\convert_chinese_tabular_encoding.py <file>
```

Default delivery convention:

- keep the original file if needed for editing
- deliver the generated `_gb2312.csv` or `_gb2312.tsv` copy
- use `--in-place` only when the team explicitly decides to rewrite the source artifact

## Required Outputs

### 1. PRD audit report

Minimum fields:

- overall score
- core conclusion
- blocking issues
- details to confirm
- hidden cost alerts
- dimension-level findings

Quality bar:

- each issue must identify a concrete module or location
- each issue must explain why it matters for implementation or testing
- report wording should be concise, concrete, and Chinese by default

### 2. Requirement-to-testcase matrix

Minimum columns:

- capability layer
- requirement module
- requirement point
- source section or page
- priority
- testcase ID or name
- coverage conclusion
- problem type
- suggested action
- owner
- due date
- smoke candidate

Quality bar:

- one requirement point per row is preferred
- explicitly distinguish `公共基础能力` and `机具业务逻辑` when the project belongs to a shared product line
- use explicit conclusions rather than free-form prose
- prefer Chinese headers and Chinese action wording by default
- when exported as `.csv` with Chinese content, encode in `GB2312`
- before delivery, run the conversion script or confirm the file is already `GB2312`

### 3. Issue list

Minimum fields:

- issue ID
- capability layer
- category
- module
- description
- severity
- decision
- owner
- due date
- verification method
- status

Quality bar:

- do not merge unrelated issues into one row
- explicitly distinguish `公共基础能力` and `机具业务逻辑` when relevant
- do not leave decisions implied
- keep issue descriptions actionable and Chinese by default
- when exported as `.csv` with Chinese content, encode in `GB2312`
- before delivery, run the conversion script or confirm the file is already `GB2312`

### 4. Smoke subset recommendation

Minimum content:

- smoke selection rule
- included module list
- included testcase list or selection criteria
- clearly marked must-add smoke items if a release-blocking path has no valid testcase yet
- rationale

Quality bar:

- the smoke subset must be smaller than the full set
- each smoke item must protect a high-risk or high-value path
- do not imply existing coverage when the smoke item is actually a required testcase addition

### 5. Final review report

Minimum sections:

- background
- inputs
- review scope
- PRD audit conclusion
- testcase coverage conclusion
- recommended testcase changes
- smoke subset recommendation
- risks and blockers
- final conclusion
- artifact status (`draft for review meeting` or `final after meeting`)

Quality bar:

- report findings must match the matrix and issue list
- closure state must be explicit
- if the formal review meeting has not happened yet, owner, due date, and decision fields must be labeled as proposed values
- the final report should be readable as a standalone Chinese review deliverable by default
