---
description: Rebase current branch on top of fresh origin/main
---

Rebase the current branch on top of the latest `origin/main`:

1. Check for uncommitted changes with `git status`. If there are any, run `git stash --include-untracked` first.
2. Run `git fetch origin main`
3. Run `git rebase origin/main`
4. If the rebase fails due to conflicts, show me the conflicting files and ask how to proceed.
5. If the rebase succeeds, show the result of `git log --oneline -5`.
6. If the rebase changed a lockfile (such as `bun.lock`), reinstall packages with the matching package manager.
7. If changes were stashed in step 1, run `git stash pop`. If that causes conflicts, let me know.
