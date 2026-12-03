# Hospital Operations and Performance Analytics: KPI Definitions

Status: version 1.1, updated after the DAX measure tests and the second data quality pass (B8 to B10). Changes from version 1.0 are listed in section 9. This document turns the 20 KPIs listed in the scope document (section 6) into exact definitions that the DAX measures must follow. Each definition was checked against the cleaned fact tables, and where NHS England or another public body publishes the same figure, against that figure. Changes to the scope's short definitions are listed in section 7.

## 1. How to read this document

Each KPI has one card with these fields:

| Field | Meaning |
|---|---|
| Question | The issue tree question it answers (scope section 4) |
| Definition | What the number means in plain English |
| Formula | The calculation, using the fact table columns |
| Population | Which trusts are counted (section 3) |
| Aggregation | How the number behaves when trusts or periods are combined (section 2) |
| Time rule | Which date the number belongs to, and the lowest valid period |
| Direction | Whether higher or lower is better, or neither |
| Reference | Official standard or target, if one exists, with its source |
| Watch-outs | Ways the number can mislead, and the data quality log IDs behind them |
| Reference value | A number computed from the cleaned data, used to test the DAX measure. A second figure is given where a published one exists |

Reference values are test numbers, not findings. They are interpreted against the hypotheses in `08_findings_log.md`.

## 2. Aggregation rules

The four sources have different grains, so every KPI is given one of four aggregation types. A measure that adds a number that should be averaged gives a wrong total, even when every row is right.

| Type | Across trusts | Across time | Examples |
|---|---|---|---|
| Flow | Sum | Sum | Attendances, admissions, 12-hour waits, discharges |
| Daily stock | Sum | Average of daily totals | Patients no longer meeting the criteria to reside, delayed patients |
| Period average | Sum | Average of periods | Beds available and occupied (KH03 values are already quarterly averages of daily counts); delay reasons (monthly averages of a weekly snapshot) |
| Snapshot | Sum | Value at the last date in the period | RTT waiting list, waits by band |
| Ratio | Numerator and denominator summed first, then divided | Same | 4-hour %, occupancy %, 18-week share |

Two rules follow for every ratio:

1. A ratio is always the sum of the numerator divided by the sum of the denominator. It is never an average of trust percentages, which would give a small trust the same weight as a large one.
2. Numerator and denominator come from the same rows. A trust or day that is missing from one is removed from both.

RTT flows are a special case. Completed pathways (Part_1A, Part_1B) and new periods (Part_3) are counts for one month, and the model holds only the 9 quarter-end months. They are shown per month and never added across months, because the sum of 9 sample months is not a total for any period.

## 3. Populations

| # | Population | Definition | Used for |
|---|---|---|---|
| P1 | Acute trusts | The 118 trust codes (after merger mapping, A5) in `fact_discharge_daily`. The discharge collection covers acute trusts with a Type 1 A&E department, which is the unit of analysis in the scope | Every trust-level comparison, ranking and scatter |
| P2 | Stable reporters | Trusts in P1 with data in every period of the source used: A&E 118, beds 114 (RGP, RNA, RTX, RWH sent no real return in Q4 2025-26, B9), discharge 114 (RA2, RJN, RKB, RPA miss whole months), RTT 117 (RHQ, R5). Flags `Stable A&E`, `Stable Beds`, `Stable Discharge`, `Stable RTT` on `dim_trust` | National trends over time, so a change in who reports is not read as a change in activity |
| P3 | All providers as published | Every provider in the cleaned file, acute or not | Reconciliation with published England totals on the Data Checks page only |

P1 is the flag `Is Acute Trust` on `dim_trust`. Cross-checks X1 to X3 found all 118 acute trusts in A&E, beds and RTT. Reference values for A&E, beds and RTT use P3, because that is what the published figures cover.

## 4. Time rules

- Financial year runs April to March. "2024-25" is April 2024 to March 2025.
- Quarter means financial quarter, matching KH03. Q4 2025-26 is January to March 2026.
- Year-on-year comparisons use full financial years only.
- Month-on-month and month-on-year comparisons of flows use a daily average (count divided by days in the month), because months differ in length. NHS England does the same: its A&E commentary adjusts all growth rates for calendar days.
- Comparisons across sources are made at quarter level. A&E and discharge figures are rolled up to the quarter; beds are already quarterly. RTT uses the quarter-end month.
- Each fact table joins the date table on its own date column: A&E `Month` (first day of the month), beds `Quarter End`, discharge `Date`, discharge detail `Date` (first day of the month for monthly metrics, the snapshot day for weekly ones), RTT `Period End`.

## 5. KPI cards

### Front door (Branches 1 and 2)

#### KPI 1: A&E Attendances

| Field | |
|---|---|
| Question | 1.1, 1.2.1, 1.3, 1.4 |
| Definition | Attendances at A&E, including booked appointments. Type 1 (major emergency departments) is the main measure; Type 2 and other departments are shown for context |
| Formula | All types: sum of `Type 1 Attendances`, `Type 2 Attendances`, `Other Dept Attendances` and the three `Booked` columns. Type 1: `Type 1 Attendances` plus `Type 1 Booked Attendances`. Per day: attendances divided by days in the period |
| Population | P1 for trust views, P3 for England |
| Aggregation | Flow |
| Time rule | `fact_ae_monthly[Month]`. Lowest period: month |
| Direction | Neither: demand, not performance |
| Reference | None |
| Watch-outs | Attendances are not patients: one person can attend several times. Urgent treatment centres and walk-in centres are in the other department types (A6). Compare months with the per-day figure |
| Reference value | 2025-26, all types: 27,976,025. National Audit Office: 28 million attendances in 2025-26 |

#### KPI 2: 4-Hour Performance %

| Field | |
|---|---|
| Question | 2.1 |
| Definition | Share of A&E attendances admitted, transferred or discharged within 4 hours of arrival |
| Formula | 1 minus (attendances over 4 hours divided by attendances). All types: the six `Over 4 Hours` columns against the six attendance columns of KPI 1. Type 1: Type 1 and Type 1 booked columns only |
| Population | P1 for trust views, P3 for England |
| Aggregation | Ratio |
| Time rule | `Month`. Lowest period: month |
| Direction | Higher is better |
| Reference | Constitutional standard 95%. Operational target for March 2026: at least 78% of patients admitted, transferred or discharged within 4 hours (2025/26 planning guidance and urgent and emergency care plan) |
| Watch-outs | The published all-types figure includes booked appointments: without them the 2025-26 result is 74.4% against 74.9% with them. Type 1 is lower than all types because Type 3 sites see minor cases (assumption 3) |
| Reference value | 2025-26, all types including booked: 74.9%. National Audit Office: 74.9% for 2025-26. Exact match |

#### KPI 3: Emergency Admissions via A&E

| Field | |
|---|---|
| Question | 1.2 |
| Definition | Emergency admissions to hospital that came through A&E |
| Formula | Sum of `Type 1 Emergency Admissions`, `Type 2 Emergency Admissions`, `Other Dept Emergency Admissions`. `Other Emergency Admissions` (not via A&E) is a separate supporting measure |
| Population | P1, P3 for England |
| Aggregation | Flow |
| Time rule | `Month`. Lowest period: month |
| Direction | Neither |
| Reference | None |
| Watch-outs | Admissions are not attendances. An admitted patient can also be one of the 12-hour waits of KPI 5 |
| Reference value | Type 1 only, 2025-26: 4,741,001 |

#### KPI 4: Type 1 Admission Rate

| Field | |
|---|---|
| Question | 1.2.2 |
| Definition | Share of Type 1 attendances that end in an emergency admission |
| Formula | `Type 1 Emergency Admissions` divided by Type 1 attendances (KPI 1, Type 1, including booked) |
| Population | P1 |
| Aggregation | Ratio |
| Time rule | `Month` |
| Direction | Neither: a change shows case mix or admission thresholds, not good or bad performance |
| Reference | None |
| Watch-outs | Used to split the change in admissions into a volume part (KPI 1) and a rate part (scope 1.2) |
| Reference value | 2025-26: 27.7% (Type 1 including booked, as in the formula). Version 1.0 gave 28.3%, which was computed without booked attendances in the denominator. The measure follows the formula |

#### KPI 5: 12-Hour DTA Waits

| Field | |
|---|---|
| Question | 2.2, 2.3 |
| Definition | Patients who waited 12 hours or more in A&E between the decision to admit and admission to a bed |
| Formula | Sum of `DTA Waits 12 Plus Hours` |
| Population | P1, P3 for England |
| Aggregation | Flow |
| Time rule | `Month` |
| Direction | Lower is better |
| Reference | No numeric national target for this measure. The urgent and emergency care plan 2025/26 aims to reduce waits over 12 hours |
| Watch-outs | This is 12 hours from decision to admit, not 12 hours from arrival. The two are often confused in the news. NHS England's "12 hours from arrival" measure comes from a different data set and is not in this model |
| Reference value | March 2026: 46,665. RCEM, from NHS England data: 46,665. Exact match. 24-month total: 1,103,408 |

#### KPI 6: 12-Hour DTA Wait Rate

| Field | |
|---|---|
| Question | 2.4, 3.3 |
| Definition | 12-hour waits from decision to admit for every 1,000 emergency admissions via A&E, so trusts of different sizes can be compared |
| Formula | 1,000 multiplied by KPI 5, divided by KPI 3 |
| Population | P1 |
| Aggregation | Ratio |
| Time rule | `Month`, or quarter for the scatter against occupancy |
| Direction | Lower is better |
| Reference | None |
| Watch-outs | A trust with few admissions can have a large rate from a few waits. Trust rankings show the counts next to the rate |
| Reference value | 2025-26: 118.5 per 1,000 |

### Beds (Branch 3)

#### KPI 7: G&A Beds Available

| Field | |
|---|---|
| Question | 3.1 |
| Definition | Average number of general and acute beds open overnight in the quarter |
| Formula | Sum of `Available G&A` |
| Population | P1, P3 for England |
| Aggregation | Period average: sum across trusts, average across quarters |
| Time rule | `fact_beds_quarterly[Quarter End]`. Lowest period: quarter |
| Direction | Neither |
| Reference | None |
| Watch-outs | A quarter's value is already an average of daily counts, so two quarters are averaged, never added. Includes children's beds (assumption 4). Missing returns are null, not 0 (B9). Two entry errors are null (B8). Three partial returns are kept and flagged (B10), so totals for Q2 and Q3 2024-25 are low; compare Q4 with Q4 |
| Reference value | 2025-26 average: 103,407 available. Q4 2025-26 occupied G&A beds: 94,734.9 (supports KPI 8 and KPI 12) |

#### KPI 8: G&A Bed Occupancy %

| Field | |
|---|---|
| Question | 3.1, 3.2, 3.3 |
| Definition | Share of available general and acute beds that were occupied overnight |
| Formula | Sum of `Occupied G&A` divided by sum of `Available G&A`, on rows where both are present (B8) |
| Population | P1, P3 for England |
| Aggregation | Ratio |
| Time rule | `Quarter End` |
| Direction | Lower is better, within limits: an empty bed has a cost too |
| Reference | No national target for 2024-25 or 2025-26. RCEM considers 85% supports patient safety. This project's bands of 92% and 95% are analyst thresholds set before the data was seen (scope Branch 3). The 92% level comes from the 2023/24 planning guidance, which asked trusts to reduce adult G&A occupancy to 92% or below; the report labels it a reference level, not a current target |
| Watch-outs | Never use the published % columns (B5). Trusts with very few G&A beds can show extreme rates (1.8% to 100%) |
| Reference value | 2025-26: 91.6%. National Audit Office: 92% average in 2025-26. Q4 2025-26: 92.6% |

### Exit (Branch 4)

#### KPI 9: Patients No Longer Meeting Criteria to Reside

| Field | |
|---|---|
| Question | 4.1 |
| Definition | Patients in an acute bed who have been assessed as no longer needing to be in hospital (NCTR), counted each day |
| Formula | Sum of `NCTR`, then averaged over days in the period. National average uses the per-trust method of KPI 11 |
| Population | P1, P2 for trends |
| Aggregation | Daily stock |
| Time rule | `fact_discharge_daily[Date]`. Lowest period: day |
| Direction | Lower is better |
| Reference | None |
| Watch-outs | Adults with a stay of one night or more only (the collection excludes under-18s). Days flagged "Missing submission (D9)" are null and never counted as 0. Four extreme values are set to null (D11) |
| Reference value | March 2026, per-trust method (the measure): 23,026 a day. Simple average of daily totals: 22,937 |

#### KPI 10: NCTR Discharged %

| Field | |
|---|---|
| Question | 4.1 |
| Definition | Share of patients no longer meeting the criteria to reside who were discharged that day |
| Formula | Sum of `Discharged` divided by sum of `NCTR`, on trust-days where both are present |
| Population | P1 |
| Aggregation | Ratio |
| Time rule | `Date` |
| Direction | Higher is better |
| Reference | None |
| Watch-outs | The 51 negative remaining days (D10) mean more discharges than NCTR patients that day. They are kept, so a single trust-day can exceed 100% |
| Reference value | March 2026: 40.9% |

#### KPI 11: Delayed Patients

| Field | |
|---|---|
| Question | 4.1, 4.2 |
| Definition | Patients who no longer meet the criteria to reside and were still in hospital at the end of the day |
| Formula | Per trust: average of `Remaining` over the days that trust reported in the period. National or regional: sum of those trust averages. Negative values count as 0 in this KPI only (D10) |
| Population | P1, P2 for trends |
| Aggregation | Daily stock |
| Time rule | `Date` |
| Direction | Lower is better |
| Reference | None |
| Watch-outs | Why the per-trust method: a simple average of daily national totals falls whenever a trust misses a day. In March 2026, 26 trust-days were missing at about 116 delayed patients per trust-day, which lowers the simple average by about 97 a day. The per-trust method fills each missing day with that trust's own average for the period |
| Reference value | March 2026, per-trust method (the measure): 13,600 a day. Simple average: 13,554. Published daily average in the discharge detail file for March 2026: 13,749 |

#### KPI 12: Delayed Share of Beds

| Field | |
|---|---|
| Question | 4.2, 4.6 |
| Definition | Delayed patients as an approximate share of occupied general and acute beds |
| Formula | KPI 11 for the quarter divided by sum of `Occupied G&A` for the same quarter and trusts |
| Population | P1, trusts present in both sources for that quarter |
| Aggregation | Ratio |
| Time rule | Quarter. Lowest period: quarter |
| Direction | Lower is better |
| Reference | None |
| Watch-outs | Approximate: delayed patients are adults only, while G&A beds include children (assumption 4), and a delayed patient may occupy a bed type outside G&A. Used to rank trusts, not as an exact share. Always labelled "approximate" |
| Reference value | Q4 2025-26, the measure (per-trust delayed patients, trusts with both values): 14.8%. Simple method in version 1.0: 14.5% |

#### KPI 13: Delayed Bed Days

| Field | |
|---|---|
| Question | 4.3 |
| Definition | Bed days used in the month by patients who no longer met the criteria to reside, with NHS England's published cost estimate |
| Formula | `Value` where `Metric` is "Total number of delayed bed days in the month". Cost: "Total cost of delayed bed days in the month". Both are in the "Delay reason LOS 7+ Costs" group and labelled "Group total, not a reason" (D13) |
| Population | P1 |
| Aggregation | Flow |
| Time rule | `fact_discharge_detail[Date]` (first day of the month). August 2025 to March 2026 only (D5) |
| Direction | Lower is better |
| Reference | None |
| Watch-outs | Only 8 months exist, so no year-on-year comparison is possible. The cost is a published estimate, not money spent (assumption 8); it is always labelled "estimated cost". The weekly "additional bed days" snapshot covers all 24 months but measures accumulated delay of patients still in hospital, not bed days in the month, so it is a separate supporting measure, not a substitute |
| Reference value | March 2026: 426,211 delayed bed days, estimated cost £239.5 million. August 2025 to March 2026: 3,245,135 bed days, £1.82 billion |

#### KPI 14: Weekend Discharge Ratio

| Field | |
|---|---|
| Question | 4.5 |
| Definition | Average daily discharges on Saturdays and Sundays as a share of the average on working weekdays |
| Formula | Average of daily total `Discharged` on Saturday and Sunday, divided by the average on Monday to Friday excluding bank holidays in England |
| Population | P1 |
| Aggregation | Ratio of two daily averages |
| Time rule | `Date`. Needs at least a full month; reported by quarter and year |
| Direction | Higher is better (closer to 1 means discharges continue at weekends) |
| Reference | None. Hypothesis H6 uses a 10% band set in the scope |
| Watch-outs | Bank holidays are excluded from the weekday base and can be shown as a third group. Bank holidays come from `01_data/reference/ref_bank_holidays.csv` through `dim_date[Day Type]`. Missing trust-days lower both averages, so the ratio uses P2 trusts |
| Reference value | 2025-26, P2 discharge trusts (the measure): 0.614. All P1 trusts: 6,801 a day at weekends against 11,065 on working weekdays, 0.61 |

#### KPI 15: Delay Reason Share

| Field | |
|---|---|
| Question | 4.4 |
| Definition | Share of delayed patients by the five published reason groups: capacity, interface process, hospital process, care transfer hub process and wellbeing concerns |
| Formula | Within one series and one month: sum of `Value` for the reason group divided by sum of `Value` for all five groups. Rows labelled "Group total, not a reason" are always excluded (D13) |
| Population | P1 |
| Aggregation | Ratio. Values are monthly averages of a weekly snapshot, so months are averaged, never added |
| Time rule | `fact_discharge_detail[Date]` |
| Direction | Neither: the mix shows where to act |
| Reference | None |
| Watch-outs | Only one series may be used in a visual, chosen by the `Delay Series` column (D14). The main series is LOS 14+, June 2024 to March 2026, built from "Delay reason" (June 2024 to July 2025) and "Delay reason LOS 14+" (August 2025 onwards); see D14 for the evidence and the remaining assumption. The LOS 7+ series runs April 2025 to March 2026 with June 2025 missing, and is a secondary view |
| Reference value | March 2026, LOS 14+: 9,326 delayed patients on an average snapshot day. Capacity 32.0%, interface process 31.5%, hospital process 18.4%, care transfer hub process 12.2%, wellbeing concerns 5.9% |

### Planned care (Branch 5)

#### KPI 16: RTT Waiting List

| Field | |
|---|---|
| Question | 5.1 |
| Definition | Pathways where the patient was still waiting to start consultant-led treatment at the end of the month |
| Formula | Sum of `Pathways` where `Part Type` = "Part_2" |
| Population | P2 for trends (fixed trust set, R5), P3 for reconciliation |
| Aggregation | Snapshot |
| Time rule | `fact_rtt_quarterly[Period End]`. Lowest period: quarter end |
| Direction | Lower is better |
| Reference | None for the size of the list |
| Watch-outs | Pathways, not patients: one patient can be on several pathways. Specialty rows add up to the total (R4), so never add the C_999 total. A fall in the all-provider total from September 2025 is partly RHQ not submitting (R5) |
| Reference value | P3, March 2024 to March 2026: 7,568,737; 7,651,959; 7,603,031; 7,494,301; 7,449,470; 7,400,275; 7,329,574; 7,231,880; 7,045,510. Equal to the England totals in the data quality log. P2 (117 stable acute trusts): March 2024 6,795,695; March 2026 6,331,403; all 9 values in `06_data_model.md` |

#### KPI 17: RTT 18-Week Share

| Field | |
|---|---|
| Question | 5.3, 5.4, 5.5 |
| Definition | Share of waiting list pathways where the patient had waited 18 weeks or less |
| Formula | Sum of `Within 18 Weeks` divided by sum of `Pathways`, for `Part Type` = "Part_2". Admitted view (patients waiting with a decision to admit): same formula for "Part_2A". Non-admitted view: Part_2 minus Part_2A, for both numerator and denominator |
| Population | P2 for trends, P1 for trust views |
| Aggregation | Ratio |
| Time rule | `Period End` |
| Direction | Higher is better |
| Reference | Constitutional standard 92%. Interim target of 65% by March 2026, and every trust to improve by at least 5 percentage points (2025/26 planning guidance) |
| Watch-outs | The waiting list has no unknown clock start values (R1), so the denominator is the same as "all with a known start date" in the scope. NHS England's national percentage adds estimates for missing trusts; this model does not, so quarters without RHQ are up to 0.1 points lower (X8) |
| Reference value | March 2026, all types: 65.2%. NHS England: 65.3%. Admitted (Part_2A), March 2026: 50.3% |

#### KPI 18: 52-Week Waits

| Field | |
|---|---|
| Question | 5.3 |
| Definition | Waiting list pathways where the patient had waited more than 52 weeks, also shown as a share of the list |
| Formula | Sum of `Over 52 Weeks` for Part_2. Share: that sum divided by KPI 16 |
| Population | P2 for trends, P1 for trust views |
| Aggregation | Snapshot (count); ratio (share) |
| Time rule | `Period End` |
| Direction | Lower is better |
| Reference | Less than 1% of the waiting list waiting over 52 weeks by March 2026 (2025/26 planning guidance) |
| Watch-outs | Revised files give slightly higher counts than first publication (X4) |
| Reference value | March 2026: 95,824, which is 1.36% of the list. First publication, including estimates: 94,406 |

#### KPI 19: New RTT Periods

| Field | |
|---|---|
| Question | 5.2.1 |
| Definition | New referrals that started an RTT pathway (clock starts) in the month |
| Formula | Sum of `Pathways` for `Part Type` = "Part_3" |
| Population | P2 for trends |
| Aggregation | Flow, but only for the quarter-end month (section 2) |
| Time rule | `Period End`. Shown per month; never added across months |
| Direction | Neither: demand |
| Reference | None |
| Watch-outs | Part_3 has no week breakdown (R2). One month per quarter is a sample, not a quarterly total |
| Reference value | March 2026: 1,932,318. First publication, excluding estimates: 1,925,831 (difference 0.3%, revisions) |

#### KPI 20: Completed Pathways

| Field | |
|---|---|
| Question | 5.2.2, H9 |
| Definition | Pathways where treatment started (clock stopped) in the month, split into admitted (needing a bed) and non-admitted |
| Formula | Admitted: sum of `Pathways` for "Part_1A". Non-admitted: sum of `Pathways` for "Part_1B". `Pathways` is Total All, which includes the few completed pathways with an unknown clock start (R3) |
| Population | P2 for trends |
| Aggregation | Flow, quarter-end month only |
| Time rule | `Period End`. Shown per month; never added across months |
| Direction | Higher is better (more patients treated) |
| Reference | None |
| Watch-outs | The change in the waiting list is not exactly new periods minus completed pathways, because lists are also validated (scope 5.2). The gap is shown, not hidden |
| Reference value | March 2026: admitted 320,541, non-admitted 1,375,272. First publication, excluding estimates: 319,211 and 1,370,774 |

## 6. Supporting measures

These are not KPIs, but the report needs them to show context and data coverage.

| Measure | Definition | Used on |
|---|---|---|
| Reporting Trusts | Count of P1 trusts with data in the period, per source | Data Checks, every trend |
| Missing Trust-Days % | Trust-days flagged "Missing submission (D9)" divided by all trust-days | Data Checks, Exit |
| Accumulated Delay Days | Weekly snapshot of additional days patients have stayed since no longer meeting the criteria to reside (7+, 14+, 21+ days), averaged across weeks | Exit (24-month context for KPI 13) |
| Other Emergency Admissions | Emergency admissions not via A&E | Front Door |
| Waiting List Change | KPI 16 at the quarter end minus KPI 16 at the previous quarter end | Planned Care |
| England Check values | Published totals entered as constants, with the difference to the model | Data Checks |

## 7. Changes from the scope's short definitions

| KPI | Scope version 1.1 | Now | Why |
|---|---|---|---|
| 1, 2 | Attendances, by type | All types include booked appointments | The published 4-hour figure does; without them the result does not match (74.4% against 74.9%) |
| 11 | Daily delayed patients | Per-trust average over reported days, summed across trusts | Missing trust-days lower a simple average (26 in March 2026) |
| 13 | Monthly total, cost as estimate | Same, restricted to August 2025 onwards | The metric starts in August 2025 (D5) |
| 14 | Weekend against weekday average | Weekday base excludes bank holidays | A bank holiday behaves like a weekend day and would lower the weekday base |
| 15 | Share by reason group | One series at a time; LOS 14+ joined across a label change; group totals excluded | Series coverage and population (D13, D14) |
| 17 | Waiting 18 weeks or less over all with a known start | Same; admitted view defined as Part_2A | Needed for H9 and H10 |
| 18 | Count over 52 weeks | Count and share of the list | The national target is a share |
| 19, 20 | Count in the month | Count in the quarter-end month, never added across months | Only 9 months are in the model |

No KPI was dropped and none was added. All 10 hypotheses can still be tested as written.

## 8. Plan for the DAX measures (done)

The plan below was followed. The measures, their tests and results are in `07_dax_measures.md`.

- All measures live in one table, `_Measures`, with display folders: `1 Front Door`, `2 Beds`, `3 Exit`, `4 Planned Care`, `5 Data Checks`, `6 Labels`.
- Each measure is named exactly as its KPI in this document, for example `4-Hour Performance %`, and carries its definition as the measure description.
- Base measures (sums) are built first. Ratios reuse them, so every number is calculated in one place only.
- Each measure is tested against its reference value above before it is used in a visual.
- Measure formats: counts `#,0`; shares `0.0%`; rates per 1,000 `0.0`; cost `£#,0,,"m"` with the label "estimated".
- Filters on a table variable are lost when a total is recalculated per group. Filter conditions go inside `CALCULATE`. This error was made and caught while computing the KPI 15 reference value.

## 9. Changes from version 1.0

| KPI | Change | Why |
|---|---|---|
| 4 | Reference value 28.3% corrected to 27.7% | The old value left booked attendances out of the denominator, which the formula includes |
| 7, 8 | Bed rows with missing returns or entry errors are null; occupancy uses rows with both values | B8, B9 found in the second data quality pass |
| 8 | Q4 2025-26 reference value 92.5% to 92.6% | RNU occupied entry error set to null (B8) |
| 9, 11, 12, 14 | Reference values now come from the measure method, with the simple values kept for comparison | The per-trust method was built and tested with the DAX measures |
| P2 beds | 118 to 114 trusts | Four acute trusts sent an all-zero return in Q4 2025-26 (B9) |

## Sources

- National Audit Office, Managing the flow of patients through hospital from A&E: https://www.nao.org.uk/wp-content/uploads/2026/09/Managing-the-flow-of-patients-through-hospital-from-AE.pdf
- RCEM, March 2026 performance statement: https://rcem.ac.uk/?p=40843
- NHS England, 2023/24 priorities and operational planning guidance (92% adult G&A occupancy): https://www.england.nhs.uk/publication/2023-24-priorities-and-operational-planning-guidance/
- NHS England, urgent and emergency care plan 2025/26: https://www.england.nhs.uk/long-read/urgent-and-emergency-care-plan-2025-26/
- NHS England, 2025/26 operating plan position: https://www.england.nhs.uk/long-read/2025-26-operating-plan-position/
- BMA, NHS backlog data analysis (52-week target): https://www.bma.org.uk/advice-and-support/nhs-delivery-and-workforce/pressures/nhs-backlog-data-analysis
- NHS England, RTT statistical press notice March 2026: https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/05/Mar26-RTT-statistical-press-notice-PDF-545K-Dc1i9U.pdf
- NHS England, acute discharge situation report technical specification: https://www.england.nhs.uk/long-read/acute-discharge-situation-report-technical-specification/
- NHS England, acute discharge situation report page: https://www.england.nhs.uk/statistics/statistical-work-areas/discharge-delays/acute-discharge-situation-report/
- NHS England, A&E statistical commentary May 2026 (calendar-day adjustment): https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/06/Statistical-commentary-May-2026-sDl1e.pdf
