# TASA Reports

A growing collection of interactive data stories built on TASA's global emission factor dataset. Each report is a standalone web page — one headline, one chart, one key finding — that makes a corner of the emissions landscape visible and legible.

**Transparency drives reduction.**

---

## Reports

| Report | Author | Published |
|--------|--------|-----------|
| [The Carbon Weight of a Dollar](reports/carbon-weight-of-a-dollar/) | TASA Analytics | March 2026 |

---

## Contributing a Report

**New to coding?** Start here: [docs/GETTING_STARTED.md](docs/GETTING_STARTED.md) — takes you from downloading VS Code to a working chart in your browser, no experience needed.

**Ready to build?** See [docs/REPORT_BRIEF.md](docs/REPORT_BRIEF.md) for story options, starter prompts, and session flow.

Short version:

```bash
git checkout main && git pull
git checkout -b add-[yourname]-[report-slug]
# build your report in reports/[your-slug]/index.html
# add your report card to the root index.html
git add reports/[your-slug]/ index.html CONTRIBUTORS.md
git commit -m "Add [Report Title] by [Your Name]"
git push origin add-[yourname]-[report-slug]
# open PR on GitHub
```

---

## Running Locally

Install the **Live Server** extension in VS Code → right-click any report's `index.html` → **Open with Live Server**.

Or: `python3 -m http.server 8000` from the repo root → `http://localhost:8000/`.

---

## Data

Source: **TASA EF Silver 2024 v3.0** — 150 countries, 1,012 NAICS sectors.
File: `data/ef_explorer.json` (348 KB, 2024 data, top 30 countries by GDP).
Unit: Mg CO₂e per Million USD spend.
License: CC BY-SA 4.0.

To regenerate the data file from the source (requires access to TASA World):
```bash
python3 pipeline/scripts/extract_ef_explorer_data.py /path/to/tasa-reports/data/ef_explorer.json
```

---

## Structure

```
tasa-reports/
├── index.html                              # Landing page — lists all reports
├── data/
│   └── ef_explorer.json                   # Silver EF data extract (2024)
├── reports/
│   └── carbon-weight-of-a-dollar/
│       └── index.html                     # Report page
├── docs/
│   └── REPORT_BRIEF.md                    # Story options + contributor guide
├── tasa_team/
│   ├── GIT_GUIDE.md                       # Git workflow quick reference
│   └── flux_greeting.sh                   # Flux session greeting
└── CLAUDE.md                              # Flux AI instructions
```

---

*TASA Analytics, 2026 · [tasaanalytics.com](https://tasaanalytics.com)*
