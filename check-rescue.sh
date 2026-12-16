#!/usr/bin/env bash
# Run inside your clone:  bash check-rescue.sh
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || { echo "Run this inside your cloned repo folder."; exit 1; }
pass=0
ok()  { echo "  [PASS] $1"; pass=$((pass+1)); }
no()  { echo "  [    ] $1"; }

echo "Repo Rescue progress"

# Mission 1: the search commits live on a branch, not on main
sha=$(git log --all --grep='feat: add search box' -1 --format=%H)
if [ -n "$sha" ]; then
  branches=$(git branch --contains "$sha" --format='%(refname:short)')
  if echo "$branches" | grep -qvx 'main' && ! echo "$branches" | grep -qx 'main'; then
    ok "Mission 1: search work is on its own branch and main is clean"
  else no "Mission 1: the search commits are still on main"; fi
else no "Mission 1: search commits not found (did you lose them? check git reflog)"; fi

# Mission 2: .env is no longer tracked and is ignored
if ! git ls-files --error-unmatch .env >/dev/null 2>&1 && git check-ignore -q .env; then
  ok "Mission 2: .env is untracked and ignored"
else no "Mission 2: .env is still tracked or not in .gitignore"; fi

# Mission 3: the broken commit was reverted (history kept) and the page works again
if git log --grep='^Revert "feat: add grade calculator"' --format=%H | grep -q . && ! grep -q "renderGrades" script.js; then
  ok "Mission 3: the bad commit was reverted"
else no "Mission 3: the bad commit is still active, or was not reverted"; fi

# Mission 4: nothing left uncommitted
if [ -z "$(git status --porcelain)" ]; then ok "Mission 4: working folder is clean"
else no "Mission 4: git status still shows changes"; fi

echo
echo "$pass of 4 missions complete."
[ "$pass" -eq 4 ] && echo "Rescue complete. Take a screenshot of 'git status' and 'git log --oneline'."
exit 0
