---
name: requirements-analysis
description: Analyze business, product, and software requirements into clear scope, actors, rules, constraints, risks, gaps, and acceptance criteria. Use when Codex needs to review a PRD, spec, ticket, idea, meeting notes, or vague request and turn it into structured, implementation-ready requirements or clarification questions.
metadata:
  short-description: Turn vague requirements into implementation-ready analysis
---

# Requirements Analysis

Analyze the request before proposing design or implementation.

## Core Workflow

1. Restate the problem in one short paragraph.
2. Separate stated facts from inferred assumptions.
3. Identify users, actors, systems, and interfaces.
4. Extract functional requirements as concrete behaviors.
5. Extract non-functional requirements such as performance, safety, reliability, compatibility, compliance, localization, or operability.
6. List business rules, state transitions, validation rules, and data constraints.
7. Identify dependencies, external systems, configuration, and rollout constraints.
8. Identify edge cases, failure modes, and ambiguous areas.
9. Produce acceptance criteria that are observable and testable.
10. If useful, summarize implementation impact on APIs, data models, UI, jobs, permissions, and testing.

## Source Handling

If the user provides a document or ticket, cite the exact section, file, or quoted requirement when possible.

If the source is incomplete, explicitly mark the gap instead of guessing.

If the analysis depends on an existing codebase, inspect the relevant code before concluding that a requirement is missing or easy to implement.

## Output Format

Prefer this structure when producing a full analysis:

### Summary

State the problem, goal, and scope in plain language.

### Requirements

List the concrete functional and non-functional requirements.

### Rules And Constraints

List business rules, validation, dependencies, permissions, timing, and environmental constraints.

### Risks And Gaps

List ambiguities, conflicts, missing information, edge cases, and likely failure modes.

### Acceptance Criteria

Write concise, testable acceptance criteria.

### Open Questions

Ask only the questions that materially change implementation or scope.

## Quality Bar

Prefer precise language over product-manager filler.

Convert vague phrases like "support", "optimize", or "handle" into explicit behavior.

Call out contradictions between different sources.

Distinguish required behavior from nice-to-have behavior.

Make the smallest reasonable set of assumptions and label them.

When the request is already specific, keep the analysis short and avoid inventing unnecessary process.
