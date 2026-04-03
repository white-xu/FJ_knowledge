---
name: spr-prd-to-vcu-solution
description: Analyze precision-spraying PRD documents in PDF or Markdown and produce a VCU software solution document. Use when Codex needs to read a PRD written from the upper-computer UI perspective, extract the lower-machine VCU responsibilities, define CAN/config/report/control behavior, and draft an implementation-oriented VCU design or solution document.
metadata:
  short-description: Convert spraying PRDs into VCU-side software solution docs
---

# Spr PRD To VCU Solution

Convert a product requirement document into a VCU-side software solution, not a rewritten PRD.

Read [references/vcu-solution-template.md](references/vcu-solution-template.md) before drafting the final document.

## Workflow

1. Identify the input format.
If the source is PDF, convert it to Markdown first using the available file-to-markdown workflow.
If the source is already Markdown, read it directly.

2. Build the system model.
Separate the upper computer, VCU, sensors, actuators, valves, flow meters, wheel sensors, CAN messages, and operator actions.

3. Translate UI-facing requirements into VCU responsibilities.
For each page, control, parameter, status, and alarm in the PRD, answer:
- What configuration or command must the upper computer send to VCU?
- What state, measurement, or fault must VCU report back?
- What local control logic must VCU execute?
- What hardware abstraction, protection, or fallback is required in VCU?

4. Separate requirement classes.
Extract and label:
- Configuration items
- Runtime commands
- Telemetry and status reporting
- Control algorithms
- State machines and mode switching
- Fault detection and protection
- Calibration and persistence
- Compatibility and upgrade constraints

5. Fill missing lower-machine details by inference, but mark every inference explicitly.
Do not present inferred protocol fields, timing, or persistence rules as confirmed facts.

6. Produce a VCU software solution document with implementation-oriented sections.
Prefer interface definitions, control strategy, data flow, state transitions, and fault handling over UI wording.

## Analysis Rules

Treat the PRD as upper-computer intent, not as direct VCU implementation guidance.

Prefer VCU language such as configuration item, command, report signal, actuator output, sensor input, local state, and protection logic.

When the PRD says a user can set or see something, map it into one or more of these:
- VCU receives a configuration message
- VCU stores a parameter
- VCU validates the value range
- VCU applies the parameter in runtime control
- VCU reports status, result, or fault

When the PRD describes a workflow, identify the trigger, preconditions, runtime behavior, exit conditions, timeout behavior, and fault behavior.

When the PRD omits protocol details, provide a proposed message definition with field name, direction, unit, range, update timing, and notes, and mark it as proposed.

When the PRD omits persistence behavior, explicitly decide whether each parameter is volatile, work-session scoped, or EEPROM/flash persisted, and mark uncertain cases as open questions.

When the PRD contains UI-only text with no VCU impact, exclude it from the solution or place it in a short "Out of VCU scope" section.

## Output Requirements

Use the template in `references/vcu-solution-template.md`.

At minimum, the final document should cover:
- Background and scope of the VCU side
- System boundary and responsibility split between upper computer and VCU
- Inputs, outputs, and dependent hardware
- Configuration parameters and validation rules
- Runtime command handling
- Reporting and feedback signals
- Control logic and state machine
- Fault handling and degraded strategy
- Data persistence strategy
- CAN or protocol design proposal
- Implementation impact and test points
- Open issues and assumptions

## Quality Bar

Be concrete. Replace vague statements like "VCU supports precise spraying" with specific control behavior, interfaces, and data paths.

Prefer tables for parameters, messages, faults, and state transitions.

Call out contradictions between PRD text, hardware constraints, and existing VCU behavior.

If a requirement cannot be implemented safely on the VCU without more information, say so and list the blocking question.

If an existing codebase is available, inspect relevant modules before claiming a feature is new.

## Default Section Mapping

Use this mapping when reading PRD content:
- Feature switch or enable option -> configuration item plus startup/default behavior
- UI numeric parameter -> unit, range, default, persistence, validation, and application timing
- Button or user action -> upper-computer command plus VCU acknowledgement/result
- Displayed status -> VCU report field, source, refresh timing, and abnormal value handling
- Alarm or warning -> fault condition, debounce, latch/clear rule, and report behavior
- Automatic control behavior -> local VCU control loop, state machine, protection, and fallback

## Output Style

Write in concise engineering language.

Keep product wording only when quoting the source requirement.

Distinguish clearly between:
- Source requirement
- VCU interpretation
- Proposed design
- Open question
