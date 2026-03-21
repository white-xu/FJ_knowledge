# Precision Planter Review Case

This file is a project-specific example that applies the generic PRD + testcase review workflow to the current precision planter review task.

Recommended companion domain reference:

- `references/32-domain-planter-profile-zh.md`

## Input Files

- PRD: `Prd/PRD_ISOBUS_VCU_Precision Planter.pdf`
- Testcase set: `TestCase/播种机+条播机用例集.csv`

## Recommended Review Mode

- Full feature review
- Separately identify a smoke subset

## Focus Areas

- VT language behavior and language fallback
- main screen and softkey behavior
- manual mode, automatic mode, and TC-SC takeover
- fertilizer calibration workflow
- motor setting and motor debug behavior
- hopper state, warning threshold, and alarms
- totals, speed source, and demo mode
- brand and SN branching
- OTA flow and interruption handling

## Known High-Risk Gaps Identified During Initial Analysis

- PRD requests VT English and Russian support, but the testcase comments already contain an implementation-side assumption that only English is available.
- The PRD notes that part of the workflow diagram still needs updating, which means some flow closure may still be incomplete.
- The testcase set does not yet clearly cover position sensor type, position calibration, and lift threshold logic.
- The testcase set does not yet clearly cover single-seed rate and seeding offset statistics.
- The testcase set does not yet clearly cover item-library upper-limit handling, last-item deletion constraints, and related control visibility.
- The testcase set does not yet clearly cover TC-Basic and DDOP-related verification points.
- The testcase set does not yet clearly cover auto-stop behavior when exiting hopper-emptying pages.

## Suggested Execution Order

1. Complete intake and scope lock.
2. Audit the PRD and record blockers.
3. Normalize testcase modules and map requirements to testcases.
4. Classify uncovered or mismatched points.
5. Run the formal review meeting.
6. Publish the final report and smoke subset recommendation.

## Suggested Output Filenames

- `2026-03-18_precision-planter_review-intake-checklist.md`
- `2026-03-18_precision-planter_prd-audit-report.md`
- `2026-03-18_precision-planter_requirement-testcase-matrix.csv`
- `2026-03-18_precision-planter_review-issue-log.csv`
- `2026-03-18_precision-planter_final-review-report.md`