# Crime in KPK, Pakistan 2026 — Registered Cases and Terrorism Analysis

An interactive Power BI dashboard that analyses registered crime and terrorism in Khyber Pakhtunkhwa (KPK), Pakistan in 2026 from official/reported figures, including a neutral comparison of terrorism during the Chief Minister tenure and Governor's Rule. One in three registered cases was weapons or drugs.

![Overview](Screenshots/1.OVERVIEW.svg)

**▶ Live dashboard:** https://haris2969.github.io/haris-ali-paracha-portfolio/kpk-crime-2026.html

## Project Objective

The objective of this project is to show what the 2026 KPK figures actually say — enforcement vs victim ledgers, violence in absolute terms, data completeness, and whether terrorism improved under either administration — without political spin and without inventing unpublished splits.

## Dashboard Preview

| Overview | CM vs Governor's Rule |
|---|---|
| ![Overview](Screenshots/1.OVERVIEW.svg) | ![Comparison](powerbi/preview/page4-cm-vs-governor-rule.png) |

Power BI report page previews (design previews, not Power BI Desktop screenshots) are in `powerbi/preview/`.

## Project Overview

KP Police 2026 figures as reported 28 Dec 2026 (provisional): **184,492 registered cases**, 15 charts, category filter, count/share/per-100,000 toggle, drill-down per category, terrorism trend and tenure comparison with exact periods stated.

| Dashboard Page | Description |
|---|---|
| **Overview** | Headline KPIs, enforcement vs safety ledgers |
| **Analysis** | Ranked categories, Pareto, service closure, terrorism trend |
| **Insights** | Key findings and data-quality panel |
| **CM vs Governor's Rule** | Neutral tenure comparison with verdict |

## Business Questions

1. What dominates registered crime in KPK in 2026?
2. How large is violence in absolute terms, not just share?
3. How complete is the published data?
4. Did terrorism improve under the CM tenure or Governor's Rule?

## Key Performance Indicators (KPIs)

| KPI | Value |
|---|---:|
| Registered cases (2026, provisional) | 184,492 |
| Arms Act + narcotics | 65,777 (35.7%) |
| Enforcement/regulatory total | 100,974 (54.7%) |
| Life & personal safety cases | 19,444 (murder 3,816) |
| Terrorism incidents 1 Jan–15 Dec 2026 | 1,740 (+9.6% vs 2025) |
| Data itemised | 83.4% (16.6% not itemised) |

## Key Findings

### 1. Enforcement Dominates Registrations
Arms Act 43,524 + narcotics 22,253 = 35.7% of all cases. The total is an enforcement ledger first, victim ledger second — report the ledgers separately.

### 2. Violence Is Large in Absolute Terms
Life & personal safety 19,444 cases including 3,816 murders (≈9.3 per 100,000). Judge by count and rate, not share.

### 3. Data Completeness Is the Main Limit
30,634 cases (16.6%) are not itemised and no district/monthly split is published — no map or trend is claimed.

### 4. Terrorism Severity Rose Faster Than Incidents
Incidents +9.6%, but police killed +85.4% and police injured +133.9% (1 Jan–15 Dec 2026 vs 2025).

### 5. Which Tenure Is Better?
Early Governor's Rule: deaths fell on every dataset (KP Police fatalities −41%; PICSS 251 → 107), but attacks on police rose 48 → 56 and attack counts disagree by source. **Verdict: better on deaths/injuries, not clearly better on attacks — neither tenure can honestly be called clearly better overall.**

## Business Recommendations

- Publish district/monthly splits before targeting resources by area or season.
- Report enforcement, victim and regulatory ledgers separately in official releases.
- Itemise the residual 16.6% so category shares are auditable.

## Known Issues and Next Steps

| # | Issue | Evidence | Suggested Improvement |
|---|---|---|---|
| 1 | Provisional year-end figures | Reported 28 Dec 2026, not final audited | Update when final figures publish |
| 2 | No district/monthly split | Not published by KP Police | Add when released; no map claimed meanwhile |
| 3 | Tenure windows differ by source | PICSS/PIPS definitions disagree | Compare per-day rates, stated on dashboard |

## Tools & Technologies

- **Microsoft Power BI Desktop:** Dashboard development and interactive visualisations (PBIP project, 65 DAX measures).
- **DAX:** Shares, per-100,000 rates, closure rates, tenure % change measures.
- **Power Query and Data Model:** Star schema in `powerbi/star-schema-and-pages.md`.
- **Excel:** Workbook with 6 native charts and 50 live formulas.
- **Git and GitHub:** Version control, project management, and documentation.

## Repository Structure

```text
kpk-crime-2026-dashboard/
│
├── README.md
├── index.html (live dashboard)
│
├── PowerBI/
│   └── README.md (how to open the PBIP project / zip)
├── powerbi-pbip/ (Power BI project — open in Power BI Desktop)
├── powerbi/ (theme, DAX, Power Query steps, page previews)
│
├── Documentation/
│   └── Case-Study.md
├── Screenshots/
│   └── 1.OVERVIEW.svg
└── live-dashboard/
    └── index.html
```

## How to Use

1. Open the live dashboard link above, or download `KpkCrime2026-PBIP.zip` from this repository.
2. Install and open [Microsoft Power BI Desktop](https://www.microsoft.com/en-us/power-platform/products/power-bi/desktop).
3. Unzip and open the `.pbip` project file, then Refresh. Save As → `.pbix` if you need a PBIX.
4. Use the category filter and count/share/per-100,000 toggle to explore.
5. Excel alternative: open `kpk-crime-2026-summary.xlsx`.

## Project Documentation

- [Case Study](Documentation/Case-Study.md)
- [Power BI Guide](PowerBI/README.md)
- [Cleaning Log](cleaning-log.md)

*Portfolio project using public/reported official data — not a paid client engagement and not an official KP Police publication. Publisher: Haris Ali Paracha.*

---

**Project:** Crime in KPK, Pakistan 2026  
**Tool:** Microsoft Power BI  
**Author:** Haris Ali Paracha  
**GitHub:** [Haris2969](https://github.com/Haris2969)
