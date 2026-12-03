# Hospital Operations and Performance Analytics: Data Quality Log

Status: profiling complete and cleaning applied for all four datasets. A second pass during the analysis compared every trust's values with its own median and added A8 to A10 and B8 to B10. A key check on the discharge detail table before the report build added D15. Each fix is a named Power Query step that carries its issue ID, for example `Remove England total rows (A1)`. Every fact table has been reconciled to the raw files and, for RTT, to NHS England's published figures. The four issues handled in the data model (A4, A6, R5, R6) are now applied there; see `06_data_model.md`.

Model file: `03_powerbi/hospital-operations-analytics.pbix`. Profiling was done on the full data set. Every column was loaded as text first, so nothing was converted before it was checked. An issue is logged only when profiling showed it.

## Where the work lives in Power BI

| Query group | Queries | Loaded to model |
|---|---|---|
| 1 Parameters | `RawDataFolder`, `ReferenceDataFolder` | No |
| 2 Reference | `ref_trust_merger`, `ref_value_exclusions`, `ref_beds_exclusions`, `ref_region`, `ref_bank_holidays`, `ref_rtt_part`, `ref_specialty` (read from `01_data/reference`) | No |
| 3 Functions | `fn_rtt_clean` | No |
| 4 Raw (not loaded) | `raw_ae`, `raw_beds`, `raw_discharge` | No |
| 5 Checks (not loaded) | `chk_ae_headers`, `chk_ae_long`, `chk_ae_text`, `chk_beds_layout`, `chk_discharge_files`, `chk_rtt_profile` | No |
| 6 Fact tables | `fact_ae_monthly`, `fact_beds_quarterly`, `fact_discharge_daily`, `fact_discharge_detail`, `fact_rtt_quarterly` | Yes |
| 7 Dimension tables | `dim_date`, `dim_specialty`, `dim_rtt_part` (`dim_trust` is a DAX calculated table) | Yes |

The raw and check queries stay in the file so any check can be run again, but they are not loaded. This keeps the model small and the refresh short.

## Source files

| Dataset | Files | Rows profiled | Notes |
|---|---|---:|---|
| A&E (raw_ae) | 24 monthly CSV, Apr 2024 to Mar 2026 | 4,782 | 4,758 provider rows plus 24 total rows |
| Beds (raw_beds) | 8 quarterly Excel files, sheet NHS Trust by Sector | 1,500 | 1,478 trust rows, 8 England rows, 14 blank rows |
| Discharge (raw_discharge) | 24 monthly CSV | 724,072 | 22,815 (Apr 2024) to 38,640 rows per file |
| RTT (chk_rtt_profile) | 9 quarter-end CSV, Mar 2024 to Mar 2026 | 1,649,823 | 179,823 to 185,417 rows per file |

How the RTT checks were run: the key columns and totals were checked on all 9 files. The week-by-week checks (sum of the 105 week columns, empty week cells) were run on every C_999 total row of the March 2026 file (40,842 rows), because running them on all 1.6 million rows took longer than a refresh allows. That result, together with the specialty-against-total check on all 9 files, is the evidence for the week columns.

## Summary

| Dataset | Issues found | Fixed in Power Query | Handled in model, measures or report |
|---|---:|---:|---:|
| A&E | 10 | 4 | 6 (A4, A6, A7, A8, A9, A10) |
| Beds | 10 | 9 | 1 (B7) |
| Discharge | 15 | 13 | 2 (D5, D10 floor) |
| RTT | 7 | 5 | 2 (R5, R6) |

## Issue log

| # | Dataset | Column | Issue | How found | Rows affected | Severity | Fix applied | Business impact |
|---|---|---|---|---|---:|---|---|---|
| A1 | A&E | Period, Org Code | A total row in every file. 23 files label it Period "Total"; February 2026 has Period "MSitAE-FEBRUARY-2026" and only Org Code "TOTAL". April and September 2024 write the code as "Total " with a trailing space | Distinct Period values were 25 for 24 files; per-file check of rows where Period or Org Code is "total" after trim and upper case | 24 | High | `Remove England total rows (A1)` removes rows where the trimmed, upper-case Period or Org Code is "TOTAL". The total rows stay visible in `chk_ae_text` | Kept in, every England total would double. Removing by Period alone would miss February 2026 |
| A2 | A&E | Header (Sep 2024) | September 2024 has 6 extra header columns (blank, `_1` to `_4`, `a`) and every row ends with 6 empty fields | Header check: 2 distinct headers, 23 files against 1; raw file inspected | 198 rows in 1 file | Low | `Expand by column name (A2)` ignores the extra columns. They hold no data | None |
| A3 | A&E | Parent Org | Trailing space on most region names, for example "NHS ENGLAND MIDLANDS " | Text check in Power Query (171 to 175 rows per file). Not visible in DAX: the Power BI engine ignores trailing spaces and case when comparing text | About 4,150 | Medium | `Trim text columns (A3)` | Regions would split into two values in Power Query merges |
| A4 | A&E | Org name | 8 Org Codes have two names during the period (renames such as "NHS Trust" to "Teaching NHS Trust"; one urgent treatment centre) | Distinct names per Org Code | 8 codes | Low | Applied in the model: `dim_trust[Trust Name]` keeps the latest published name per code | Duplicate trust labels in visuals |
| A5 | All | Org Code | RAP (North Middlesex University Hospital NHS Trust) reports April to December 2024 only, in every source. It was acquired by Royal Free London NHS Foundation Trust (RAL) on 1 January 2025 | Months per Org Code; merger confirmed from public sources | A&E 9 rows, beds 3, discharge 275 days, RTT 286 rows | Medium | `ref_trust_merger` maps RAP to RAL. Every fact table has `Add trust code after mergers (A5)`: **Trust Code** is the code after mergers, used for trends; **Reported Org Code** keeps the code as published | Without the mapping, RAL shows a false jump in volume in January 2025 |
| A6 | A&E | Org Code | 207 provider codes, only 122 with any Type 1 attendances. Most rows are urgent treatment centres, walk-in centres and community providers | Distinct codes with Type 1 attendances greater than 0 | 85 codes | Medium | Applied in the model: `dim_trust[Is Acute Trust]` marks the 118 acute trusts (P1, X1) | Rates per trust would include sites without major A&E |
| A7 | A&E | All | Rows per month vary from 197 to 201 providers | Rows per file | n/a | Low | None: note only | Totals should be compared on a fixed trust list |
| A8 | A&E | Type 1 attendances | RWD (United Lincolnshire Teaching Hospitals) Type 1 attendances step up from 9,359 to 11,294 a month (April to December 2024) to 14,759 to 18,625 (January 2025 onwards). Emergency admissions stay at 4,053 to 5,160 a month throughout | Each trust's monthly values against its own median (ratio outside 0.67 to 1.5) | 9 months | Medium | Kept as published. A change in what the trust counts as Type 1 is the most likely cause, because admissions do not move. The analysis tests every attendance finding with and without RWD | RWD adds about 66,000 of the 361,160 rise in acute Type 1 attendances between the two years. Growth is 2.2% with RWD and 1.8% without RWD and RJL |
| A9 | A&E | Type 1 attendances | RJL (Northern Lincolnshire and Goole) April 2024: 15,035 Type 1 attendances against 8,126 to 10,855 in the other 23 months. Admissions that month (4,816) are normal | Same median check | 1 | Low | Kept as published, listed here and covered by the same sensitivity test as A8 | Adds about 6,000 attendances to 2024-25 |
| A10 | A&E | Emergency admissions via A&E | RKB (University Hospitals Coventry and Warwickshire) emergency admissions via A&E fall from 3,216 (May 2024) to 949 (February 2026) while Type 1 attendances stay at 10,786 to 13,287 a month. 12-hour waits also fall, from 59 to 90 a month (April to June 2024) to 8 to 31 a month in 2025-26 | Same median check | 24 months | Medium | Kept as published. A recording change for admissions (for example same-day emergency care no longer counted) is the most likely cause, not confirmed. Covered by the sensitivity test for H2 | Lowers the national admission rate a little. The H2 result is the same with RKB excluded |
| B1 | Beds | Header | Column "Learning Disabilities" renamed "Learning Disability" from Q3 2025-26 | Header row of each file | 2 of 8 files | High | `Name columns by position (B1)` | Combining by name would leave the Learning Disability columns empty for the last two quarters |
| B2 | Beds | All | Rows 1 to 15 are titles, notes and the header; the header is row 15 in all 8 files | Layout check (`chk_beds_layout`) | 15 per file | Low | `Skip title and header rows (B2)` | Must be checked again if new files are added |
| B3 | Beds | All | Blank spacer rows below the header: 4 in Q1 and Q2 2024-25, 1 in the other files | Rows with no Year and no Org Name | 14 | Low | `Remove blank spacer rows (B3)` | Blank trusts in visuals |
| B4 | Beds | Org Name | One England total row per file | Org Name = "England" | 8 | High | `Remove England total row (B4)`. Used as check X7 | Totals would double |
| B5 | Beds | Pct columns | When a trust has no beds of a type, the % cell is "-" in most files but "0" in Q1 2024-25 (19 of 31 such rows) | % values where available G&A beds = 0 | 19 | Low | `Remove separator and percent columns (B5, B6)`. Occupancy will be a measure: occupied divided by available | 0% would be wrong for a trust with no beds |
| B6 | Beds | Sep 1 | The first separator column holds "0" on the England row in the first six files | Non-blank separator values | 6 | Low | Same step as B5 | None |
| B7 | Beds | Region Code | Two Midlands trusts carry the East of England code Y61 in Q3 and Q4 2025-26: RNA (The Dudley Group) and RQ3 (Birmingham Women's and Children's). A&E, discharge and their ICB place both in the Midlands | Each region code compared with the region the same trusts have in A&E and discharge | 4 | Low | `Add region name (ref_region)` keeps the published code. The trust dimension takes region from A&E first, so both trusts show as Midlands | Regional bed totals would move two trusts to the wrong region in two quarters |
| B8 | Beds | Available G&A, Occupied G&A | Two single values far from the trust's own level: RKE (Whittington Health) Q3 2024-25 available G&A 2,531.74 against a median of 259.67, with occupied unchanged at 246.6; RNU (Oxford Health) Q4 2025-26 occupied G&A 2.00 against a median of 107.40, with available unchanged | Each trust's quarterly values against its own median (ratio outside 0.67 to 1.5) | 2 | High | Listed in `01_data/reference/ref_beds_exclusions.csv` with action "Set to null". `Set extreme available beds to null (B8)` and `Set extreme occupied beds to null (B8)` blank the wrong side only; Bed Flag says which. `G&A Bed Occupancy %` uses only rows where both sides exist | RKE alone added about 2,270 beds to Q3 2024-25 and lowered national occupancy that quarter from 92.3% to 90.8% |
| B9 | Beds | All bed columns | 14 rows have 0 available and 0 occupied beds in every sector. They are missing returns, not trusts with no beds: RGP, RNA, RQ3, RTX, RWH and RYX in Q4 2025-26, RY6 in Q4 2024-25, and RYX in 7 more quarters | Rows where Available Total and Occupied Total are both 0 | 14 | High | `Set missing submissions to null (B9)` blanks all ten bed columns and sets Bed Flag "Missing submission (B9)". `dim_trust[Beds Quarters]` counts real returns only, so RGP, RNA, RTX and RWH leave the stable beds population (P2 beds is now 114) | Kept as 0, four acute trusts would show a fall to zero beds in March 2026 and March 2026 would lose about 2,500 G&A beds that these five trusts had open in December 2025 (2,471.6) |
| B10 | Beds | Available G&A, Occupied G&A | Three rows where available and occupied beds both drop for a quarter and then recover, so occupancy stays normal: RDU (Frimley Health) Q2 and Q3 2024-25, with the same values in both (829.78 available against a median of 1,288.25), and RRF (Wrightington, Wigan and Leigh) Q3 2024-25 (184.18 against 526.90) | Same median check | 3 | Medium | Listed in `ref_beds_exclusions.csv` with action "Flag only". Values kept, Bed Flag "Suspect partial return, kept (B10)". They do not change occupancy. Bed totals are about 460 too low in Q2 2024-25 and about 800 too low in Q3 2024-25, so bed trends compare Q4 with Q4 | Totals for two quarters understated |
| D1 | Discharge | Header | April and May 2024 have 8 columns, without Metric Type and Metric Group | Header check per file (`chk_discharge_files`) | 46,137 | High | `Expand by column name (D1)` in both discharge tables. In the detail table, `Fill metric group and type for April and May 2024 (D1)`. After D2, only additional bed days rows remain for those months, so they get "Additional bed days lost" and "Weekly snapshot metric" | Metric Type filters would drop two months |
| D2 | Discharge | Metric | Delay reason and discharge destination categories changed in June 2024. April and May 2024 use an older list (for example "Awaiting transport", "P3 - Care Home (new admission, likely permanent)") | Months per metric: 33 metrics only in April and May 2024 | 33 metrics | High | `Remove old delay reason and destination categories (D2)` keeps delay reasons and destinations from June 2024 | Reason trends would break at June 2024 |
| D3 | Discharge | Metric | Some names differ only by invisible characters: a non-breaking space (U+00A0) or narrow no-break space (U+202F), shown as "?" in the two Windows-1252 files | Months per metric: 2 pairs of the same reason with different characters | 2 metrics, 2 months | Medium | `Normalise special spaces in metric names (D3)` replaces the special spaces and "?" artefacts, line breaks and double spaces | The same reason would appear twice, each with gaps |
| D4 | Discharge | Metric | Additional bed days metrics renamed in June 2024 ("7+ days" became "7 days or over", same for 14 and 21) | Months per metric | 3 metrics | Medium | `Rename old additional bed days metrics (D4)`. The three metrics now run for all 24 months | Gap in long-stay trends |
| D5 | Discharge | Metric | "Total number of delayed bed days in the month", its cost and the daily average exist only from August 2025 | Months per metric | 3 metrics | Medium | No change to the data. KPI 13 is reported from August 2025 only, and the report says so | KPI 13 covers 8 months, not 24 |
| D6 | Discharge | Metric Type | Typo: "Weekly snaphot metric" (19,251 rows) next to "Weekly snapshot metric" (291,242) | Distinct values | 19,251 | Low | `Fix metric type typo (D6)` | Filters on the correct label would drop rows |
| D7 | Discharge | Encoding | April 2025 and June 2025 are Windows-1252; the other files are UTF-8 with a byte order mark | Same file read with both encodings; dashes broke under UTF-8 for those two | 2 files | Medium | `Read each CSV as Windows-1252 (D7)`. UTF-8 files with the marker are still read correctly | Broken characters and split metric names |
| D8 | Discharge | Value | Non-numeric values: "-" and "#N/A" | Values that fail number conversion | 7,554 | Medium | `Convert values to numbers, missing as null (D8)`. Never replaced with 0. In the detail table this leaves 2,477 empty values (2,211 additional bed days, 266 delay reasons) | Missing would count as zero |
| D9 | Discharge | Value (core daily) | On 1,115 trust-days all three daily metrics are "-" (missing submissions), across 54 trusts and all 24 files | Core metrics at PROVIDER level | 1,115 trust-days | Medium | Values kept as null. `Add data flag (D9, D10, D11)` sets Data Flag "Missing submission (D9)" | Averages would be biased if missing days were counted as 0 |
| D10 | Discharge | Value (remaining) | 51 trust-days with a negative number remaining in hospital: more discharges than patients counted as no longer meeting the criteria | Negative values; remaining = NCTR minus discharged holds on every complete row, so the negatives come from the inputs | 51 | Medium | Kept as published and flagged "Negative remaining kept as published (D10)". The Delayed Patients measure counts them as 0 (`07_dax_measures.md`) | Small effect on totals; visible in daily lines for those trusts |
| D11 | Discharge | Value (NCTR) | 4 extreme single-day values, about 6 to 10 times the trust's median: RFR 31/05/2024 (1,574, median 152), RDE 28/09/2024 (1,936, median 237.5), RRV 06/11/2024 (1,156, median 140), RC9 31/12/2025 (1,211, median 201) | Values above 1,000 against each trust's median | 4 | Medium | Listed in `01_data/reference/ref_value_exclusions.csv`. `Set extreme NCTR values to null (D11)` and `Set matching remaining values to null (D11)`, flagged "Extreme value set to null (D11)". Discharged is kept | Single-day spikes in trust lines and inflated averages |
| D12 | Discharge | Level | National, Region, ICB and PROVIDER rows in one file. On 56 of 730 days the National figure differs from the sum of providers, by at most 26 patients | Sum of providers against the National row, daily NCTR | 56 days | Low | `Keep provider rows only (D12)` | Totals counted four times if levels are not filtered |
| D13 | Discharge | Metric (LOS 7+ Costs group) | The "Delay reason LOS 7+ Costs" group holds 3 trust totals next to the reasons: the daily average of patients no longer meeting the criteria to reside, total delayed bed days in the month, and their total cost. They match no reason prefix | Rows in a delay reason group with no reason group | 2,832 (944 per metric, 8 months) | High | `Add delay reason group (D13)` labels them "Group total, not a reason" | Summed with the reasons, they would double-count delayed bed days and cost |
| D14 | Discharge | Metric Group | No delay reason group covers all 24 months. "Delay reason" runs June 2024 to July 2025 (14 months). "Delay reason LOS 7+" runs April 2025 to March 2026 with June 2025 missing (11 months). "Delay reason LOS 14+" and "Delay reason LOS 7+ Costs" run August 2025 to March 2026 (8 months). "Delay reason" is most likely the LOS 14+ series under an older label: (1) NHS England's collection page describes the monthly delay reason averages as covering patients with a stay of 14 days or more; (2) its level joins the LOS 14+ series (8,177 patients in July 2025, 8,272 in August 2025); (3) in the months where both exist it is about 27% below LOS 7+ (8,685 against 11,832 in April 2025), so it is not the 7+ series | Distinct months per metric group; national totals in overlap and adjacent months | All delay reason rows | Medium | No change to the values. `Add delay series (D14)` adds a **Delay Series** column: "LOS 14+" for "Delay reason" and "Delay reason LOS 14+" (one series, June 2024 to March 2026), "LOS 7+" and "LOS 7+ costs" for the others. Assumption to confirm with the data owner: the label change in August 2025 did not change the population | Without the series column, charts would mix populations. With it, the LOS 14+ reason trend covers 22 months |
| D15 | Discharge | Org Code, Period, Metric | Some rows are published twice, so the table key (trust, date, metric group, metric) was not unique. (1) Delay reason "Capacity – Awaiting restart of existing social care arrangements (Pathway 0)" appears twice for every trust in each file from June 2024 to January 2025, with the same value both times (944 pairs, plus 7 pairs where both are empty). (2) For additional bed days, the last weekly snapshot of a month is in two files: the month it falls in holds "#N/A" and the next month's file holds the number. Example: RJ1, 29/04/2024, LOS 7+ is "#N/A" in the April file and 780 in the May file. No key had two different numbers | Rows per trust, date, metric group and metric; then the value and source file of every repeat; then the raw CSV lines | 2,730 (951 delay reason, 1,779 additional bed days) | Medium | `Remove rows published twice (D15)` sorts by Value, largest first, buffers the table and keeps one row per key, so the copy with a number is kept and the empty copy is dropped | The Pathway 0 repeats counted that reason twice in 2024-25: acute LOS 14+ delayed patients were 8,829 a month instead of 8,777, and the capacity share 34.4% instead of 34.1%. The bed day repeats were empty, so no total changed, but row counts were too high. No reported finding used these months: F22 and the KPI reference values are for 2025-26 |
| R1 | RTT | Total, Patients with unknown clock start date | Both columns are empty on every row of Part_2 (waiting list), Part_2A (waiting with decision to admit) and Part_3 (new periods). Only Total All is filled for these parts | Blank counts by part type, all 9 files | 1,192,823 | High | `Replace empty count cells with null (R1, R3)`, then `Add pathways from Total All (R1)`: **Pathways** = Total All for every part | A measure built on Total would show an empty waiting list |
| R2 | RTT | 105 week columns | Part_3 (new RTT periods) has no week breakdown: all 105 week columns are empty | Week blanks on C_999 rows, March 2026 (8,280 of 8,280 Part_3 rows) | All Part_3 rows | Low | Expected: a new referral has not waited yet. `Add week breakdown flag (R2)` sets **Has Week Breakdown** to false for Part_3, and its week bands stay empty | Week band measures must exclude Part_3 |
| R3 | RTT | Patients with unknown clock start date | Empty on part of the completed pathway rows (Part_1A 56,102 of 169,358; Part_1B 102,565 of 287,642) | Blank counts by part type | 158,667 | Low | `Add unknown start, empty as 0 (R3)`. Total plus unknown equals Total All on every row when empty is read as 0 | None once treated as 0 |
| R4 | RTT | Treatment Function Code | C_999 Total rows sit next to the 23 specialty codes (18 named, 5 "Other") | Code list; sum of specialties against C_999 | One C_999 row per provider, commissioner and part | High | `Remove C_999 total specialty rows (R4)`. Totals are the sum of specialty rows, which equals C_999 in all 9 files | Patients counted twice |
| R5 | RTT | Provider Org Code | Sheffield Teaching Hospitals (RHQ) is missing from September 2025, December 2025 and March 2026. It had 91,323 to 96,817 pathways on the list at the earlier quarter ends. NHS England's March 2026 press notice confirms RHQ did not submit that month | Rows per provider per file | 3 of 9 files | High | Applied in the model: `dim_trust[Stable RTT]` marks the 117 acute trusts present at all 9 quarter ends (P2). Trend measures use it; the Data Checks page shows the RHQ gap | The England list would appear to fall by about 90,000 more than it did, which biases hypothesis H8 |
| R6 | RTT | Provider Org Code | The provider count grows from 447 to 533 across the files, while NHS trust-style codes fall from 158 to 149 (mergers and the RHQ gap). Most growth is independent sector and community providers | Distinct providers per file | n/a | Medium | Applied in the model: trust views use `dim_trust[Is Acute Trust]` (P1), as in the scope | Trends over all providers would mix new reporters with real change |
| R7 | RTT | Commissioner Org Code | One row per paying commissioner: 129 commissioners, so a trust appears many times per specialty and part | Row grain check | All rows | Medium | `Remove commissioner columns (R7)` and `Group by provider, part and specialty (R7)`. The 105 week columns are reduced to **Within 18 Weeks** (first 18 columns) and **Over 52 Weeks** (from "Gt 52 To 53 Weeks") | Row counts are not patient counts |

## Reconciliation of the fact tables

Each fact table was checked against the raw files after cleaning, and again after the full refresh in Power BI Desktop with the final folder layout.

| Table | Grain | Rows | Checks | Result |
|---|---|---:|---|---|
| fact_ae_monthly | Provider, month | 4,758 | Rows = 4,782 raw minus 24 total rows. Type 1 attendances 33,141,038 and 12-hour DTA waits 1,103,408 against the sum of the 24 removed total rows. One row per provider and month. 24 months, 7 regions | Equal. No duplicates |
| fact_beds_quarterly | Trust, quarter | 1,478 | Rows = 1,500 raw minus 8 England and 14 blank rows. G&A available 835,427.36 and occupied 763,091.61 against the sum of the 8 England rows, checked before B8 to B10. 8 quarter ends. Bed Flag: OK 1,459, Missing submission 14, Suspect partial return 3, Available set to null 1, Occupied set to null 1 (sum 1,478) | Equal |
| fact_discharge_daily | Trust, day | 86,415 | 730 days. Flags: OK 85,245, Missing submission 1,115, Negative remaining 51, Extreme value 4 (sum 86,415). Discharged 7,229,118 against the raw provider rows. Remaining = NCTR minus discharged on all 85,296 rows with three values. Highest NCTR after D11 is 831 | Equal. No duplicates |
| fact_discharge_detail | Trust, date, metric | 239,857 | 51 metrics. Rows by group after D15: Additional bed days lost 36,936; Discharge destination 20,824; Delay reason 61,383; Delay reason LOS 7+ 48,026; Delay reason LOS 14+ 34,928; Delay reason LOS 7+ Costs 37,760 (sum 239,857). One row per trust, date, metric group and metric (2,730 repeats removed, D15). No delay reason row left without a group | Equal |
| fact_rtt_quarterly | Provider, part, specialty, quarter end | 146,326 | Waiting list (Part_2) per file against the England list below. One row per quarter end, provider, part and specialty. No empty Pathways. Within 18 Weeks plus Over 52 Weeks never exceeds Pathways. 23 specialty codes | Equal in all 9 files. No duplicates |

## RTT against published figures (X4, X8)

| Quarter end | Waiting list (Part_2) | Within 18 weeks | Published % within 18 weeks | Over 52 weeks | Note |
|---|---:|---:|---:|---:|---|
| Mar 2024 | 7,568,737 | 57.2% | 57.2% | 311,419 | |
| Jun 2024 | 7,651,959 | 58.9% | 58.9% | 305,215 | |
| Sep 2024 | 7,603,031 | 58.5% | 58.5% | 251,604 | |
| Dec 2024 | 7,494,301 | 58.9% | 58.9% | 203,023 | |
| Mar 2025 | 7,449,470 | 59.7% | 59.8% | 182,572 | Revised file, see X4 |
| Jun 2025 | 7,400,275 | 61.5% | 61.5% | 194,715 | |
| Sep 2025 | 7,329,574 | 61.7% | 61.8% | 181,947 | RHQ missing |
| Dec 2025 | 7,231,880 | 61.4% | 61.5% | 142,204 | RHQ missing |
| Mar 2026 | 7,045,510 | 65.2% | 65.3% | 95,824 | RHQ missing |

The published percentages come from NHS England's RTT statistical press notices (time series table and the March 2026 notice). NHS England adds estimates for missing trusts to its percentage; this model does not. That is the likely reason the three quarters without RHQ are 0.1 points lower.

## Columns and checks with no issues

| Dataset | Column or check | Check done | Result |
|---|---|---|---|
| A&E | 18 count columns | Blank, null, non-numeric, decimal and negative values | None in 4,782 rows |
| A&E | Over 4 hours against attendances | Type 1, Type 2, Other department, booked Type 1 | Never higher |
| A&E | Emergency admissions against attendances | Type 1 | Never higher |
| A&E | 12-hour DTA waits against emergency admissions | All types | Never higher |
| A&E | Duplicates | One row per Org Code and month | None |
| A&E | Total rows against sum of providers | Type 1 attendances and 12-hour waits, each file | Equal in all 24 files |
| A&E | Org Code, Org name spaces | Leading, trailing, double spaces | Only on the total rows |
| Beds | Bed counts | Non-numeric, negative | None |
| Beds | Occupied against available | G&A and total | Never higher |
| Beds | Total against sectors | Available total = G&A + LD + Maternity + MI | Equal |
| Beds | Sum of trusts against England row | G&A available and occupied, each quarter | Equal (to floating-point rounding) |
| Beds | Duplicates | One row per Org Code and quarter | None |
| Beds | Sheet and header row | Same sheet name and header row in all 8 files | Yes (7 files also have a "Data Quality" sheet) |
| Discharge | Period | Format dd/mm/yyyy, 730 distinct days | All valid |
| Discharge | Core daily metrics | Present for every day and every reporting trust; no duplicates per trust, day and metric | Yes |
| Discharge | Remaining = NCTR minus discharged | Every trust-day with all three values | True on every row |
| Discharge | Decimals in core counts | Whole numbers only | Yes |
| Discharge | Org names | One name per Org Code at provider level | Yes |
| RTT | Headers | 105 week columns in all 9 files; same key columns | Yes |
| RTT | Period | One value per file, March 2024 to March 2026 | Yes |
| RTT | Part types and specialties | 5 part types; 23 specialty codes plus C_999, each with one name | Yes |
| RTT | Duplicates | One row per file, provider, commissioner, part and specialty | None |
| RTT | Missing keys | Blank provider or specialty codes | None |
| RTT | Negative values | Total, unknown, Total All | None |
| RTT | Total All rule | Total plus unknown start equals Total All (empty read as 0) | True on every row |
| RTT | Week columns against totals (March 2026, all C_999 rows) | Sum of 105 weeks against Total (Part_1A, 1B) and Total All (Part_2, 2A) | Equal on 32,562 of 32,562 rows; no partly empty week rows |
| RTT | Specialties against C_999 (Part_2, all 9 files) | Sum of specialty rows against C_999 rows | Equal in all 9 files |

## Facts for the model (not errors)

- Provider codes: A&E 207 (122 with Type 1 activity), beds 188 (156 with G&A beds), discharge 119 (118 after the RAP merger; 114 report in all 24 months), RTT 559 across the files (149 to 158 NHS trust-style codes).
- Discharge detail values for delay reasons are monthly averages of a weekly snapshot, so they have decimals and are averaged across months, never added.
- G&A occupancy ranges from 1.8% to 100% across trust quarters. The low end is trusts with very few G&A beds. RNU's 1.8% was an entry error and is now blank (B8).
- The Power BI engine compares text without regard to case or trailing spaces. Text cleaning must be done in Power Query, where comparisons are exact.
- England RTT waiting list (Part_2, all providers in the file): March 2024 7,568,737; June 2024 7,651,959; September 2024 7,603,031; December 2024 7,494,301; March 2025 7,449,470; June 2025 7,400,275; September 2025 7,329,574; December 2025 7,231,880; March 2026 7,045,510. The last three exclude RHQ (R5).

## Cross-checks between tables

| # | Check | Expected | Result |
|---|---|---|---|
| X1 | Trusts in discharge found in fact_ae_monthly | All, or differences explained | 118 of 118, with Type 1 activity in all 24 months. Three more Type 1 providers are children's trusts (RBS, RCU, RQ3), outside the adult discharge collection |
| X2 | Trusts in discharge found in fact_beds_quarterly | All, or differences explained | 118 of 118. 114 have a real return in all 8 quarters; RGP, RNA, RTX and RWH sent an all-zero return in Q4 2025-26 (B9). The other 37 trusts with G&A beds are outside the acute population |
| X3 | Trusts in discharge found in fact_rtt_quarterly | All, or differences explained | 118 of 118. 117 at all 9 quarter ends; RHQ is missing from 3 (R5) |
| X4 | RTT waiting list against the press notice | Equal, allowing for revisions | March 2025 at first publication: 7,420,899 pathways and 180,242 over 52 weeks. The revised file used here: 7,449,470 and 182,572. The revision added 28,571 pathways, which explains both gaps |
| X5 | A&E total rows against sum of providers | Equal | Equal in all 24 files |
| X6 | Discharge: remaining = no longer meeting criteria minus discharged | True | True on all complete rows |
| X7 | Beds: sum of trusts against the England row | Equal | Equal |
| X8 | RTT % within 18 weeks against the published series | Within 0.1 points | Within 0.1 points in all 9 quarters (table above) |
| X9 | Every fact row finds its date, trust, specialty and count type in the dimensions | 0 rows without a match | 0 in all five fact tables |

## Lessons

- A header check per file catches layout changes that a combined table hides.
- Total rows are not always labelled the same way, even within one collection.
- An encoding that looks right in one file can be wrong in another. Test every file.
- The same label can differ by an invisible character. Compare by months present, not by eye.
- A rule check (remaining = NCTR minus discharged) can prove that a negative value comes from the inputs, not from the calculation.
- A column that is always empty for one category (Total for the waiting list) is a design choice of the source, not a fault, but it decides which column every measure must use.
- Profiling checks each column once. Comparing each trust with its own median finds errors that pass every column check: a value can be valid, positive and below the total, and still be ten times too big.
- A zero is not always a zero. A whole row of zeros is a missing return.
- When attendances jump and admissions do not, suspect a counting change before a change in demand.
- A falling total can be a missing submitter, not a real fall. Check who reported before reading a trend.
- Check the key of every fact table, not only the ones that feel risky. A repeated row with the same value passes every value check.
- A replace step with a custom function removes the column type. Set the type again at the end of the query, or the columns load as text and every sum fails.
- A group of "reasons" can hide totals. Check that every row in a breakdown is a part, not the whole.
- A label is not a definition. Two series with different labels can be one series, and two with similar labels can be different populations. Test with the months where both exist and with the level at the join.
- Revised files will not match the first press notice. Compare to the revised series, or explain the gap.
- A file name must state its period without doubt. A financial-year quarter such as "2024 q4" reads as a calendar quarter, so every file is named by the last month it covers.
- For large sources, use one query that runs a cleaning function per file, and let Power BI Desktop run the long refresh. Run row-by-row checks on a sample that stands for the rest.
- When testing a change, refresh with type Full. An automatic refresh skips tables that already hold data, so the test proves nothing.
