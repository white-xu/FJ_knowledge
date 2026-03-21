# Workflow Reference

## Goal

Run a joint PRD and testcase review that is traceable, explicit, and reusable across projects.

## Phase 1 - Intake and Scope

### Inputs

- PRD
- testcase set
- optional supporting docs

### Actions

- inventory all inputs
- lock scope
- identify missing dependencies
- verify whether differently named source files are actually different baselines or only equivalent aliases
- record normalization assumptions when testcase exports are not row-stable

### Entry

- at least one source artifact is available

### Exit

- scope is locked
- blockers are explicit
- baseline alias and normalization assumptions are explicit when relevant

## Phase 2 - PRD Audit

### Inputs

- PRD baseline
- optional supporting docs

### Actions

- audit state completeness
- audit logical closure
- audit data contract
- detect ambiguity
- detect hidden engineering cost

### Entry

- PRD is readable

### Exit

- audit report is complete
- blockers and confirm-items are explicit

## Phase 3 - Requirement-to-Testcase Mapping

### Inputs

- PRD audit conclusion
- testcase set

### Actions

- split the PRD into testable requirement points
- map requirement points to testcases
- map testcases back to requirements
- normalize testcase IDs, module inheritance, and continuation rows when the source export is not directly mappable

### Entry

- PRD and testcase scopes are aligned

### Exit

- each requirement point has a coverage conclusion
- each testcase has a disposition
- generated review-local testcase IDs are explicit when the source has no stable IDs

## Phase 4 - Gap Assessment

### Inputs

- draft matrix

### Actions

- classify missing, redundant, duplicate, invalid, mismatched, or not-executable cases
- propose adds, rewrites, merges, and removals
- draft a smoke subset if required

### Entry

- mapping is available

### Exit

- issue list is complete enough for review

## Phase 5 - Formal Review Meeting

### Inputs

- PRD audit report
- matrix
- issue log

### Actions

- review blockers first
- review smoke subset
- decide each open finding
- assign owners and due dates
- if a formal meeting has not happened yet, clearly mark decisions, owners, and due dates as proposed rather than final

### Entry

- review artifacts exist

### Exit

- high-priority items have decisions
- or a clearly marked draft action proposal exists when the meeting has not yet happened

## Phase 6 - Report and Closure

### Inputs

- final decisions
- updated artifacts

### Actions

- publish the final report
- update matrix and issue log
- convert Chinese `.csv` or `.tsv` artifacts to `GB2312` with the repository script before delivery
- mark closure state
- distinguish between draft review outputs and post-meeting final outputs

### Entry

- review decisions exist

### Exit

- final report is published
- closure state is explicit
- draft vs final status is explicit
