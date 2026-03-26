# Code Review — Examples

## Comment with issues

Example review comment when 3 issues are found (all ≥80 confidence):

```markdown
### Code review

Found 3 issues:

1. Missing error handling for OAuth callback (CLAUDE.md says "Always handle OAuth errors")

https://github.com/owner/repo/blob/1d54823877c4de72b2316a64032a54afc404e619/src/auth.ts#L67-L72

2. Memory leak: OAuth state not cleaned up (bug due to missing cleanup in finally block)

https://github.com/owner/repo/blob/1d54823877c4de72b2316a64032a54afc404e619/src/auth.ts#L88-L95

3. Inconsistent naming pattern (src/conventions/CLAUDE.md says "Use camelCase for functions")

https://github.com/owner/repo/blob/1d54823877c4de72b2316a64032a54afc404e619/src/utils.ts#L23-L28
```

## Comment with no issues

```markdown
### Code review

No issues found. Checked for bugs and guideline compliance.
```

## Link format

Correct:

```
https://github.com/owner/repo/blob/c21d3c10bc8e898b7ac1a2d745bdc9bc4e423afe/package.json#L10-L15
```

- Full SHA: `c21d3c10bc8e898b7ac1a2d745bdc9bc4e423afe`
- `#L10-L15` for lines 10–15
- Add context: if the finding is on line 12, use something like `L11-L13` or `L10-L15`

Incorrect:

- `https://github.com/owner/repo/blob/$(git rev-parse HEAD)/file.ts#L1` — dynamic commands do not render in Markdown; use the actual SHA.
- Abbreviated SHA in the URL — use full 40-character SHA.

## Confidence examples

- **0**: "Maybe we should use a constant here" — style nitpick not in CLAUDE.md → do not report.
- **25**: "This could throw in edge case X" — possible but unverified → do not report (below 80).
- **50**: "Null check is missing but only in rare path" — real but minor → do not report (below 80).
- **75**: "CLAUDE.md says 'Always validate input'; this endpoint does not validate" — explicit guideline + clear violation → report.
- **100**: "Buffer is written without bounds check; CLAUDE.md says 'Never write past buffer size'" — definite bug, guideline matches → report.
