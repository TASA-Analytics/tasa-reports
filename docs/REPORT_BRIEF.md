# TASA Reports — Report Brief

**For first-time contributors | 1-hour session**

---

## What You're Building

A single interactive web page — a TASA Report — that tells one clear data story about global emissions. You'll use an AI assistant (Claude) to write the code. You'll contribute it to the shared `tasa-reports` repo via a pull request.

By the end of the session, your report will be live in the repo and listed on the TASA Reports landing page.

---

## The Data

Your report reads from `../../data/ef_explorer.json`.

**What the numbers mean:**
- Unit: **Mg CO2e per Million USD** — tonnes of CO2 per million dollars of economic activity
- **Scope 1** = direct emissions (burning fuel, chemical processes on-site)
- **Scope 3** = supply chain emissions (what your suppliers emit to serve you)
- Higher number = more carbon-intensive per dollar

**Example:** Beef cattle ranching in the USA: ~3,200 Mg CO2e/$M. Software publishing: ~50. Producing a million dollars of beef generates roughly **65×** more emissions than a million dollars of software. That gap is invisible in financial statements. Your report makes it visible.

---

## Pick a Story

### Story A: "The Carbon Weight of a Dollar" *(recommended for your first report)*

**Question:** What does a dollar of economic output actually cost the atmosphere?

**What to show:** Rank the top 20 US industries by total emissions intensity. Show the extremes. Let users filter by industry group.

**Data to use:** `all_sectors_us` in `ef_explorer.json`

**Starter prompt for Claude:**
> "I'm building a TASA Report — a single HTML page that loads `../../data/ef_explorer.json` using fetch() and renders a Chart.js chart. The JSON has a key `all_sectors_us` — an array of objects, each with `naics_def` (string), `industry_group` (string), and `us.total` (number in Mg CO2e per Million USD).
>
> Build a complete `index.html` that:
> 1. Loads the JSON with fetch()
> 2. Shows a horizontal bar chart (Chart.js) of the top 20 sectors sorted by `us.total`
> 3. Adds a `<select>` dropdown to filter by `industry_group`
> 4. Uses these TASA brand colors: page background #1a1a2e, bars #e94560, text #ffffff
> 5. Has a headline: 'The Carbon Weight of a Dollar'
> 6. Works when served via Live Server (fetch path is ../../data/ef_explorer.json)
>
> Write it as a single self-contained HTML file with inline CSS and JS."

---

### Story B: "Same Industry, Different Planet"

**Question:** Why does making the same product in one country emit 3× more than in another?

**What to show:** Pick one sector (beef cattle is a great choice). Show its emissions across 25+ countries. Add a dropdown to switch sectors.

**Data to use:** `spotlight` in `ef_explorer.json`

**Starter prompt for Claude:**
> "I'm building a TASA Report. I have `../../data/ef_explorer.json` with a key `spotlight` — an array of sector objects. Each has `naics_def` (string) and `countries` (array of `{iso3, name, s1, s2, s3, total}`).
>
> Build a complete `index.html` that:
> 1. Loads the JSON with fetch()
> 2. Shows a horizontal stacked bar chart for the first sector (countries sorted by `total`, stacked S1/S3)
> 3. Adds a `<select>` to switch sectors
> 4. Uses TASA colors: background #1a1a2e, S1 bars #e94560, S3 bars #0f3460, text white
> 5. Headline: 'Same Industry, Different Planet'
> 6. Works with fetch path ../../data/ef_explorer.json via Live Server
>
> Write as a single self-contained HTML file."

---

### Story C: "S1 vs. S3: Who Owns the Problem?"

**Question:** For any industry, is the emissions problem at the company's door or in its supply chain?

**What to show:** Group industries by category (Agriculture, Manufacturing, Services). For each group, show the average S1 vs. S3 split.

**Data to use:** `all_sectors_us` in `ef_explorer.json`

**Starter prompt for Claude:**
> "I'm building a TASA Report. I have `../../data/ef_explorer.json` with `all_sectors_us` — each item has `industry_group`, `us.s1`, `us.s3`, `us.total`.
>
> Build a complete `index.html` that:
> 1. Loads the JSON with fetch()
> 2. Groups by `industry_group`, computes average `s1` and `s3` per group
> 3. Shows a stacked horizontal bar chart: S1 in red (#e94560), S3 in dark blue (#0f3460), on dark background #1a1a2e
> 4. Headline: 'Who Owns the Problem?'
> 5. Works with fetch path ../../data/ef_explorer.json via Live Server
>
> Write as a single self-contained HTML file."

---

## Session Flow (60 Minutes)

| Time | What |
|------|------|
| 0:00–0:10 | Setup: clone repo, open in VS Code, install Live Server |
| 0:10–0:20 | Git exercise: add your name to `CONTRIBUTORS.md`, commit, open PR |
| 0:20–0:25 | Pick a story, paste the starter prompt into Claude |
| 0:25–0:50 | Build sprint: iterate with Claude until your report works |
| 0:50–1:00 | Commit, push, add your report to `index.html`, open PR |

---

## The Vibe Coding Loop

```
1. Describe what you have (data structure, file location, current HTML)
2. Describe exactly what you want (chart type, interactions, colors)
3. State constraints (vanilla JS, Chart.js CDN, single HTML file, Live Server)
4. Run the code → note what breaks → paste the error back to Claude
5. Repeat until it works
```

**Tip:** Paste your actual code back into Claude when asking for changes. "Fix the chart" is vague. "Here's my current main.js: [paste] — the bars are showing but the dropdown filter isn't working" is specific.

---

## Adding Your Report to the Landing Page

Once your report works, open `index.html` at the **root** of the repo (not in your reports/ folder). Find the `<div class="reports">` section and add a card:

```html
<a class="report-card" href="reports/your-slug/">
  <div class="report-title">Your Report Title</div>
  <div class="report-desc">One sentence describing what it shows.</div>
  <div class="report-meta">By Your Name · March 2026</div>
</a>
```

Then commit that change alongside your report folder.

---

## Done Looks Like

- [ ] `reports/[your-slug]/index.html` loads the JSON and renders a chart
- [ ] At least one interactive element (dropdown, filter, or hover tooltip)
- [ ] A clear headline and a key finding sentence
- [ ] Your report card added to the root `index.html`
- [ ] Everything committed on a branch `add-[yourname]-[slug]`
- [ ] PR open on GitHub with a description: "What does this story show?"

---

*Ask Flux anything. The data is full of surprises.*
