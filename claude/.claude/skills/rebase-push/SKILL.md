---
name: rebase-push
description: Rebase the current branch onto the latest main/master, fix conflicts, and force push
disable-model-invocation: true
allowed-tools: Bash, Read, Edit, Write, Grep, Glob
---

# Rebase onto the Latest Base Branch

Running this skill authorizes force pushing the current branch, and only that branch.

## Steps

1. **Determine the base branch** (`main` or `master`):

   ```bash
   git ls-remote --symref origin HEAD
   ```

2. **Check it is safe to start.** Stop and tell the user if:

   - HEAD is detached, or the current branch is the base branch.
   - `git status` shows uncommitted changes to tracked files. Do not stash them; the stash is shared between worktrees.
   - A rebase or merge is already in progress.

3. **Fetch and rebase.** Rebase onto `origin/<base>`. Do not check out or pull the local base branch, since another worktree may have it checked out.

   ```bash
   git fetch origin
   git rebase origin/<base>
   ```

4. **Resolve conflicts**, one commit at a time:

   - During a rebase the sides are swapped: "ours" is the base branch and "theirs" is the commit being replayed.
   - Read `git show REBASE_HEAD` and the base branch's history for the file to learn what each side intended. Keep both intents rather than picking a side wholesale.
   - Regenerate lockfiles and other generated files instead of merging them by hand.
   - Stage the resolved files and run `GIT_EDITOR=true git rebase --continue`. If the commit is now empty because the base already has the change, use `git rebase --skip`.
   - If both sides changed the same behavior in incompatible ways and the right answer is unclear, ask the user before continuing.

5. **Verify, if there were conflicts.** Build and run the tests for the affected code, following the project's CLAUDE.md. If something fails because of the rebase, fix it and commit the fix. If it can't be fixed, stop without pushing and report the failure.

6. **Force push:**

   ```bash
   git push --force-with-lease --force-if-includes origin HEAD
   ```

   If this is rejected, the remote has commits that were never in the local branch. Show them to the user and stop. Never fall back to `--force`.

7. **Report** the base branch, how many commits were replayed, each conflict and how it was resolved, and whether the push succeeded.
