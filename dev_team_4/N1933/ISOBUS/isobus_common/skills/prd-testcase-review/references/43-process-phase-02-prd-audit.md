# Phase 2 - PRD Audit

## Purpose

Evaluate whether the PRD is clear enough, closed enough, and testable enough to support meaningful testcase review.

## Rule

Always complete this phase before finalizing testcase conclusions for a joint review.

## Audit Dimensions

Use the following five dimensions.

### 1. UI and state completeness

Check whether the PRD defines:

- initial state
- empty state
- loading state
- error state
- partial-data state
- disabled, hidden, and read-only states
- success and completion feedback

Flag as:

- `UI State Incomplete`

### 2. Logical loop closure

Check whether each user path has a clear forward path and reverse or exit path.

Examples:

- start and stop
- enable and disable
- create and edit and delete
- enter and cancel and save and recover

Flag as:

- `Logical Loop Unclosed`

### 3. Data and interface contract

Check whether the PRD defines:

- field types and ranges
- required and optional rules
- default values
- units and conversions
- refresh frequency
- source of truth
- persistence and reset behavior
- out-of-range handling

Flag as:

- `Data Contract Vague`

### 4. Ambiguity

Find language that cannot be translated into objective tests.

Typical examples:

- optimize
- reasonable
- quickly
- correctly
- stable
- appropriate
- as needed

Flag as:

- `Ambiguous Requirement`

### 5. Hidden engineering cost

Identify work that is not described as a product feature but is clearly required.

Typical sources:

- compatibility
- migration
- persistence
- telemetry
- protocol mapping
- object pool updates
- versioning
- OTA or upgrade behavior
- multi-endpoint support

Flag as:

- `Hidden Time Cost`

## Steps

1. Read the full PRD or all in-scope chapters.
2. Extract modules, workflows, states, interfaces, and formulas.
3. Audit the PRD across the five dimensions.
4. Classify findings into blockers and confirm-items.
5. Score the PRD.
6. Decide whether testcase review may proceed normally, proceed with risk, or pause.

## Scoring

Recommended scoring model:

- Start from 100.
- Deduct for each blocker.
- Deduct for each detail-to-confirm.
- Deduct for each hidden time cost.

Recommended interpretation:

- `90-100`: ready for testcase review
- `80-89`: reviewable with tracked risks
- `60-79`: major clarification required
- `<60`: do not treat testcase review conclusions as final

## Entry Conditions

- Intake and scope are complete.
- PRD source is readable.

## Exit Conditions

- PRD audit report is published.
- Blockers and confirm-items are explicit.
- The team knows whether testcase review can continue.

## Common Failure Modes

- Skipping workflow closure because the UI looks complete
- Treating formulas without units or ranges as complete
- Assuming behavior from current implementation
- Letting unresolved ambiguity leak into testcase expected results

## Outputs

- PRD audit report
- blocker list
- confirm-item list
- score and core conclusion

## Suggested Artifact

Use [prd-audit-report.md](../assets/templates/11-template-prd-audit-report.md)
