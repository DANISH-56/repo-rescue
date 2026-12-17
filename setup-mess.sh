#!/usr/bin/env bash
# Run ONCE inside your clone of the rescue repo:  bash setup-mess.sh
# It makes the mess you will clean up in the challenge.
#   bash setup-mess.sh --notes-only    recreates only the messy notes.txt edits
set -e
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || { echo "Run this inside your cloned repo folder."; exit 1; }

make_notes_mess() {
  cat >> notes.txt <<'NOTES'

asdf asdf test test
TODO??? ask Neha about the thing
maybe delete everything and start again
NOTES
  sed -i '1s/.*/TEMP EDIT - not ready/' notes.txt
}

if [ "$1" = "--notes-only" ]; then
  git checkout -- notes.txt 2>/dev/null || true
  make_notes_mess
  echo "notes.txt is messy again."
  exit 0
fi

if git log --all --oneline | grep -q "feat: add search box"; then
  echo "The mess already exists. Nothing to do."
  exit 0
fi

if [ -n "$(git status --porcelain)" ]; then
  echo "Your working folder has changes. Use a fresh clone."
  exit 1
fi

git checkout main >/dev/null 2>&1 || git checkout -b main

# Mission 1 mess: two commits made straight on main (never pushed)
sed -i 's#<header>#<header>\n    <input id="search" placeholder="Search students">#' index.html
cat >> script.js <<'JS'

// Search students by name
function searchStudents(text) {
  return students.filter((s) => s.name.toLowerCase().includes(text.toLowerCase()));
}
JS
git add -A
git commit -q -m "feat: add search box"

echo ".match { background: #f4b63f; }" >> style.css
git commit -q -am "fix: highlight search matches"

# Mission 4 mess: edits to notes.txt that were never committed
make_notes_mess

echo
echo "The mess is ready. Open the Repo Rescue issues and start with mission 1."
echo "Check your progress any time with:  bash check-rescue.sh"
