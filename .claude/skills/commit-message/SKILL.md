---
name: commit-message
description: Generate a commit message for all staged changes in the current repo
---

## Steps

1. Run `git diff --staged` and `git status` in parallel to understand what is staged.
2. Analyse the changes — focus on the *why*, not just the *what*.
3. Draft a commit message in this format:

```
<type>: <short summary under 72 chars>

<optional body — 1-2 sentences on the why if the summary isn't enough>
```

**Types:** `add`, `fix`, `update`, `remove`, `refactor`, `docs`, `config`, `chore`

## Rules

- Lead with the type prefix (`add:`, `fix:`, etc.)
- Summary line must be under 72 characters
- Use imperative mood ("add X", not "added X")
- Focus on intent over implementation detail
- Ask for confirmation before committing — never commit automatically
