# Phase 3 - Testcase Coverage Review

## Purpose

Build a two-way mapping between requirements and testcases, then judge whether the testcase set is complete, valid, and aligned.

## Review Rule

Do not mark a testcase set as complete until both directions are checked:

- requirement -> testcase
- testcase -> requirement

## Mapping Method

### Requirement to testcase

For each in-scope requirement point, record:

- source module
- source section or page
- priority
- linked testcase IDs or names
- coverage conclusion

### Testcase to requirement

For each testcase, record:

- source testcase ID or name
- whether the ID is source-native or generated for review traceability
- linked requirement point
- whether the testcase is still valid for the current scope

## Coverage Conclusions

Use only these standard values:

- `Covered`
- `Partially Covered`
- `Missing`
- `Redundant`
- `Duplicate`
- `Invalid`
- `Mismatch`
- `Not Executable`

## Problem Types

Use only these standard categories:

- missing scenario
- missing boundary
- missing reverse path
- missing exception recovery
- missing state transition
- missing persistence or recovery
- requirement mismatch
- requirement unclear
- duplicate testcase
- redundant testcase
- invalid testcase
- not executable

## Review Dimensions

Review every module across the following dimensions:

- main flow
- reverse or cancel flow
- boundary value
- exception and recovery
- state transition
- configuration combinations
- dependency or precondition handling
- persistence, upgrade, or compatibility impact

## Steps

1. Break the PRD into testable requirement points.
2. Normalize testcase module names and testcase names.
   - If the source has no stable testcase IDs, generate review-local IDs and say so explicitly.
   - If blank rows inherit the previous module or testcase context, normalize that rule before judging coverage.
3. Map requirement points to testcases.
4. Map testcases back to requirement points.
5. Judge each mapping result.
6. Record gap type and proposed action.

## Smoke Subset Rule

If a smoke subset is requested, define it separately after the full mapping is complete.

Recommended smoke selection logic:

- P0 or release-blocking user flow
- safety or critical control path
- key data calculation and display
- start, stop, and recovery paths
- high-frequency alarms
- upgrade or persistence sanity checks

## Entry Conditions

- PRD audit is complete.
- PRD scope and testcase scope match.

## Exit Conditions

- Each requirement point has a coverage conclusion.
- Each testcase has a disposition.
- Proposed additions, removals, or rewrites are identified.
- Any review-local testcase IDs and normalization assumptions are visible in the artifacts.

## Common Failure Modes

- Mapping one broad testcase to multiple detailed requirement points without checking expected-result precision
- Keeping legacy testcases that no longer match the requirement
- Assuming blank cells mean "not applicable" when the export format actually means "same as above"
- Missing negative or exit paths
- Marking a testcase as valid even though it has no objective expected result

## Outputs

- requirement-to-testcase matrix
- preliminary smoke subset
- issue log entries for gaps and mismatches
- explicit note when review-local testcase IDs were generated

## Suggested Artifact

Use [requirement-testcase-matrix.csv](../assets/templates/20-template-requirement-testcase-matrix.csv)
