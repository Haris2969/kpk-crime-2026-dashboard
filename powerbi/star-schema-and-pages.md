# Power BI build pack — Crime in KPK 2026 (v2, editorial data story)
Rebuild in Power BI Desktop from `../kpk-crime-2026-dataset.csv` (~15 min).
Honest note: no .pbix is included — a genuine PBIX cannot be authored in the Linux build environment used for this project. Everything below reproduces the v2 dashboard 1:1. **Preview only — not yet published.**

## Headline the report must land
"One in three cases was weapons or drugs." Arms Act 43,524 + narcotics 22,253 = 65,777 (35.7% of 184,492). Enforcement + regulatory Acts = 100,974 (54.7%) vs life-safety + property = 27,258 (14.8%) — a 2.4× weapons/drugs-to-victim-case ratio.

## Star schema
```
DimCategory (category_key, category, group, is_subcategory, is_derived)
DimPeriod   (period_key, period_label, coverage_start, coverage_end, is_provisional)
DimSource   (source_key, source_name, source_url, published_date)
FactFigures (category_key, period_key, source_key, metric, value, unit, notes)
```
- One fact row per CSV row (82 rows: 72 reported/calculated-residual + 10 `Derived:` rows). **Always filter `is_derived = FALSE` in category visuals** so derived ledgers never double-count with source categories; use derived rows only for the ledger KPI cards, or recompute them with the DAX measures provided.
- Filter `metric = "Registered cases"` for the category chart; keep the "Not itemised" residual visible by default (transparency is a finding, not a footnote).
- Terrorism rows carry `group = "Terrorism"` and a different period_key — separate report page, page-level filters `group <> "Terrorism"` (crime pages) / `group = "Terrorism"` (terrorism page), so the two cut-offs can never be summed.

## Pages (mirror of the v2 HTML data story)
1. **The Enforcement Ledger** — headline textbox ("One in three cases was weapons or drugs"), KPI cards (Total 184,492 provisional, Arms+Narcotics 65,777/35.7%, Enforcement+Regulatory 100,974/54.7%, Life+Property 27,258/14.8%, Not itemised 30,634), 100%-stacked bar or waffle-style composition by group, enforcement-vs-victim ledger bars with 2.4× ratio callout.
2. **Six findings** — textbox cards (majority enforcement; weapons dominate; small shares ≠ small harm; residual second-largest; roads/service; low counts are floors) each with its evidence measure.
3. **Every category, ranked** — category bar chart with Group slicer; life-&-safety sub-category chart (incl. 9,947 not-itemised remainder).
4. **Enforcement & seizures** — weapons/narcotics recovery bars, arrests, proclaimed offenders.
5. **Terrorism (to 15 Dec)** — dark page; KPI cards + 2025 vs 2026 table with Change % (incidents +9.6%, police killed +85.4%, police injured +133.9%); comparability caveat textbox (2025 FC/other-LEA deaths).
6. **Public service & the missing map** — DRC/Police Access resolution % cards; textbox explaining no district/monthly split was published (no map visual — deliberately).
7. **Sources & coverage** — DimSource table + limitations textbox (copy from README).

## Theme (newsroom editorial — v2)
Background paper #FAF6EE · Card #FFFDF7 · Ink #16130E · Accent red #A61C14 · Ochre #B97D10 · Teal #14665A · Slate #3E4C59 · Plum #6D4A6E · Olive #6B7245 · Residual grey #9A917F. Headlines Georgia (serif), body Segoe UI. KPI values 28–36pt Georgia bold; provisional/coverage labels on every page ("2026 as reported 28 Dec 2026 — provisional"; terrorism "1 Jan–15 Dec 2026").

## Chart-first rebuild (30 Dec 2026)
Writing cut ~50%, charts roughly doubled. PBIP pages now: Overview (cards + group bar + enforcement-vs-safety donut), Every Category Ranked (ranked bar + table + life sub-category bar + Pareto top-3 card), Service & Terrorism (3 gauges + terrorism grouped bar + casualty cards), CM vs Governor Rule (tenure grouped bars + PICSS/PIPS bars + PICSS monthly line + verdict strip). 65 DAX measures. Preview PNGs regenerated to match (design previews, not Desktop screenshots).
