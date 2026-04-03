---
name: vcu-log-analysis
description: Analyze VCU serial logs to locate faults using combined inputs such as symptom descriptions, software version, fault timestamp, CAN messages, and related engineering code context. Use when Codex needs to investigate embedded or vehicle-control issues from `.log`/`.txt` serial output, reconstruct event timing, propose root-cause hypotheses with evidence, identify suspicious modules, request additional logs or signals, and continue the analysis after new evidence is provided. When running inside VS Code and no code path is explicitly given, default to the currently opened workspace as the engineering code path.
---

# VCU Log Analysis

## Overview

Analyze VCU serial logs as an evidence-driven debugging task, not as keyword matching. Combine the log file with the user's fault symptom, version, fault time, CAN context, and code path to produce a defensible conclusion, a hypothesis list, and concrete next data to collect.

Prefer narrowing the scope around the reported fault time first. Expand outward only after you understand the event chain and the involved modules.

## Workflow

1. Normalize the available inputs.
2. Reconstruct the failure timeline.
3. Map the timeline to possible software modules or state transitions.
4. Produce findings with confidence and evidence.
5. Request the next most valuable missing logs or signals when the current evidence is insufficient.
6. Continue the same analysis after the user provides additional logs.

## Step 1: Normalize Inputs

Collect and restate the inputs before analyzing:

- Log path and file type
- Reported symptom
- Software version or branch
- Fault time or approximate time window
- CAN frames or decoded signal context
- Relevant code path, if provided

If the user gives a code path such as `D:\gerrit\vcu_spr`, use it to map log strings, task names, state names, error codes, and control flow back to implementation.

If the analysis is running inside VS Code and the user does not provide a code path explicitly, default to the currently opened VS Code workspace as the engineering code path. Treat that workspace as the primary source for string search, state-machine tracing, and module ownership unless the user later overrides it with another path.

If the user gives only a vague symptom, extract or infer:

- What action was expected
- What actually happened
- Whether the fault is persistent, intermittent, or timing-sensitive
- Which subsystem is most likely involved: power, communication, state machine, actuator, sensor, config, safety, or storage

## Step 2: Build the First Timeline

Start from the reported fault time if available. Search a narrow time window first, then widen as needed.

Focus on:

- Boot or initialization markers
- Version or build banners
- Configuration load/start/success/fail messages
- Mode, state, and substate transitions
- Fault, warning, timeout, and retry messages
- UART/CAN send-receive events
- Enable or inhibit conditions
- Task scheduling drift, blocking, resets, or watchdog events

When the log is large, use `scripts/extract_log_window.py` to extract a time-centered slice before deeper reading.

## Step 3: Form Evidence-Backed Hypotheses

Generate a short ranked list of root-cause hypotheses. For each hypothesis, include:

- Why it matches the symptom
- The exact evidence from the log
- Conflicting evidence, if any
- What additional data would confirm or eliminate it

Do not claim a root cause from a single error string if the upstream trigger is unclear. Prefer causal chains such as:

`CAN signal missing -> precondition not met -> config apply skipped -> user sees configuration failure`

instead of:

`configuration failed because log says failed`

## Step 4: Use Code Context

If the engineering code path is available, inspect the code to:

- Locate the source of important log strings
- Trace the state machine and precondition checks
- Confirm timeout thresholds and retry logic
- Identify which module owns the failing operation
- Determine whether the log indicates the true cause or only a downstream symptom

Prioritize exact string searches and nearby logic over broad repository reading. Read only the files needed to support the evidence chain.

## Step 5: Produce the Output

Structure the answer with these sections when applicable:

### Fault Conclusion

State the current best conclusion and confidence level. If the evidence is incomplete, say so explicitly.

### Root-Cause Hypotheses and Evidence Chain

List the top hypotheses in ranked order. Tie each one to concrete log evidence, timing, and code behavior when available.

### Key Timeline

Present the critical event sequence around the failure. Keep it short and causal.

### Suspicious Modules

Name the likely involved modules or files, and why they are suspicious.

### Additional Logs or Signals Needed

Request only the next most diagnostic artifacts. Typical requests include:

- Earlier boot logs
- A wider time window around the fault
- Logs from peer modules
- Decoded CAN signals around the event
- Configuration request and response pairs
- Reproduction logs from a known-good run

## Step 6: Continue After More Evidence

If the user provides additional logs, continue from the current hypothesis set rather than restarting blindly.

Do this:

1. Re-evaluate which hypotheses are strengthened or weakened.
2. Update the event timeline.
3. Call out whether the new evidence changes the leading conclusion.
4. Request the next missing artifact only if uncertainty remains material.

## Output Discipline

Keep the analysis explicit and reviewable:

- Quote only the minimum log fragments needed
- Distinguish facts, inferences, and assumptions
- Separate symptom, trigger, and downstream effect
- Be careful with time alignment if multiple clocks or timestamp formats may exist
- Say when the available evidence supports only a probable cause, not a confirmed cause

## Resources

Use these bundled resources selectively:

- `references/analysis-playbook.md`: Read when you need a reusable checklist for fault classification, evidence grading, or follow-up data requests.
- `scripts/extract_log_window.py`: Run when the log is large and you need a bounded time window or keyword-filtered slice for analysis.

## Example Triggers

These requests should trigger this skill:

- `Analyze log file D:\log\0325.txt. The related code path is D:\gerrit\vcu_spr. Explain why configuration failed.`
- `Use the VCU serial log, symptom description, and CAN frames near 10:23:15 to decide whether spray interruption came from config failure or a state-machine fault.`
- `Reconstruct the key timeline from this log, list suspicious modules, and tell me which additional logs are needed to continue analysis.`
