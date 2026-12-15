---
name: pull-request
description: Generate a pull request title and description for the current branch
---

## Steps

1. Run in parallel:
   - `git log main..HEAD --oneline` — all commits on this branch
   - `git diff main...HEAD` — full diff against main
2. Analyse ALL commits (not just the latest) to capture the full scope.
3. Draft the PR title and body:

**Title** — under 70 characters, imperative mood, high-level description.

**Body:**

```
## Summary
- <bullet — the why>

## What was changed
- <specific areas touched and why>

## Test plan
- [ ] <step to verify the change works>
- [ ] <edge case or regression to check>

## Notes
<optional — tradeoffs, follow-ups, known limitations>
```

## Rules

- Summary bullets should explain intent, not list files
- Test plan must be actionable checkboxes a reviewer can follow
- Present the description and ask for confirmation — never open the PR automatically
