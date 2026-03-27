# Git Guide — TASA Reports

**Quick reference for contributors**

*For the full git workflow documentation, see the TASA World repo at `tasa_team/GIT_GUIDE.md`.*

---

## The Workflow (Every Time)

```bash
git checkout main          # go to main branch
git pull                   # get latest changes
git checkout -b add-[yourname]-[slug]   # create your branch
# ... build your report ...
git add reports/[your-slug]/ index.html CONTRIBUTORS.md
git commit -m "Add [Report Title] report by [Your Name]"
git push origin add-[yourname]-[slug]
# open PR on GitHub
```

---

## Branch Naming

```
add-[yourname]-[what]      →   add-sarah-carbon-weight
update-[yourname]-[what]   →   update-alex-country-filter
fix-[yourname]-[what]      →   fix-sarah-fetch-path
```

---

## Commit Message Formula

```
[Action] [what] [why if not obvious]
```

Good:
```
Add Carbon Weight of a Dollar report — top 20 US sectors
Update beef sector chart — add country dropdown
Fix fetch path — was 404 when serving from reports/ subfolder
Add Sarah Chen to contributors
```

Bad:
```
changes
fixed it
my report
```

---

## Exercise 1 — Your First Commit

1. Create a branch: `git checkout -b add-[yourname]-intro`
2. Open `CONTRIBUTORS.md` and add your row to the table
3. Stage: `git add CONTRIBUTORS.md`
4. Commit: `git commit -m "Add [Your Name] to contributors"`
5. Push: `git push origin add-[yourname]-intro`
6. Go to GitHub → open a Pull Request

---

## Exercise 2 — Your Report Commit

Once your report works:

```bash
git checkout -b add-[yourname]-[slug]
git add reports/[your-slug]/ index.html
git commit -m "Add [Report Title] by [Your Name]"
git push origin add-[yourname]-[slug]
```

Open a PR. In the description, answer: **"What's the most surprising thing your report shows?"**

---

## Common Commands

| What you want | Command |
|--------------|---------|
| Which branch am I on? | `git branch` |
| What changed? | `git status` |
| What lines changed? | `git diff` |
| Undo a file (not committed) | `git restore filename` |
| Get latest changes from GitHub | `git pull` (on main) |

---

## If Something Goes Wrong

Paste the error to Flux and ask for help. Git keeps everything — you can't permanently lose committed work.
