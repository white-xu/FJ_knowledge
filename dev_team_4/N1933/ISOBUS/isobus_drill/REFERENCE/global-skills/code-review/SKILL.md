---
name: code-review
description: Performs automated code review on pull requests with confidence-based scoring and guideline compliance. Use when the user asks for a code review, PR review, or to review changes against CLAUDE.md or project rules.
---
# Code Review

Automated code review for pull requests using confidence-based scoring to filter false positives. Use GitHub CLI (`gh`) for PR data, diffs, blame, and posting comments.

## Quick Start

1. Check if the PR needs review (skip if closed, draft, trivial, or already reviewed).
2. Gather project guidelines (CLAUDE.md, `.cursor/rules/*.mdc`, RULE.md).
3. Summarize the PR changes.
4. Review across five dimensions (see below), then score each issue 0–100 and filter out &lt;80.
5. Post a comment with the result (or "No issues found" if none meet threshold).

## Eligibility Check

Before and after review, verify the PR is still eligible. Do **not** proceed if:

- PR is closed or draft
- PR is trivial or automated and obviously OK
- PR already has a review from this workflow

Use `gh pr view` to determine state.

## Gathering Guidelines

Collect paths (and contents when needed) for:

- Root **CLAUDE.md** (if present)
- **CLAUDE.md** in directories that contain modified files
- **.cursor/rules/** (Cursor project rules)
- **RULE.md** in the repo (if present)

Only flag guideline issues when the guideline **explicitly** calls out that point. CLAUDE.md is written for code authoring; not every instruction applies to review.

## Review Dimensions

Perform these checks and collect issues with a short reason (e.g. "CLAUDE.md adherence", "bug", "historical context", "prior PR comment", "code comment"):

1. **Guideline compliance**: Audit changes against CLAUDE.md / .cursor/rules / RULE.md.
2. **Obvious bugs**: Shallow scan of the diff only. Focus on large bugs; avoid nitpicks and likely false positives.
3. **Historical context**: Use git blame and history on modified code; identify issues in light of that context.
4. **Prior PR comments**: Check previous PRs that touched these files; note comments that may apply to this PR.
5. **Code comments**: Ensure changes comply with any guidance in comments in the modified files.

Do not run build, typecheck, or linter. Assume CI runs those separately.

## Confidence Scoring

For each issue, score 0–100. For guideline-based issues, confirm the guideline explicitly mentions the issue.

| Score | Meaning |
|-------|--------|
| 0 | False positive or pre-existing; does not stand up to scrutiny |
| 25 | Might be real but unverified; if stylistic, not explicitly in guideline |
| 50 | Real but possibly nitpick or rare; not very important relative to PR |
| 75 | Likely real, will be hit in practice; important or directly in guideline |
| 100 | Definitely real, frequent in practice; evidence directly confirms |

**Filter**: Drop any issue with score &lt; 80. If no issues remain, post "No issues found" (or skip posting per user preference).

## False Positives to Avoid

Do **not** report:

- Pre-existing issues (not introduced in this PR)
- Things that look like bugs but are not
- Pedantic nitpicks a senior engineer would skip
- Issues linters/typecheckers/compilers would catch (imports, types, formatting, style)
- General quality (test coverage, docs) unless required in guideline
- Guideline points explicitly silenced in code (e.g. lint ignore)
- Likely intentional or directly related behavior changes
- Real issues on lines the user did **not** modify in this PR

## Posting the Review

Use `gh pr comment` to post. Keep output brief; avoid emojis; link every finding.

**Link format** (required for GitHub to render):

- `https://github.com/owner/repo/blob/<full-sha>/path/file.ext#L<start>-L<end>`
- Use **full** SHA (no `$(git rev-parse HEAD)` in the comment body)
- Use `#L` and line range; include at least 1 line of context (e.g. lines 5–6 → link `L4-L7`)

**Comment when there are issues:**

```markdown
### Code review

Found N issues:

1. <brief description> (CLAUDE.md says "<...>" | bug due to <snippet>)

<link to file and line with full SHA and line range>

2. ...
```

**Comment when no issues:**

```markdown
### Code review

No issues found. Checked for bugs and guideline compliance.
```

Cite and link each issue; if referring to a guideline file, link it.

## Additional Resources

- For troubleshooting, configuration, and technical details, see [reference.md](reference.md).
- For comment and link examples, see [examples.md](examples.md).
