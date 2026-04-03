# VCU Software Solution Template

Use this template when the skill needs to output a full VCU solution document.

## 1. Document Purpose

State which PRD is being analyzed, what product or module it covers, and that this document defines the VCU-side software solution.

## 2. Scope

List what is in VCU scope and what remains in upper-computer, cloud, app, or test-tool scope.

## 3. System Context

### 3.1 Role Split

Describe upper computer, VCU, sensors, actuators, and communication links.

### 3.2 Hardware And Signals

List relevant hardware inputs and outputs.

Suggested table columns:
- Item
- Direction
- Source or target
- Unit
- Description

## 4. Requirement Mapping

Map each relevant PRD requirement into VCU responsibilities.

Suggested table columns:
- PRD item
- Source summary
- VCU responsibility
- Notes
- Status: confirmed or proposed

## 5. Configuration Design

Define every parameter VCU must accept or store.

Suggested table columns:
- Parameter
- Meaning
- Unit
- Range
- Default
- Persistence
- Validation
- Source

## 6. Command And Interaction Design

Describe runtime commands from upper computer to VCU and the expected response behavior.

Suggested table columns:
- Command
- Trigger
- Preconditions
- VCU action
- Ack or result
- Timeout or retry

## 7. Reporting Design

Define telemetry, status, work results, and fault reporting.

Suggested table columns:
- Signal
- Meaning
- Direction
- Unit
- Update timing
- Source logic
- Notes

## 8. Control Strategy

Describe the local VCU control logic.

Include as needed:
- Mode definitions
- State machine
- Flow or pressure control strategy
- Section and nozzle control
- Speed source handling
- Calibration usage
- Interlocks and protections

## 9. Fault Strategy

List fault conditions, detection rules, and degraded behavior.

Suggested table columns:
- Fault
- Trigger condition
- Detection timing
- VCU behavior
- Clear condition
- Report strategy

## 10. Data Persistence Strategy

State which values are session-only, retained, or persisted to EEPROM or flash.

## 11. Protocol Proposal

If the PRD does not define lower-machine protocol details, propose them here.

Suggested table columns:
- Message or PGN
- Direction
- Field
- Byte or bit
- Unit
- Range
- Description
- Status: confirmed or proposed

## 12. Software Impact

List affected VCU modules, tasks, drivers, storage, diagnostics, and test impact.

## 13. Test Focus

List the main software verification points.

## 14. Assumptions And Open Questions

Separate assumptions from unresolved questions.
