# Checklists

## Requirement Checklist

Check whether the requirement set defines:

- scope and exclusions
- main flow
- reverse or cancel flow
- empty and error states
- field ranges and defaults
- units and conversions
- refresh and persistence behavior
- upgrade or compatibility behavior
- alarm or exception handling
- whether the requirement belongs to a shared base capability or implement-specific business logic
- whether the requirement behavior changes by implement type, brand, language, or configuration

## Testcase Checklist

Check whether the testcase set covers:

- main flow
- reverse or cancel flow
- boundary values
- exception recovery
- state transition
- configuration combinations
- precondition handling
- persistence, restart, upgrade, or compatibility impact
- shared base capability paths such as OTA, language, version, identity, diagnostics, or persistence when they are in scope
- implement-specific business paths for the actual equipment type in scope

Check whether each testcase has:

- a clear precondition
- a clear action
- an objective expected result
- an in-scope requirement source
- an identifiable mapping either to a shared capability or to an implement-specific business requirement

## Meeting Checklist

Confirm before the meeting:

- PRD audit report exists
- matrix exists
- issue list exists
- unresolved blockers are highlighted
- smoke subset draft exists if required
- shared capability issues and implement-specific issues are visibly separated when relevant

Confirm at meeting close:

- each high-priority item has a decision
- each open item has an owner
- each open item has a due date
- verification method is known

## Closure Checklist

Confirm before closure:

- final report is published
- matrix is updated
- issue log is updated
- closure state is explicit
- remaining risks are visible
- Chinese `.csv` or `.tsv` delivery files are converted to `GB2312` when they contain Chinese text
