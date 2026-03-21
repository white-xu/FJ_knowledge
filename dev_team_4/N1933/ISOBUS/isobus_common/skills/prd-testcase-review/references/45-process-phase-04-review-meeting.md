# Phase 5 - Formal Review Meeting

## Purpose

Resolve open findings, align on actions, and convert the review results into an executable correction plan.

## Participants

- product owner
- QA owner
- development or system owner
- review facilitator

Optional participants:

- release owner
- architecture owner
- protocol or interface owner

## Meeting Inputs

- PRD audit report
- requirement-to-testcase matrix
- issue log
- draft smoke subset

## Agenda

1. Confirm scope and baseline.
2. Review PRD blockers first.
3. Review smoke subset completeness.
4. Review high-risk modules.
5. Review remaining missing, redundant, duplicate, or invalid testcases.
6. Assign owners and due dates.
7. Confirm closure criteria.

## Decision Rules

For each finding, choose one result:

- accept as is
- revise PRD
- revise testcase
- add testcase
- remove testcase
- merge duplicate testcase
- defer with explicit risk

## Recording Rules

Record the following for each decision:

- issue ID
- decision
- rationale
- owner
- due date
- verification method
- whether the item blocks release, review closure, or smoke completeness

## Entry Conditions

- PRD audit is complete.
- Matrix and issue log are available.

## Exit Conditions

- All high-priority open items have a decision.
- All remaining open items have owners and due dates.
- The smoke subset is confirmed if required.

## Common Failure Modes

- Starting with minor testcase wording instead of blockers
- Discussing implementation assumptions without recording whether the PRD must change
- Leaving actions without owners
- Closing the meeting without a verification method

## Outputs

- meeting minutes
- action list
- updated issue log
- updated matrix
