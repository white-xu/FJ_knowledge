---
name: prd-requirement-analysis
description: Analyze a PRD or requirement for an embedded software or firmware project against the existing codebase and produce an implementation plan. Use when the user asks to assess affected modules, estimate implementation scope, prepare a development plan, review embedded requirement completeness, or turn a requirement into an engineering change proposal/plan grounded in the current repository structure, hardware constraints, and verification needs.
---

# PRD Requirement Analysis

Analyze embedded software requirements against the current repository and produce a minimal, implementation-oriented plan.

## Workflow

1. Find `code/代码说明.md` first and read it to understand the code layout, software architecture, module boundaries, and runtime flow.
2. If `code/代码说明.md` is missing, search for equivalent architecture or repository overview documents, then state the fallback source you used.
3. Identify the embedded context before proposing changes: target MCU or SoC, board or product variant, RTOS or bare-metal model, bootloader/application split, peripherals, external chips, buses, and production constraints.
4. Read the user's requirement carefully and map it to the affected modules, drivers, middleware, protocol stacks, state machines, tasks, interrupts, data models, configuration, manufacturing parameters, and diagnostic paths.
5. Build a bidirectional traceability view from requirement to design area, code area, and verification item. Use stable IDs or filenames whenever the repository already has them.
6. Prefer reusing existing components, services, drivers, HAL layers, utility functions, protocol parsers, state machines, and extension points before proposing new abstractions.
7. Keep the proposed change set as small as possible. Do not modify unrelated code paths.
8. Avoid adding dependencies unless strictly necessary. If a new dependency is required, explain why existing project capabilities are insufficient and what the footprint or integration cost is.
9. Keep the plan consistent with the repository's existing coding style, layering, naming, interrupt model, concurrency model, and hardware access conventions.
10. Check requirement completeness for embedded-specific concerns:
    - startup, initialization order, power-on defaults, and shutdown behavior
    - periodic scheduling, ISR/task handoff, latency, timeout, retry, and watchdog interactions
    - normal, degraded, fault, recovery, upgrade, sleep, and wake-up modes
    - communication details such as units, scaling, endianness, CRC, frame format, version compatibility, and error codes
    - NVM layout, calibration or factory parameters, backward compatibility, and migration handling
    - resource budgets including flash, RAM, stack, CPU time, bus bandwidth, power, and boot time
11. Identify safety, security, and diagnosability implications. Call out hazards, fail-safe behavior, fault detection, logging, alarms, and serviceability requirements when they are relevant.
12. Identify the concrete implementation steps, affected files or likely file locations, interface changes, configuration changes, hardware interaction changes, and validation approach.
13. Include the tests, build steps, static analysis, hardware-in-the-loop checks, and on-target validation that should be run after implementation.

## Output Requirements

Generate a Markdown plan file under `WORKFLOW/PLAN`.

The output file must:

1. Use the source requirement's basename with a `.md` suffix when there is a clear input filename.
2. Otherwise use a concise descriptive filename that matches the requirement topic.
3. Describe the overall implementation approach.
4. List the files involved in the change.
5. Explain the purpose of each file change.
6. Record risks, open questions, assumptions, or follow-up recommendations.
7. State the hardware scope and software scope explicitly.
8. Include requirement-to-module-to-test traceability when the repository information is sufficient.
9. Include state or mode transitions affected by the change.
10. Include resource or timing impact when the feature can affect real-time behavior or memory footprint.
11. Distinguish verified facts from inferred assumptions and unresolved requirement gaps.

## Recommended Output Structure

Use this structure unless the user asks for a different format:

1. Requirement summary
2. Current architecture and relevant modules
3. Hardware and runtime assumptions
4. Affected files and intended changes
5. Control flow, state machine, or protocol impact
6. Data contract and compatibility impact
7. Resource and timing impact
8. Verification plan
9. Risks, ambiguities, and follow-up questions

## Writing Guidance

Keep the document practical and engineering-facing.

- Separate confirmed facts from assumptions.
- Name modules and files concretely whenever the repository structure makes them identifiable.
- Use requirement-style wording that is specific and testable; reject vague terms like "optimize", "support", or "fast" unless measurable acceptance criteria are provided.
- Call out unclear requirements, state coverage holes, hardware dependencies, boundary conditions, and hidden engineering costs.
- Prefer interface contracts with explicit units, ranges, tolerances, timing, and error handling over narrative descriptions.
- Flag any requirement that cannot yet be verified on host-only tests and needs bench, board, or system-level validation.
- For C or C++ firmware code, consider secure-coding and undefined-behavior risks when the requirement affects memory, concurrency, arithmetic, buffers, or low-level hardware access.
- Do not invent repository details that were not verified from the codebase.
