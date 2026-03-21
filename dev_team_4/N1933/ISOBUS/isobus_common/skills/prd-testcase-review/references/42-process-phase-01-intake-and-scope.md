# Phase 1 - Intake and Scope

## Purpose

Collect the source artifacts, confirm the review target, and lock the review boundary before deeper analysis begins.

## Inputs

Required for joint review:

- PRD file
- testcase file

Optional but useful:

- protocol or interface document
- changelog
- release note or release target
- prototype or UI spec
- known implementation constraints

## Steps

1. Register all input artifacts.
2. Confirm file type and readability.
3. Confirm version, date, and revision baseline.
4. Confirm review purpose.
5. Confirm review scope.
6. Confirm whether supporting documents are required before continuing.
7. If there are multiple similarly named source files, confirm whether they are truly different baselines or just equivalent aliases.
8. If the testcase export uses blank module cells, merged-row semantics, or continuation rows, record the normalization rule before mapping.

## Scope Types

Allowed scope definitions:

- full feature review
- smoke subset review
- regression review
- blocker-focused review

Recommended default:

- full feature review with a separately marked smoke subset

## Checks

Check the following before proceeding:

- Is the PRD the latest approved or intended review baseline?
- Does the testcase set belong to the same scope and version?
- Are the module names and release boundaries understandable?
- Are the source files readable and complete?
- Are there missing dependencies that would make later review unreliable?
- Do multiple filenames actually point to identical content?
- Will testcase row normalization be needed before mapping?

## Entry Conditions

- At least one source artifact exists.
- The review owner is known.
- The intended review result is known.

## Exit Conditions

- Input inventory is complete.
- Review scope is locked.
- Major missing dependencies are identified.
- The team knows whether the review can proceed, proceed with assumptions, or pause.
- Any baseline alias files and normalization assumptions are recorded.

## Blockers

Stop or pause when:

- PRD version is unknown or conflicting
- testcase source does not match the PRD scope
- key source files are unreadable
- required supporting protocol or interface material is missing for high-risk features

## Common Failure Modes

- Reviewing a testcase file against the wrong PRD version
- Treating renamed duplicate files as different baselines without verification
- Mixing full-review expectations with smoke-only artifacts
- Treating implementation behavior as requirement truth
- Failing to record scope exclusions
- Failing to record how blank-row or continuation-row testcase exports were normalized

## Outputs

- intake checklist
- input inventory
- scope statement
- blocker list, if any

## Suggested Artifact

Use [review-intake-checklist.md](../assets/templates/10-template-review-intake-checklist.md)
