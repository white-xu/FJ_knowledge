# Style Patterns

This reference distills two useful document styles.

## Pattern A: Rule-heavy structured requirement style

Use this pattern when the source contains many status rules, switches, mutual exclusions, or state transitions.

Recommended features:
- Split sections by capability and rule domain
- Use tables for switches, state transitions, preconditions, and branch behavior
- Make "scope in / scope out" explicit
- Highlight mutual exclusion, dependency, and recovery logic

Best fit:
- cross-module features
- settings and control flows
- online/offline or enable/disable state management

## Pattern B: Module-heavy functional definition style

Use this pattern when the source is centered on several linked modules or pages that together form a feature chain.

Recommended features:
- Start with overall business chain
- Follow with one section per module/page/capability
- Add a dedicated "业务前后逻辑说明" section to connect upstream/downstream behavior
- End with "异常与边界场景" and "待确认项"

Best fit:
- development handoff documents
- page and capability bundles
- features with clear entry points and downstream effects

## Selection rule

- Prefer Pattern A when the source is dominated by rules and states.
- Prefer Pattern B when the source is dominated by modules and feature flow.
- Combine both when a feature has multiple modules and each module carries important state rules.