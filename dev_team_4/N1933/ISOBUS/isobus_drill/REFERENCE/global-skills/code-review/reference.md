# Code Review — Reference

Detailed troubleshooting, configuration, and technical notes for the code-review skill.

## Requirements

- Git repository with GitHub integration
- GitHub CLI (`gh`) installed and authenticated
- Project guidelines (CLAUDE.md, `.cursor/rules`, or RULE.md) optional but recommended

## Troubleshooting

### Review takes too long

Large PRs take longer. Consider splitting into smaller PRs. The skill runs a single agent over multiple dimensions; thoroughness is prioritized.

### Too many false positives

- Default confidence threshold is 80; most false positives are filtered.
- Make CLAUDE.md or project rules more specific.
- Re-check whether the flagged issue is actually valid.

### No review comment posted

Check:

- PR is closed (reviews skipped)
- PR is draft (reviews skipped)
- PR is trivial/automated (reviews skipped)
- PR already has a review (reviews skipped)
- No issues scored ≥80 (no comment, or "No issues found" only)

### Link formatting broken

Links must follow:

```
https://github.com/owner/repo/blob/[full-sha]/path/file.ext#L[start]-L[end]
```

- Use full SHA (not abbreviated)
- Use `#L` notation
- Include line range with at least 1 line of context

### GitHub CLI not working

- Install: [GitHub CLI](https://cli.github.com/) (e.g. `brew install gh` on macOS)
- Authenticate: `gh auth login`
- Ensure the repo has a GitHub remote

## Configuration

### Confidence threshold

Default is 80. To change, edit the "Filter" section in SKILL.md: replace "80" with your preferred value (0–100).

### Customizing review focus

Edit SKILL.md "Review Dimensions" to add or emphasize:

- Security-focused checks
- Performance analysis
- Accessibility
- Documentation quality

## Technical Details

### Scoring

- Each issue is scored 0–100 independently.
- Scoring considers evidence strength and whether the guideline explicitly mentions the point (for guideline issues).
- Threshold (default 80) filters low-confidence issues.

### GitHub integration

The skill assumes `gh` is used for:

- PR details and diffs (`gh pr view`, `gh pr diff`)
- Repository and blame data (e.g. via `gh` and local git)
- Posting comments (`gh pr comment`)

No other tools are required by the skill definition; the environment must provide `gh` and git.

## Best Practices

- Maintain clear CLAUDE.md or .cursor/rules for better compliance checking.
- Trust the 80+ threshold to reduce noise.
- Run on all non-trivial PRs; use findings as a starting point for human review.
- Update guidelines based on recurring review patterns.

## When to use

- All PRs with meaningful changes
- PRs touching critical paths
- PRs from multiple contributors
- When guideline compliance matters

## When not to use

- Closed or draft PRs (skipped anyway)
- Trivial or automated PRs (skipped anyway)
- Urgent hotfixes that must merge immediately
- PRs already reviewed (skipped anyway)
