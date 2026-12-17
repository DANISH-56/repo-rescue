# Repo Rescue

A teammate left this Student Management repository in a mess. Fix it on your own, using what you learned in the workshop. No Pull Requests this time.

## Start
1. Click **Fork** (top right) to make your own copy.
2. Clone **your fork** and make the mess:
```bash
git clone https://github.com/<your-username>/repo-rescue.git
cd repo-rescue
bash setup-mess.sh
```

> **Windows:** run these commands in the VS Code terminal set to **Git Bash**. Typing `bash` in PowerShell can start a different shell (WSL) with an older Git.

## The four issues
Each mission is a GitHub issue. Read it, then fix it in your clone.

| # | Issue |
|---|---|
| 1 | [Work was committed straight to main](https://github.com/varshiga-cmyk/repo-rescue/issues/1) |
| 2 | [.env with a password is being tracked](https://github.com/varshiga-cmyk/repo-rescue/issues/2) |
| 3 | [A bad commit pushed to main has broken the page](https://github.com/varshiga-cmyk/repo-rescue/issues/3) |
| 4 | [Messy uncommitted edits in notes.txt](https://github.com/varshiga-cmyk/repo-rescue/issues/4) |

Each issue has a collapsed hint. Try first.

## Check your progress
```bash
bash check-rescue.sh
```
Finish with a clean `git status` and a tidy `git log --oneline`. Take a screenshot of both.

## Files
- `index.html`, `style.css`, `script.js`: the Student Management page. Open `index.html` in a browser.
- `students.txt`, `notes.txt`: class list and project notes.
- `setup-mess.sh`, `check-rescue.sh`: helper scripts (run with Git Bash on Windows).
