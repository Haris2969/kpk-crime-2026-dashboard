# Crime in KPK 2026 — Power BI Project (PBIP)

## How to open (Windows, Power BI Desktop)
1. Unzip `KpkCrime2026-PBIP.zip` anywhere (keep the folder structure; short path is best, e.g. `C:\HConsultation\`).
2. Double-click **`KpkCrime2026.pbip`** — Power BI Desktop opens the report + semantic model together.
   (If double-click does not work: Desktop → File → Open → select the `.pbip` file.
   Recent Desktop versions open PBIP directly; on older builds enable
   File → Options and settings → Options → Preview features → *Power BI Project (.pbip) save option* and the PBIR/TMDL options, then reopen.)
3. Click **Home → Refresh** once. The data is **embedded** in the model (M `#table` partitions),
   so there is no CSV path to fix and no credentials are needed.
4. Check the sanity numbers below, tweak anything you like, then
   **File → Save as → Power BI file (.pbix)** to get your real `.pbix` with data.
   Keep the PBIP folder too — it is the source-control-friendly version of the same report.

## Honest labels
- This is a genuine Power BI Project (PBIP: TMDL semantic model + PBIR report + custom theme),
  generated as text files and validated with Microsoft's `powerbi-report-author` CLI (0 errors).
  It has **not** been opened in Power BI Desktop in the build environment (Linux, no Desktop),
  so first open on your machine is the final check.
- The PNGs in `preview/` are the existing **design previews** for these pages — they match the
  PBIP pages but are **not Power BI Desktop screenshots**.
- Publisher: Haris Ali Paracha · H. Consultation. Nothing here is published live.

## Refreshing with newer data later
The embedded snapshot is dated below. To repoint a table at a CSV instead:
Transform data → select the table → Advanced Editor → replace the partition query with
`Csv.Document(File.Contents("C:\path\to\file.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv])`
plus Promote Headers + type steps (see the build pack's power-query steps), keeping column names identical.

## Model
FactFigures (**106 rows embedded** from `../kpk-crime-2026-dataset.csv`, with `is_subcategory` /
`is_derived` / `panel` flag columns computed in Power Query exactly as in `power-query-steps.m`) ·
DimCategory · _Measures (**65 DAX measures**). Category visuals carry visual-level filters
`metric = "Registered cases"` + `is_derived = FALSE` so derived ledgers never double-count.
Theme: newsroom editorial, embedded. Pages (chart-first rebuild 30 Dec 2026): Overview (donut added) · Every Category Ranked (life sub-category bar + Pareto card) · Service & Terrorism (3 gauges + terrorism bars) · CM vs Governor Rule (tenure grouped bars + PICSS monthly line). 41 visuals, 11 chart visuals.

Sanity check: Total Registered Cases **184,492** (provisional, as reported 28 Dec 2026) ·
Arms + Narcotics **65,777 (35.7%)** · Enforcement + Regulatory **100,974 (54.7%)** · Not Itemised **30,634**.
Terrorism (1,740 incidents, 1 Jan–15 Dec 2026) is a separate report/cut-off — never added to 184,492.
Two governance rows store a date in the CSV `value` column; those load as blank with the date kept in `notes`.
