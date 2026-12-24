---
name: atomic-worktree
description: Create a dedicated Git worktree, sign atomic commits, rebase, push, and remove the worktree.
version: 0.0.1
---

# Dedicated Git Worktree Atomic Commit

* **Author:** Sarvex ☠ Jatasra (`sarvex.jatasra@gmail.com`)
* **Version:** `0.0.1`
* **Status:** Active
* **Standard:** ASD-STE100 Issue 9

## Steps

1. Create a dedicated Git worktree under `~/Knowledge/worktrees/` from `origin/main`.
2. Do not use `/tmp` or share the primary checkout across concurrent sessions.
3. Verify `user.name`, `user.email`, `gpg.format=ssh`, `commit.gpgsign=true`, and `core.hooksPath=.githooks`.
4. Edit only the files assigned to the task.
5. Run format checks, strict lint checks, and scoped tests.
6. Stage only explicitly owned paths.
7. Commit with `git commit -s` to record the DCO `Signed-off-by:` trailer.
8. Do not pass `--no-verify` or `--no-gpg-sign`.
9. Fetch and rebase onto `origin/main` before each push.
10. Audit `git log -n 1 --format=fuller --show-signature` and remove the finished worktree.
