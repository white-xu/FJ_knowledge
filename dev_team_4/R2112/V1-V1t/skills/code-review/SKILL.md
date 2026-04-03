---
name: code-review
description: Review the most recent git commit in the current directory, identify bugs, regressions, risky changes, and missing tests, then present findings and concrete fix suggestions for user confirmation before making any code changes. Use when the user asks to inspect the latest commit, review the newest submission, check what the most recent change broke, or audit the current directory's latest git commit before fixing issues.
---

# Code Review

Review only the latest commit in the current working tree unless the user explicitly asks for a different range.

## Workflow

1. Inspect the latest commit with commit metadata and changed files.
2. Read the relevant diffs and surrounding code needed to judge behavior.
3. Prioritize findings that can cause incorrect behavior, regressions, safety issues, or missing coverage.
4. Report findings first, ordered by severity, with file and line references when possible.
5. Include a brief fix suggestion for each finding.
6. Stop and wait for user confirmation before editing code.
7. After confirmation, implement only the approved fixes, run targeted validation, and summarize the result.

## Review Scope

Focus on:
- Functional bugs
- Behavioral regressions
- Error handling gaps
- Edge cases introduced by the commit
- Missing or inadequate tests
- Risky assumptions not supported by the code

De-emphasize:
- Pure style nits unless they hide a real defect
- Unrelated pre-existing issues outside the latest commit, unless the commit makes them worse

## Output Format

When reporting the review, use this structure:

### Findings

List concrete issues first. For each finding, include:
- Severity: high, medium, or low
- Why it is a problem
- Where it appears, with file references and line numbers when available
- A concise modification suggestion

If no issues are found, state that explicitly and mention residual risk or missing validation if relevant.

### Confirmation Gate

End the review by asking whether to apply the suggested fixes. Do not modify files before the user confirms.

## Fix Phase

After the user confirms:
- Edit only the approved areas
- Preserve unrelated user changes
- Run the smallest useful validation available
- Report what changed and what was verified
- If validation cannot run, say so plainly

## Trigger Examples

Use this skill for requests such as:
- Review the latest commit in this repo and tell me what is wrong before fixing anything.
- Check the newest git commit under the current directory and give me repair suggestions for confirmation.
- 审查当前目录最近一次 git commit，指出问题和修改意见，等我确认后再修复。
