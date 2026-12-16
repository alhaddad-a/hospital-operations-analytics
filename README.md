# Hospital Operations and Performance Analytics

Identifying capacity bottlenecks, patient flow problems and operational pressure across NHS acute trusts in England, April 2024 to March 2026.

Built in Power BI Desktop only. Power Query does the cleaning, the model is a star schema with a marked date table, and the measures are written in DAX. There is no SQL and no Python pipeline.

## Data

Four NHS England official statistics, joined on trust code. All are published under the Open Government Licence and hold no patient-level data.

| Source | Grain | Files |
|---|---|---:|
| A&E Attendances and Emergency Admissions | Trust, month | 24 |
| KH03 Bed Availability and Occupancy | Trust, quarter | 8 |
| Acute Discharge Situation Report | Trust, day | 24 |
| Referral to Treatment Waiting Times | Trust, specialty, quarter end | 9 |

Full source list and links: `01_data/README.md`.

## Key findings

- **The bottleneck is after the decision to admit, not at the front door.** Type 1 attendances rose 2.2% and emergency admissions fell 1.0%, but 12-hour waits for a bed rose 7.3% (532,318 to 570,934).
- **Fewer ready patients leave each day.** About 1 in 7 occupied beds holds a patient who no longer needs to be there. Discharges of these patients fell 3.4% a day while the number ready to leave stayed flat, and Sunday discharges are less than half of Friday's.
- **12-hour waits are concentrated.** 20 trusts hold 44% of them, and 14 of the 20 highest-rate trusts are the same in both years. Across trusts, fuller beds do not go with more 12-hour waits (correlation 0.07).
- **Planned care improved overall but not for patients needing admission.** The waiting list fell 6.8%, but only 48.0% of those waiting for admission had waited 18 weeks or less, against 67.5% of other patients, and the gap widened.

These are associations across trusts, not proof of cause inside any one hospital. Evidence: `02_documentation/08_findings_log.md`; recommendations: `02_documentation/11_recommendations.md`.

## Report

Six pages on one grid. Charts are grey, and NHS blue marks only the bars or months a title talks about; targets and reference lines are dashed grey. The Front Door page uses a statistical process control chart, the method NHS England recommends for monthly data. Each title states the finding. Titles and subtitles are DAX measures, so they stay true when a year or region is selected (for example, with London selected the Front Door chart title reads "January 2026 is the only month above the upper process limit: 389 patients a day"). The titles below are for England, 2025-26.

| Page | Title |
|---|---|
| Overview | 12-hour waits for a bed grew three times as fast as A&E demand |
| Front Door | 12-hour waits for a bed rose 7%, while admissions fell 1% |
| Beds | Beds stay over 90% full in every quarter |
| Exit | 1 in 7 beds holds a patient who is ready to leave |
| Planned Care | Waiting list down 6.8% since March 2024 |
| Data Checks | What was checked, and what to read with care |

![Overview](04_outputs/screenshots/p1_overview.png)
![Front Door](04_outputs/screenshots/p2_front_door.png)
![Beds](04_outputs/screenshots/p3_beds.png)
![Exit](04_outputs/screenshots/p4_exit.png)
![Planned Care](04_outputs/screenshots/p5_planned_care.png)
![Data Checks](04_outputs/screenshots/p6_data_checks.png)

The full report as a PDF: `04_outputs/hospital-operations-report.pdf`. The two-page management memo: `04_outputs/hospital-operations-management-memo.pdf`. Page-by-page details: `02_documentation/10_report_specification.md`.

## Folder structure

```
hospital-operations-analytics/
├── README.md                     This file
├── LICENSE                       MIT licence; the data stays under the Open Government Licence
├── .gitignore
├── .gitattributes                Keeps the download helper out of GitHub's language count
├── 01_data/
│   ├── README.md                 Sources, links, naming rule
│   ├── raw/                      Files as published, renamed only, never edited
│   │   ├── ae/                   ae_2024_04.csv to ae_2026_03.csv
│   │   ├── beds/                 beds_2024_06.xlsx to beds_2026_03.xlsx
│   │   ├── discharge/            discharge_2024_04.csv to discharge_2026_03.csv
│   │   ├── rtt/                  rtt_2024_03.csv to rtt_2026_03.csv (not in Git)
│   │   └── rtt_zip/              rtt_2024_03.zip to rtt_2026_03.zip
│   └── reference/                Lookup tables kept by the analyst (mergers, exclusions, regions, bank holidays, specialties, RTT count types)
├── 02_documentation/             Project documents, numbered in reading order
├── 03_powerbi/
│   ├── hospital-operations-analytics.pbix   Report with data (2.5 MB)
│   ├── hospital-operations-analytics.pbit   Template: queries, model, measures and pages, no data
│   └── theme/                    Report colour theme (JSON)
├── 04_outputs/
│   ├── hospital-operations-report.pdf       All six pages
│   ├── hospital-operations-management-memo.pdf   Two-page memo for the directors
│   └── screenshots/              One PNG per page, p1_overview.png to p6_data_checks.png
└── 05_scripts/                   One-off download helper, not part of the analysis
```

## Documents

| File | Purpose |
|---|---|
| 01_dataset_selection.md | Why this dataset was chosen, and what it cannot answer |
| 02_scope_document.md | Stakeholders, questions, hypotheses, KPIs, assumptions |
| 03_data_quality_log.md | Every data issue found, how it was handled, and the checks |
| 04_data_profiling_steps.md | How each source was profiled before cleaning |
| 05_kpi_definitions.md | Exact definition, aggregation rule and test value for each of the 20 KPIs |
| 06_data_model.md | Star schema: tables, relationships, design decisions and validation |
| 07_dax_measures.md | Every measure, the DAX patterns, and the test each one passed |
| 08_findings_log.md | What each KPI showed, with evidence and open questions |
| 09_analysis.md | Answers to every scope question, hypothesis scorecard, limitations |
| 10_report_specification.md | Page-by-page build guide for the Power BI report |
| 11_recommendations.md | Six recommendations with owners, evidence and measures, plus what is not recommended |
| 12_management_memo.md | Two-page memo for the three directors (PDF in `04_outputs`) |
| 13_test_log.md | Final data and report checks: expected result, actual result, and the fixes made |
| 14_case_study.md | Portfolio case study: the question, findings, build, checks and recommendations |

## Naming conventions

**Files and folders**
- Lower case, words joined with underscores, no spaces.
- Folders are numbered in the order the work happens.
- Raw files follow `<source>_<YYYY>_<MM>.<ext>`, where `YYYY_MM` is the last month the file covers.
- Documents are numbered in reading order: `NN_<topic>.md`.
- The project name uses hyphens, as GitHub repository names do: `hospital-operations-analytics`.

**Power Query and model**

| Prefix | Meaning | Loaded to model |
|---|---|---|
| `fact_` | One row per event or measurement at a stated grain, for example `fact_ae_monthly` | Yes |
| `dim_` | Descriptive table such as trust, date or specialty. `dim_trust` is a DAX calculated table (see `06_data_model.md`) | Yes |
| `ref_` | Small lookup table read from `01_data/reference` | No |
| `fn_` | Reusable Power Query function | No |
| `raw_` | All files of one source read as text, for inspection | No |
| `chk_` | Profiling check behind an entry in the data quality log | No |

- Parameters use PascalCase, for example `RawDataFolder`.
- Applied steps are named in plain English and carry the data quality log ID they fix, for example `Remove England total rows (A1)`.
- Columns use Title Case with spaces so they read well in visuals.

## How to open the report

1. Install [Power BI Desktop](https://www.microsoft.com/power-platform/products/power-bi/desktop) (free, Windows).
2. Open `03_powerbi/hospital-operations-analytics.pbix`. The data is already loaded, so the report works straight away. No download or setup is needed.
3. Use the Financial Year buttons and the Region slicer at the top of each page. Titles and subtitles update with the selection.

To read the findings without Power BI, open `04_outputs/hospital-operations-report.pdf`.

## How to reload the data

Only needed to rebuild the model from the source files, for example when NHS England publishes new months.

1. Download the files with `05_scripts/download_raw_data.ps1`, or by hand from `01_data/README.md`.
2. Open `03_powerbi/hospital-operations-analytics.pbit`. Power BI asks for the parameters `RawDataFolder` and `ReferenceDataFolder`: enter the full paths of your copy of `01_data/raw` and `01_data/reference`.
3. Select Load. A full load takes about 25 minutes; the RTT files take the longest.
4. To refresh the `.pbix` instead, open it, change the same two parameters in Power Query (Manage parameters), then select Refresh.

## Tools

Power BI Desktop, Power Query (M), DAX.

## Licence

The analysis, documents and report are under the MIT licence (`LICENSE`). The NHS England data in `01_data` is under the Open Government Licence v3.0 and contains public sector information licensed under it. It holds no patient-level data.
