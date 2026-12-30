# Build this report in Power BI Desktop — Crime in KPK 2026

**Headline:** "One in three cases was weapons or drugs." Arms Act 43,524 + narcotics 22,253
= 65,777 = 35.7% of 184,492 registered cases (provisional, as reported 28 Dec 2026).
Enforcement + regulatory Acts = 100,974 (54.7%).

**Honest note:** no `.pbix` is included — a genuine PBIX cannot be authored in the Linux
build environment used for this project. The PNGs in `preview/` are a *design preview
rendered from this build pack, not Power BI Desktop screenshots*. Following the steps
below reproduces the report in Desktop in ~15 minutes. Preview only — not yet published.

## Files in this pack
| File | What it is |
|---|---|
| `../kpk-crime-2026-dataset.csv` | 82-row dataset (72 reported/calculated-residual + 10 `Derived:` rows) |
| `power-query-steps.m` | Power Query M for the import + flags |
| `dax-measures.dax` | **65 DAX measures** (paste one by one) |
| `star-schema-and-pages.md` | Star schema + full 7-page plan |
| `kpk-theme.json` | Newsroom theme (paper `#FAF6EE`, ink `#16130E`, red `#A61C14`) |
| `preview/page1-overview.png` | Page 1 design preview — The Enforcement Ledger |
| `preview/page2-analysis.png` | Page 2 design preview — Every category, ranked |
| `preview/page3-insights.png` | Page 3 design preview — Service gauges + terrorism severity |
| `preview/model-diagram.png` | Star-schema model diagram |

## Step 1 — Import the CSV
1. Power BI Desktop → **Get data → Text/CSV** → select `kpk-crime-2026-dataset.csv`
   (or **Get data → Blank Query → Advanced Editor** and paste `power-query-steps.m`,
   fixing the file path first).
2. Click **Transform Data**. In Power Query confirm types: `value` = Decimal Number,
   everything else = Text. Encoding must be UTF-8 (65001) so "1 Jan–15 Dec" renders.
3. Add the three flag columns exactly as in `power-query-steps.m`:
   `is_subcategory` (metric contains "sub-category"), `is_derived` (metric starts with
   "Derived:"), `panel` (Terrorism vs Registered crime).
4. Rename the query **`FactFigures`**, then **Close & Apply**.

> ⚠️ **`is_derived` filter warning — the one mistake that breaks every number.**
> The 10 `Derived:` rows (e.g. Arms + narcotics = 65,777) are analyst-calculated
> ledgers. If a category visual sums them *together with* the source categories,
> cases are double-counted and shares exceed 100%. **Every category visual must carry
> a visual-level filter `is_derived = FALSE`** (and `metric = "Registered cases"` for
> the ranked chart). Use derived rows only for ledger KPI cards — or better, ignore
> them and use the DAX measures, which recompute the same values from source rows.
> Likewise never sum sub-categories (murder 3,816 etc.) with their parent total
> (life & safety 19,444): filter `is_subcategory = FALSE` outside the sub-category chart.

## Step 2 — Build the star schema
Duplicate `FactFigures` three times in Power Query to make the dimensions
(Remove Other Columns → Remove Duplicates → Add Index Column as the key), then merge
each key back into `FactFigures`:

```
DimCategory (category_key, category, group, is_subcategory, is_derived)
DimPeriod   (period_key, period_label, coverage_start, coverage_end, is_provisional)
DimSource   (source_key, source_name, source_url, published_date)
FactFigures (category_key, period_key, source_key, metric, value, unit, notes)
```

In **Model view** create three single-direction relationships, dimension → fact:
`DimCategory[category_key] 1→* FactFigures`, `DimPeriod[period_key] 1→* FactFigures`,
`DimSource[source_key] 1→* FactFigures`. (See `preview/model-diagram.png`.)
Hide the `*_key` columns from Report view. A flat single-table build also works —
the DAX below then just drops the `DimCategory[...]` prefixes — but the star schema
is the portfolio-grade version.

## Step 3 — Add the DAX measures
**Modeling → New measure**, paste each measure from `dax-measures.dax` one at a time
(**65 measures**, incl. recruiter-upgrade additions: itemisation %, per-100k by category, category rank (RANKX), arrests-per-case, weapons intensity, seizure mix, backlogs, justice funnel, PICSS lethality/per-day; chart-first additions: Figure Value, ledger shares/ratios, Pareto top-3, per-100k, casualties/incident, tenure/PICSS/PIPS % change; original 21: Total Registered Cases, Category Cases, Share of Total %,
Arms + Narcotics Cases/Share %, Regulatory Acts Cases, Enforcement + Regulatory Cases,
Life + Property Cases, Weapons-Drugs per Victim Case, Weapons-Related Cases,
Not Itemised Cases, Cases per 100k, Murder Cases, Serious Accident Share %,
Terrorism Incidents 2026/2025, Terrorism YoY %, Police Killed YoY %,
Attacks on Police Share %, DRC Assistance %, Police Access Resolution %).
Format the `%` measures as Percentage (1 decimal), the ratio as Decimal (1 decimal,
suffix "×" in the visual title), counts as Whole Number with thousands separator.
Sanity-check: Total = **184,492** · Arms + Narcotics = **65,777 (35.7%)** ·
Enforcement + Regulatory = **100,974 (54.7%)** · Life + Property = **27,258 (14.8%)** ·
ratio = **2.4×** · Not Itemised = **30,634**.

## Step 4 — Apply the theme
**View → Themes → Browse for themes** → select `kpk-theme.json`. This sets the paper
background, newsroom palette (red `#A61C14`, ochre, teal, slate, plum, olive,
residual grey), Georgia headlines/KPI values and Segoe UI body. Set each page size to
**16:9 (1280 × 720)** under Format page → Canvas settings to match the previews.

## Step 5 — Build the four pages (chart-first) (match `preview/`)
Every page carries the label **"2026 as reported 28 Dec 2026 — provisional"**
(terrorism: **"1 Jan–15 Dec 2026"**) and a page-level filter `group <> "Terrorism"`
on crime pages so the two cut-offs can never be summed.

1. **The Enforcement Ledger** (`page1-overview.png`) — headline textbox
   "One in three cases was weapons or drugs"; five KPI cards (184,492 provisional ·
   65,777/35.7% · 100,974/54.7% · 27,258/14.8% · 30,634 not itemised);
   100%-stacked bar of composition by group; **Group slicer**; 2.4× ratio callout.
2. **Every category, ranked** (`page2-analysis.png`) — bar chart of all 15 categories
   (`metric = "Registered cases"`, `is_derived = FALSE`, residual kept visible),
   Group slicer, plus the life-&-safety sub-category chart (attempted murder 4,235 ·
   murder 3,816 · attacks on police 864 · rape 582 · not-itemised remainder 9,947).
3. **Service & Terrorism** (`page3-insights.png`) — three gauges (Dispute Resolution
   Councils (DRCs) 75.7%, Police Access 75.7%, serious accidents 24.9%), terrorism
   grouped bars 2025 vs 2026 + % change bars (1,740 incidents, 1 Jan–15 Dec 2026 —
   **never added to the 184,492**). No map: no district split was published.
4. **CM vs Governor Rule** (`page4-cm-vs-governor-rule.png`) — tenure grouped bars
   (KP Police monthly averages + Pakistan Institute for Conflict and Security Studies
   (PICSS)/Pak Institute for Peace Studies (PIPS) windows, % change labelled),
   PICSS monthly line Aug–Nov, one-line verdict. Chart-first: writing cut ~50%.

The fuller 7-page plan (seizures, terrorism YoY table, public service, sources) is in
`star-schema-and-pages.md`.

## Coverage — never drop these labels
- 184,492 and all categories: **2026 as reported 28 Dec 2026 — provisional** year-end
  report; final days of December may not be included; not a final audited total.
  Source: KP Police annual performance report 2026 via Daily The Province, 28 Dec 2026.
- Terrorism: **1 Jan–15 Dec 2026**, separate KP Police report via Geo News, 27 Dec 2026.
  Different cut-off, possible overlap — keep on its own panel/page.
- Per-100k rates use the 2023 Census population (40,856,097) and are indicative only.
