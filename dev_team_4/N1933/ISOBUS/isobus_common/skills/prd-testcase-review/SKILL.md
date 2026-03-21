---
name: prd-testcase-review
description: Review PRDs and testcase sets together for reusable requirement-to-testcase traceability, testcase gap analysis, smoke selection, and review reporting. Use when the input includes a PRD in .pdf, .docx, or .md and a testcase set in .csv, .xlsx, or .md, or when the user asks for PRD and testcase joint review, testcase coverage analysis, testcase pruning, testcase supplement suggestions, or a final review report. This skill is especially suitable for ISOBUS VCU controller product lines with shared base capabilities such as OTA, diagnostics, configuration, language, and communication, plus implement-specific business logic for planter, drill, sprayer, and similar equipment.
---

# PRD Testcase Review

Use this skill to run a disciplined, reusable joint review of requirement documents and testcase sets.

Keep the main workflow generic. Treat domain-specific knowledge as an extension layer, not as a hard-coded part of the core process.

## Core Workflow

Follow this order every time.

1. Read the inputs and confirm what is actually available.
2. Audit the PRD before finalizing testcase conclusions.
3. Split the PRD into testable requirement points.
4. Build a two-way requirement-to-testcase mapping.
5. Classify coverage gaps and testcase quality issues.
6. Produce the matrix, issue list, smoke recommendation, and final report.

Do not skip the PRD audit step in a joint review. If the PRD is not testable, state that clearly instead of pretending the testcase set can be fully validated.

## Inputs

Accepted primary inputs:

- PRD in `.pdf`, `.docx`, or `.md`
- testcase set in `.csv`, `.xlsx`, or `.md`

Accepted supporting inputs:

- protocol or interface documents
- release scope or changelog
- prototypes or UI specifications
- variant or implement-specific notes

If an expected input is missing:

- state exactly what is missing
- explain which review conclusions remain reliable and which do not
- continue as far as possible without inventing missing facts

Before concluding that two files are different baselines, verify whether they are actually different artifacts or only different filenames pointing to the same content.

If the review input includes multiple candidate testcase or PRD files that look like aliases, historical copies, or renamed exports:

- compare hash, size, or other stable fingerprints when possible
- explicitly record which file is the locked baseline
- note any equivalent alias files in the intake output

## Required Skill Dependencies

Use the following existing skills when relevant:

- `$pdf` for reading or visually reviewing PDF PRDs
- `$spreadsheet` for reading `.csv` or `.xlsx` testcase sets
- `$prd-quality-auditor` for structured PRD admission-style auditing

When the input format matches one of these dependencies, explicitly use it rather than improvising a weaker workflow.

## Domain Layering Rule

Model the review in three layers.

1. Core review layer
   - shared review method, traceability rules, output structure, and defect taxonomy
2. ISOBUS VCU common-capability layer
   - shared controller capabilities such as OTA, diagnostics, VT language, configuration persistence, software versioning, alarms, communication health, and identity information
3. Implement-specific business layer
   - equipment behavior that differs by implement type such as planter, drill, sprayer, or later product variants

If the task is about an ISOBUS VCU product line, read the Chinese design references before concluding on coverage or gaps:

- `references/00-reference-index-zh.md`
- `references/20-design-zh.md`
- `references/30-domain-isobus-vcu-zh.md`
- `references/10-usage-examples-zh.md`

If the task clearly depends on implement differences, also read:

- `references/31-domain-implement-profiles-zh.md`
- `references/32-domain-planter-profile-zh.md`
- `references/33-domain-drill-profile-zh.md`
- `references/34-domain-sprayer-profile-zh.md`

## Output Requirements

The standard output set for a joint review is:

- PRD audit report
- requirement-to-testcase matrix
- issue list covering missing, redundant, duplicate, invalid, mismatched, or not-executable cases
- smoke subset recommendation
- final review report

Default output language is Chinese.

Unless the user explicitly requests another language, write the reports, matrices, issue summaries, and recommendations in Chinese.

For `.csv` or `.tsv` outputs that contain Chinese text, default to `GB2312` encoding so the files open cleanly in common local spreadsheet tools. This rule does not apply to `.xlsx`.

After generating a Chinese `.csv` or `.tsv`, run:

- `python prd-testcase-review\scripts\convert_chinese_tabular_encoding.py <path>`

Default delivery behavior:

- create a `_gb2312` suffixed copy for delivery
- only use `--in-place` when the user explicitly wants the original file rewritten
- if the input artifact is missing, report the gap instead of inventing output content

Use the field and quality rules in:

- `references/40-process-workflow.md`
- `references/51-spec-output-spec.md`
- `references/50-spec-checklists.md`

If the user asks how to invoke or adapt the skill for a specific deliverable, read:

- `references/00-reference-index-zh.md`
- `references/10-usage-examples-zh.md`

## Review Rules

- Review requirement quality before testcase quality.
- Require traceability in both directions.
- Separate requirement defects from testcase defects.
- Mark assumptions explicitly.
- Prefer objective expected results over vague wording.
- Keep the workflow generic unless the user requests domain-specific extensions.
- Distinguish shared controller capability issues from implement-specific business issues.
- When a requirement belongs to a shared base capability, avoid duplicating the same testcase design independently for every implement unless behavior truly differs.
- If the testcase source lacks stable testcase IDs, generate review-local IDs and state that they are review artifacts rather than source-of-truth IDs.
- If the testcase source uses merged cells, blank module rows, continuation rows, or other spreadsheet-export conventions, normalize the rows before mapping and record the normalization assumptions.
- Do not silently treat a review draft as a final closure artifact when the formal review meeting has not actually happened; mark owner, due date, and decision fields as draft or proposed values.

## Classification Rules

Use these coverage results:

- `Covered`
- `Partially Covered`
- `Missing`
- `Redundant`
- `Duplicate`
- `Invalid`
- `Mismatch`
- `Not Executable`

Use these issue classes when needed:

- requirement unclear
- missing scenario
- missing boundary
- missing reverse path
- missing exception recovery
- missing state transition
- missing persistence or compatibility
- requirement mismatch
- duplicate testcase
- redundant testcase
- invalid testcase
- not executable

## Smoke Recommendation Rule

When a smoke subset is requested, derive it only after the full mapping is complete.

Prefer items that cover:

- core start and stop paths
- blocking user flows
- key calculations or displays
- critical alarms
- persistence or recovery sanity
- upgrade sanity, if in scope
- one representative path for each shared base capability that can block field usage

If a release-blocking requirement has no valid testcase yet, the smoke recommendation may include a clearly marked “must-add smoke item” rather than pretending the current set is sufficient.
