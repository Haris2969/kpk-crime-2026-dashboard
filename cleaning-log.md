# Cleaning & validation log — KPK Crime 2026
Date: 30 Dec 2026 · Analyst: H. Consultation (Haris Ali Paracha)

## Extraction
- Figures transcribed manually from two independent press reports of the same KP Police annual performance report (Daily The Province 28 Dec 2026; HRNW 28 Dec 2026). Every overlapping figure matched exactly (184,492; 20,870; 178; 22,253; 23,175; 43,524; 43,162; 3,816; 4,235; 582; 864; 8,269; 17,369; 8,173). Detailed categories/seizures taken from Daily The Province (fullest report).
- Terrorism figures cross-checked across Geo News (27 Dec), The Express Tribune (28 Dec) and The Hindu (27 Dec): all agree (1,740; 588; 254; 552; 295; 847; 17; 187; 974; 504).
- 2025 comparison from The Nation (15 Dec 2025) reporting the Dec 2025 KP Police report; corroborated by Dunya News same date (1,588; 223; 570; 137; 236; 348).

## Validation checks (all passed)
1. Road accidents: 965 + 2,903 = 3,868 ✓ matches reported total.
2. Itemised crime categories sum = 153,858; residual vs 184,492 = 30,634 (16.6%) — labelled "not itemised", not allocated.
3. Life & safety sub-categories: 3,816+4,235+582+864 = 9,497 of 19,444; remainder 9,947 labelled not itemised.
4. Terrorism deaths: 254 + 295 = 549 ✓ matches Geo headline; injured 552 + 847 = 1,399 ✓.
5. Shares recomputed from raw counts (Arms 23.59%, narcotics 12.06%, combined 35.65% → shown 35.7%).
6. YoY terrorism: (1,740−1,588)/1,588 = +9.57% → +9.6%.

## Transformations (documented, reversible)
- Analyst groupings: Enforcement / Life & safety / Property / Regulatory Acts / Traffic & roads / Public order. Grouping only; no values altered.
- "More than 14,000" emergency calls and "more than 3,500" CTD operations stored as 14000/3500 with unit flag "(more than)" — never used in ratios.
- Per-100,000 rates use PBS 2023 Census population 40,856,097, labelled indicative (not a 2026 estimate).
- Seizure weights kept at reported precision (e.g. hashish 13,699.733 kg).

## Deliberately NOT done
- No district/monthly split (not published in sources consulted) — no estimation.
- No YoY registered-crime trend (no comparable 2025 total published with the 2026 report).
- Terrorism panel never merged into the 184,492 total (different cut-off, possible overlap).
- No annualising/extrapolation of the 28 Dec provisional total to a "full year".

## v2 redo (30 Dec 2026) — design + insights, same verified figures
- No new external figures added; every v2 number is a v1 reported figure or labelled arithmetic on them. Re-verified: itemised 153,858 + residual 30,634 = 184,492; Arms+narcotics 65,777 (35.65%→35.7%); regulatory 35,197 (19.1%); enforcement+regulatory 100,974 (54.7%); life+property 27,258 (14.8%); ratio 65,777/27,258 = 2.41→2.4×; 100,974/27,258 = 3.70×; Arms 43,524/27,258 = 1.60×, /7,814 = 5.57×; Arms+aerial 51,793 (28.1%); serious accidents 965/3,868 = 24.9%; terrorism police killed +85.4%, police injured +133.9%, civilians killed +32.3%, civilians injured +48.6% (like-for-like police/civilian split only; FC/LEA caveat retained).
- Waffle chart: 100 squares, largest-remainder rounding (Enforcement 36, Regulatory 19, Residual 17, Life 10, Traffic 9, Public order 5, Property 4 = 100); exact % shown in legend.
- Dataset: +10 `Derived:` rows (82 total), flagged in Power Query (`is_derived`) and excluded from category visuals to prevent double-counting.
- Excel rebuilt (Summary/Insights/Terrorism/Sources) with live formulas; live-link cell removed — preview only, nothing published. One formula error caught in QA (Hotels & Inns row reference) and fixed.
- No district map (no district data published) — replaced with an explicit "missing map" transparency panel.

## Recruiter upgrade (30 Dec 2026) — interactivity + depth, same verified figures
- No new external figures. New derived values recomputed from dataset and cross-checked in Excel (LibreOffice recalc) and HTML tests: itemisation 83.4%; per-100k Arms 106.5 / Narcotics 54.5 / Life 47.6 / Property 19.1 / Attempted murder 10.4 / Rape 1.4 (2023 Census 40,856,097, indicative); arrests/case 99.2% & 104.1%; weapons 63,659 items = 1.46/Arms case, pistols 78.6%, 25.7 rounds/item; hashish 84.8% of 16,159.9 seized kg; backlogs DRC 1,436, Police Access 24.3% pending; suicide+IED 11.7% of incidents; extortion arrests 58.5%, convictions 12.8%; casualties +67.1%; PICSS fatalities/attack 1.73→0.98.
- DAX 41 → 65 measures (dax-measures.dax + PBIP _Measures.tmdl in sync); PBIP re-validated 0 errors / 0 warnings (powerbi-report-author) and re-zipped. Still not opened in Power BI Desktop (Linux) — first open is final check; no PBIX.
- HTML interaction tests (headless Chromium, desktop + 390px mobile): filter sums, view/sort toggles, drill-down, life/terrorism/tenure toggles, focus tooltip, no horizontal overflow — all passed. Screenshots regenerated and visually checked.
