# VCU Serial Log Analysis Playbook

Use this reference when the failure mode is unclear or the user provides mixed artifacts such as serial logs, CAN frames, and a code path.

## Fault Classification

Classify the issue early. A good first classification reduces blind searching.

- Initialization failure: boot, parameter load, hardware init, communication bring-up
- Configuration failure: apply, save, validate, ack/timeout, incompatible preconditions
- State-machine failure: expected state not reached, illegal transition, stuck transition
- Communication failure: missing frame, stale signal, CRC/counter mismatch, bus-off, timeout
- Control-path failure: command issued but enable condition missing or blocked
- Sensor/input failure: invalid range, stale data, dependency missing
- Safety/inhibit failure: emergency stop, interlock, watchdog, protection gate

## Evidence Grading

Rank evidence quality before concluding:

- Strong: exact timestamp alignment, direct log emitted by owning module, matching code path, repeated reproducibility
- Medium: correlated state transition, upstream warning before downstream failure, partial CAN support
- Weak: isolated error string, inferred subsystem without owning log, missing preceding context

Prefer one strong chain over several weak hints.

## Timeline Checklist

Reconstruct the failure using these anchors:

- Pre-fault system mode
- Trigger event or operator command
- Preconditions evaluated
- Incoming communication or sensor state
- Internal decision or transition
- Failure log or timeout
- Recovery, retry, fallback, or reset

If any anchor is missing, ask for the narrowest additional data that fills that gap.

## Questions to Test Each Hypothesis

For configuration failure:

- Was the configuration request actually received?
- Were validation preconditions met?
- Was the apply path entered?
- Was there an ack, timeout, retry, or rollback?
- Did another module reject or overwrite the config?

For communication failure:

- Was the expected CAN frame present at the right rate?
- Did decode logic mark the signal invalid or stale?
- Did sequence counters or CRC fail?
- Did the loss happen before the user-visible symptom?

For state-machine failure:

- Which state was expected next?
- Which condition blocked the transition?
- Is there a timeout or guard condition in code?
- Does the log show a fallback branch?

## Additional Data Request Patterns

Ask for one or two high-value artifacts at a time.

Good requests:

- `Please provide the full serial log from 30 seconds before to 30 seconds after the fault.`
- `Please provide the CAN request and response frames around the configuration command.`
- `Please provide a known-good comparison log from the same software version.`
- `Please provide debug logs from the modules involved in this function.`

Avoid broad requests like "send more logs" without saying what gap they fill.

## Output Template

Use this structure when the user asks for a formal analysis:

### 1. Conclusion

State the current best conclusion and confidence.

### 2. Evidence Chain

List the core log and code evidence in causal order.

### 3. Key Timeline

Summarize the event timeline around the fault.

### 4. Suspicious Modules

Point to the likely modules, tasks, or files.

### 5. Missing Evidence

Request the smallest additional logs or signals needed to confirm or reject the leading hypothesis.
