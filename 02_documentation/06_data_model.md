# Hospital Operations and Performance Analytics: Data Model

Status: version 1.2, updated for the bed data fixes (B8 to B10) and the final review (sections 5, 6 and 7). The model is a star schema in Power BI Desktop, Import mode. There are five fact tables at their published grain and four dimension tables. Every relationship is one-to-many with a single filter direction, from dimension to fact, and was defined by hand.

## 1. Tables

| Table | Rows | Role | Grain | Built in | Date key |
|---|---:|---|---|---|---|
| fact_ae_monthly | 4,758 | Fact | Provider, month | Power Query | Month (first day of the month) |
| fact_beds_quarterly | 1,478 | Fact | Trust, quarter | Power Query | Quarter End |
| fact_discharge_daily | 86,415 | Fact | Trust, day | Power Query | Date |
| fact_discharge_detail | 239,857 | Fact | Trust, date, metric | Power Query | Date (first day of the month, or the weekly snapshot day) |
| fact_rtt_quarterly | 146,326 | Fact | Provider, count type, specialty, quarter end | Power Query, `fn_rtt_clean` per file | Period End |
| dim_date | 1,096 | Dimension, marked as the date table | Day, 1 April 2023 to 31 March 2026 | Power Query | Date |
| dim_trust | 646 | Dimension | Trust code after mergers | DAX calculated table | |
| dim_specialty | 23 | Dimension | RTT treatment function | Power Query from `ref_specialty.csv` | |
| dim_rtt_part | 5 | Dimension | RTT count type | Power Query from `ref_rtt_part.csv` | |

The reference queries (`ref_trust_merger`, `ref_value_exclusions`, `ref_beds_exclusions`, `ref_region`, `ref_bank_holidays`), the function `fn_rtt_clean`, and the raw and check queries are not loaded. They live in Power Query groups 1 to 5.

## 2. Diagram

```mermaid
erDiagram
    dim_date ||--o{ fact_ae_monthly : "Date = Month"
    dim_date ||--o{ fact_beds_quarterly : "Date = Quarter End"
    dim_date ||--o{ fact_discharge_daily : "Date = Date"
    dim_date ||--o{ fact_discharge_detail : "Date = Date"
    dim_date ||--o{ fact_rtt_quarterly : "Date = Period End"
    dim_trust ||--o{ fact_ae_monthly : "Trust Code"
    dim_trust ||--o{ fact_beds_quarterly : "Trust Code"
    dim_trust ||--o{ fact_discharge_daily : "Trust Code"
    dim_trust ||--o{ fact_discharge_detail : "Trust Code"
    dim_trust ||--o{ fact_rtt_quarterly : "Trust Code"
    dim_specialty ||--o{ fact_rtt_quarterly : "Specialty Code"
    dim_rtt_part ||--o{ fact_rtt_quarterly : "Part Type"
```

## 3. Relationships

All 12 are many-to-one, single direction and active. There are no bidirectional filters and no many-to-many relationships.

| # | Many side | One side | Key |
|---|---|---|---|
| 1 | fact_ae_monthly | dim_date | Month to Date |
| 2 | fact_ae_monthly | dim_trust | Trust Code |
| 3 | fact_beds_quarterly | dim_date | Quarter End to Date |
| 4 | fact_beds_quarterly | dim_trust | Trust Code |
| 5 | fact_discharge_daily | dim_date | Date |
| 6 | fact_discharge_daily | dim_trust | Trust Code |
| 7 | fact_discharge_detail | dim_date | Date |
| 8 | fact_discharge_detail | dim_trust | Trust Code |
| 9 | fact_rtt_quarterly | dim_date | Period End to Date |
| 10 | fact_rtt_quarterly | dim_trust | Trust Code |
| 11 | fact_rtt_quarterly | dim_specialty | Specialty Code |
| 12 | fact_rtt_quarterly | dim_rtt_part | Part Type |

## 4. Dimension tables

### dim_date

| Column | Example | Notes |
|---|---|---|
| Date | 01 Apr 2025 | Key |
| Year, Month, Month Start, Year Month | 2025, Apr, Apr 2025, Apr 2025 | Month and Year Month are sorted by hidden number columns |
| Financial Year | 2025-26 | April to March, sorted by Financial Year Sort |
| Financial Quarter, Financial Year Quarter | Q1, 2025-26 Q1 | Financial quarters match KH03 |
| Quarter End | 30 Jun 2025 | Joins the daily and monthly sources to the quarterly bed data |
| Weekday | Tue | Sorted Monday to Sunday |
| Bank Holiday, Day Type | Easter Monday, Bank holiday | From `ref_bank_holidays.csv`. Day Type is Weekday, Weekend or Bank holiday (KPI 14) |
| Days In Month | 30 | For per-day rates (KPI definitions, section 4) |
| In Analysis Period | True | False before 1 April 2024. March 2024 is in the table only for the RTT opening list |

### dim_trust

| Column | Notes |
|---|---|
| Trust Code | Key. Code after mergers: RAP is reported under RAL from January 2025 (A5) |
| Trust Name, Trust Label | Latest name as published, preferring discharge, then A&E, beds and RTT (A4). Label adds the code |
| Region | NHS England region from A&E, then beds (B7). "No region in source" for the 395 providers found only in RTT |
| Codes Merged In | RAP for RAL |
| Is Acute Trust, Population | P1: the 118 trust codes in the discharge collection. Population shows "Acute trust" or "Other provider" |
| Has Type 1 A&E | 121 providers: the 118 acute trusts and 3 children's trusts |
| A&E Months, Beds Quarters, Discharge Months, RTT Quarter Ends | Periods with data for each trust. Beds Quarters counts real returns only, not all-zero rows (B9) |
| Stable A&E, Stable Beds, Stable Discharge, Stable RTT | P2: acute trusts with data in every period of that source |

### dim_specialty and dim_rtt_part

`dim_specialty` holds the 23 treatment functions, with a short name and an analyst grouping (Surgical, Medical, Other). The grouping is not an NHS classification.

`dim_rtt_part` holds the 5 count types, with a pathway stage (Completed, Waiting, New) and an admission type. Part_2A (waiting with a decision to admit) is part of Part_2 (the whole waiting list). The table says so in its Note column, because adding the two would count those patients twice.

## 5. Design decisions

| Decision | Why | Trade-off |
|---|---|---|
| Each fact table keeps the grain it is published at | Rolling up daily or monthly data to a common grain in Power Query would lose detail that KPIs 9 to 14 need | Measures must follow the aggregation rules in the KPI definitions (section 2), for example averaging bed quarters and taking the last RTT quarter end |
| One date table at day grain; each fact joins on its own date | One set of slicers filters every page. A month, quarter or year filter works on every fact | A single-day filter shows beds and RTT only on quarter-end days. Visuals for those sources use quarter or month level |
| Date table covers whole financial years 2023-24 to 2025-26 | Whole years are needed for year-on-year logic, and March 2024 for the RTT opening list | 2023-24 is outside the analysis period; `In Analysis Period` filters it out |
| dim_trust is a DAX calculated table | It must hold every code from all five facts. In Power Query it would re-read the 750 MB of RTT files on every refresh | Calculated after each refresh; its logic lives in DAX, not Power Query. Recorded here so a reviewer knows where to look |
| Trust names kept as published (upper case) in `Trust Name`; `Trust Label` gives a short name in normal capitals plus the code | `Trust Name` matches the NHS files; `Trust Label` reads well in visuals and keeps the code for traceability | Two name columns; reports use `Trust Label` |
| Region from A&E first | KH03 miscodes two trusts in two quarters (B7) | Providers found only in RTT have no region; they are outside the analysis population |
| Populations P1 and P2 are flags on dim_trust | One definition, used by every measure and slicer (KPI definitions, section 3) | Flags must be recalculated if new files are added; they are, because dim_trust is recalculated on refresh |
| Discharge detail stays in long format | 51 metrics in 6 groups. Metric Group, Delay Series, Reason Group and Metric are attributes of each row | A measure must always filter one Metric or Delay Series. These columns stay visible on the fact table and have descriptions |
| Duplicate descriptive columns in facts (Org Name, Region, Reported Org Code) are hidden, not removed | Kept for traceability to the source files and for the Data Checks page | Slightly larger model; removed in the final tidy if no check uses them |
| `Bed Flag Label` is a calculated copy of `Bed Flag`, sorted by the hidden `Bed Flag Order` (B8 = 1 and 2, B10 = 3, B9 = 4, unexpected = 9) | The Data Checks table must list entry errors and partial returns before the 14 missing returns. A column cannot be sorted by a column calculated from itself, so the copy carries the sort | Two columns with the same values; `Bed Flag` is hidden |
| Reference tables are CSV files, not loaded | They can be reviewed and edited without opening the model | Each CSV must exist in `01_data/reference` |

## 6. Settings and hidden fields

- **Auto date/time: off.** Power BI otherwise builds a hidden date table for every date column. They duplicate `dim_date` and ignore the financial year.
- **Implicit measures: discouraged.** Every number in the report comes from an explicit measure (`07_dax_measures.md`), so a column can never be summed by accident.
- **Hidden:**
  - every fact table key and every numeric fact column
  - source file names and duplicate descriptive columns
  - every sort-helper column
- **Visible on facts:** only `Data Flag` (daily discharge), `Bed Flag Label` (beds) and the four attribute columns of the discharge detail table. `Bed Flag` and `Bed Flag Order` are hidden.
- **Default summarisation is off** on every code, sort number, period count and year column.
- **Descriptions** are on the model, on every table, on every measure, and on every column that needs a rule to be used correctly (including Trust Code, Has Type 1 A&E, Days In Month, Bank Holiday, Specialty Code and Part Type).
- **Measures:** 93, all in `_Measures`; the 28 title measures and two helpers are hidden (`07_dax_measures.md`).

## 7. Validation

| Check | Result |
|---|---|
| Fact rows with no matching date, trust, specialty or count type | 0 in all five fact tables |
| Trust codes in dim_trust | 646, all unique |
| Type 1 attendances summed by region | 33,141,038, equal to the fact total |
| 4-hour performance 2025-26, through dim_date | 74.9%, equal to the KPI reference value |
| G&A occupancy 2025-26, through dim_date | 91.6%, equal to the KPI reference value |
| 12-hour DTA waits March 2026, through dim_date | 46,665, equal to the KPI reference value |
| Weekend discharge ratio 2025-26, through Day Type | 0.61, equal to the KPI reference value |
| X1: acute trusts found in A&E with Type 1 activity | 118 of 118, all 24 months. 3 more Type 1 providers are children's trusts, outside the adult discharge collection |
| X2: acute trusts found in beds with G&A beds | 118 of 118; 114 with a real return in all 8 quarters (B9) |
| X3: acute trusts found in RTT | 118 of 118; 117 at all 9 quarter ends (RHQ missing 3) |
| Final review: duplicate keys in dim_trust, dim_date, dim_specialty | 0 |
| Final review: duplicate rows at each fact grain (A&E, beds, discharge) | 0 |
| Final review: date table | 1 April 2023 to 31 March 2026, no missing days |
| Final review: relationships | 12, all many-to-one, single direction, active; no fact-to-fact joins |
| Final review: Bed Flag Order | Every flag value maps to 1 to 4; none to 9 |

## 8. Population sizes

| Source | P1 acute trusts | P2 stable reporters | Not stable |
|---|---:|---:|---|
| A&E | 118 | 118 | |
| Beds | 118 | 114 | RGP, RNA, RTX, RWH sent an all-zero return in Q4 2025-26 (B9) |
| Discharge | 118 | 114 | RA2, RJN, RKB, RPA miss at least one whole month |
| RTT | 118 | 117 | RHQ (R5) |

RTT waiting list for the 117 stable acute trusts (KPI 16, P2), used for trends:

| Quarter end | Waiting list |
|---|---:|
| Mar 2024 | 6,795,695 |
| Jun 2024 | 6,879,993 |
| Sep 2024 | 6,823,701 |
| Dec 2024 | 6,719,894 |
| Mar 2025 | 6,692,961 |
| Jun 2025 | 6,614,591 |
| Sep 2025 | 6,615,716 |
| Dec 2025 | 6,522,487 |
| Mar 2026 | 6,331,403 |

The all-provider figures (P3) are higher because they include independent sector and community providers, and RHQ before September 2025.

## 9. Lessons

- Check the source's own scope before calling a missing code an error. The three Type 1 providers not in the discharge data are children's trusts, and the discharge collection covers adults only.
- A region code in one source can be wrong when two other sources agree. Take attributes from the most reliable source and log the others.
- A dimension built from several facts belongs where it is cheapest to build. Here that is DAX, because Power Query would re-read the largest source.
- Check for hidden auto date/time tables. They do not show in the field list, but each one adds a table and a relationship.
- A population flag is only as good as the count behind it. A row of zeros counted as a return kept four trusts in the stable beds group that had no data for March 2026.
