# Hospital Operations and Performance Analytics: Scope Document

Status: version 1.1. Written before any data was profiled. Version 1.1 corrects the file counts for beds and RTT after download; no question, hypothesis or KPI was changed.

## 1. Problem statement

**Situation (role-play on real data).** I am an analyst in a regional NHS operations team in England. Acute hospitals report full beds, long A&E waits and growing waiting lists. Three leaders disagree about where the problem starts. The data is real and public (NHS England official statistics). The stakeholders and their views are a role-play, stated as such in the portfolio.

**Core question.** Where does patient flow through acute hospitals get stuck: at the front door (too many patients arriving), on the wards (not enough beds), or at the exit (patients who are ready to leave but cannot)? Which trusts and specialties are under the most pressure, and when?

**Decision it supports.** Where to put the next effort: front-door capacity (A&E), bed capacity, or discharge support with community and social care. And which trusts to start with.

**Done means** an interactive Power BI report and a short management memo that show:

- how A&E demand and emergency admissions changed from April 2024 to March 2026, and when they peak
- where and when patients wait longest in A&E for a bed
- how full general and acute beds are, by trust and quarter
- how many beds are held by patients who no longer need to be in hospital, and why they are delayed
- how planned-care waiting lists changed, by specialty
- three prioritised recommendations, with any estimated benefit labelled as a scenario

## 2. Data sources

| # | Dataset | Grain | Files for the period | Notes |
|---|---|---|---|---|
| D1 | A&E Attendances and Emergency Admissions | Trust and month | 24 monthly CSV files | About 200 providers a month, including non-acute sites |
| D2 | KH03 Bed Availability and Occupancy (overnight) | Trust, sector and quarter | 8 quarterly Excel files | Quarterly averages |
| D3 | Acute Discharge Situation Report | Trust and day; trust and month | 24 monthly CSV files | Acute trusts with a Type 1 A&E department; adults only |
| D4 | RTT Waiting Times, full CSV extract | Trust, commissioner, specialty, count type, month | 9 quarter-end files: March 2024 (opening list), then June, September, December and March to March 2026 | About 83 MB a month unzipped, so quarter ends only |

**Period.** 1 April 2024 to 31 March 2026: two NHS financial years (2024-25 and 2025-26) and two winters.

**Unit of analysis.** Acute trusts with a Type 1 A&E department, the population of D3. Other providers in D1 and D4 (urgent treatment centres, community and independent providers) are kept in a separate group or excluded, and the choice is logged.

**Join key.** The trust code (Org Code). Trust mergers inside the period need a mapping from old to new codes.

**Different grains.** D3 is daily, D1 and D4 are monthly, and D2 is quarterly. Cross-dataset comparisons are made at the quarter level, or at the month level with the quarter's bed figure.

**What was seen during dataset selection (before hypotheses).**
- File structures and row counts.
- National RTT totals from the September 2026 press notice: 7,074,324 incomplete pathways, 65.9% within 18 weeks.
- A published estimate of about 13,700 delayed patients a day in August 2026.
- On 1 September 2026, the national count of patients who no longer met the criteria to reside was 21,987.
- England general and acute occupancy for January to March 2026 (92.5%), seen while checking the bed file layout.

## 3. Stakeholders

### Chief Operating Officer

| | |
|---|---|
| **Role** | Runs urgent and emergency care operations for the region. Judged on A&E performance. |
| **Believes** | "A&E is overwhelmed because more and more patients arrive. We need more A&E capacity." (cause) |
| **Metric he trusts** | A&E attendances and 4-hour performance. |
| **What would change his mind** | Attendances flat while 12-hour waits for a bed rose, which would point to the wards, not the front door. |
| **What he needs from me** | A neutral view of demand, A&E waits and where admitted patients get stuck. |

### Director of Integrated Discharge

| | |
|---|---|
| **Role** | Leads discharge planning with community health and social care. |
| **Believes** | "A&E is blocked from the back. Beds are full of patients who are ready to leave but are waiting for care outside the hospital." (cause) |
| **Metric she trusts** | Patients who no longer meet the criteria to reside, and delayed bed days. |
| **What would change her mind** | Few beds held by delayed patients, no link between delays and A&E waits across trusts, or delays mainly caused by processes inside the hospital. |
| **What she needs from me** | How many beds delays take, the main delay reasons, and whether trusts with more delays also have more A&E waits. |

### Director of Planned Care

| | |
|---|---|
| **Role** | Responsible for elective (planned) treatment and waiting lists. |
| **Believes** | "Emergency pressure takes the beds we need for planned operations, so waiting lists grow." (cause) |
| **Metric he trusts** | Waiting list size and the share waiting within 18 weeks. |
| **What would change his mind** | Waiting lists shrinking in trusts with high emergency pressure, or admitted and non-admitted pathways moving the same way. |
| **What he needs from me** | Waiting list trends by specialty, and whether admitted pathways (which need a bed) do worse in trusts with full beds. |

The data can show links between these measures across trusts and over time. It cannot prove cause. Each finding says which it is.

## 4. Issue tree

Built the same way as Harborview: each claim becomes a neutral question, then the conditions that must hold, then key numbers broken into parts.

| Branch | Tests | Type of claim |
|---|---|---|
| 1. Front door | COO: more patients are arriving | What happened |
| 2. Waiting for a bed | All: where admitted patients get stuck | What happened, where, when |
| 3. Beds | All: beds are full | What happened, where |
| 4. Exit | Director of Integrated Discharge: delays block beds | What happened, and association |
| 5. Planned care | Director of Planned Care: emergency pressure grows waiting lists | What happened, and association |

### Branch 1: How did front-door demand change, and where?

```
1.1 How did A&E attendances change per month, by A&E type, 2024-25 against 2025-26?
1.2 What happened to each part of emergency admissions via A&E?
    Emergency admissions via A&E = Type 1 attendances times admission rate
    1.2.1 How did Type 1 attendances change?
    1.2.2 How did the share of Type 1 attendances admitted change?
1.3 Which months have the highest demand?                                   (when)
1.4 Which regions and trusts grew most?                                     (where)
```

| Question | Data | Likely visual |
|---|---|---|
| 1.1 | D1 | Line by month, two years side by side |
| 1.2 | D1 | Two lines: attendances and admission rate |
| 1.3 | D1 | Columns by calendar month |
| 1.4 | D1 | Table of change by region and trust |

### Branch 2: Where and when do patients wait longest in A&E?

```
2.1 How did 4-hour performance change per month, Type 1 and all types?
2.2 How many patients waited 12 hours or more from decision to admit, per month?
    12-hour waits per 1,000 emergency admissions via A&E (to compare trusts of different size)
2.3 Did 12-hour waits rise faster than attendances?             (front door or wards?)
2.4 Which trusts have the highest 12-hour wait rate, and is it the same trusts every month?
```

| Question | Data | Likely visual |
|---|---|---|
| 2.1 | D1 | Line by month |
| 2.2 | D1 | Columns by month; the rate in a separate line chart (one axis per chart) |
| 2.3 | D1 | Index lines (April 2024 = 100) for attendances and 12-hour waits |
| 2.4 | D1 | Trust table with monthly heat colouring |

### Branch 3: How full are the beds, and does it link to A&E waits?

```
3.1 How did general and acute bed occupancy change per quarter?
3.2 Which trusts run above 92% and above 95% occupancy?
3.3 Across trusts, is higher occupancy linked to a higher 12-hour wait rate?
    (quarterly, D2 against D1)
```

| Question | Data | Likely visual |
|---|---|---|
| 3.1 | D2 | Line by quarter; beds available in a separate column chart (one axis per chart) |
| 3.2 | D2 | Trust table by occupancy band |
| 3.3 | D1, D2 | Scatter of occupancy against 12-hour wait rate |

92% and 95% are analyst thresholds for the bands, set before looking at the data. They are not official targets.

### Branch 4: How many beds are held by patients who are ready to leave, and why?

```
4.1 How many patients a day no longer met the criteria to reside but stayed in hospital?
    Remaining = no longer meeting criteria minus discharged that day
4.2 What share of occupied general and acute beds does that represent, by trust?
4.3 How many delayed bed days per month, and what do they cost (as published)?
4.4 What are the main delay reasons: inside the hospital, or capacity outside it?
4.5 Do discharges drop at weekends?                                          (day of week)
4.6 Across trusts, is a higher delayed share of beds linked to higher occupancy
    and more 12-hour A&E waits?
```

| Question | Data | Likely visual |
|---|---|---|
| 4.1 | D3 | Line by day with a 7-day average |
| 4.2 | D2, D3 | Trust bar of delayed share of beds |
| 4.3 | D3 | Columns by month |
| 4.4 | D3 | Bar of delay reasons, grouped into the five published groups |
| 4.5 | D3 | Average discharges by day of week |
| 4.6 | D1, D2, D3 | Scatter, quarterly |

Watch-out: D3 counts adults only, while D2 general and acute beds include children. The share in 4.2 is labelled as approximate.

### Branch 5: How did planned-care waiting lists change, and is emergency pressure linked?

```
5.1 How did the waiting list (incomplete pathways) change, per quarter end, by specialty?
5.2 What happened to each part of the change in the waiting list?
    Change in waiting list is roughly new referrals minus completed pathways
    5.2.1 How did new referrals (new RTT periods) change?
    5.2.2 How did completed pathways change, admitted and non-admitted?
5.3 How did the share waiting within 18 weeks and the number waiting over 52 weeks change?
5.4 Which specialties have the longest waits?
5.5 Across trusts, do admitted pathways (patients needing a bed) wait longer
    where beds are fuller or 12-hour A&E waits are higher?
```

| Question | Data | Likely visual |
|---|---|---|
| 5.1 | D4 | Line by quarter end, specialty slicer |
| 5.2 | D4 | Columns: new referrals against completed pathways |
| 5.3 | D4 | Two lines |
| 5.4 | D4 | Bar of 18-week share by specialty |
| 5.5 | D2, D4 | Scatter of occupancy against admitted 18-week share |

The change in the waiting list is not exactly referrals minus completions, because lists are also validated and some pathways are removed. The gap is shown, not hidden.

## 5. Hypotheses

Written before looking at the values. Results were filled in after the analysis; the evidence is in `08_findings_log.md` and `09_analysis.md`.

| # | Hypothesis | How tested | What would prove it wrong | Prediction | Result |
|---|---|---|---|---|---|
| H1 | Type 1 attendances in 2025-26 were higher than in 2024-25 | KPI 1 | Change of 1% or less, or a fall | No prediction | Supported: up 2.2% (1.8% without RWD and RJL) |
| H2 | 12-hour waits from decision to admit rose faster than attendances | KPIs 1, 5 | 12-hour waits grew no faster than attendances | No prediction | Supported: up 7.3% against 2.2% |
| H3 | 12-hour waits peak in winter (December to February) | KPI 5 | Winter months not above the 12-month average | Expected | Supported |
| H4 | Trusts with higher bed occupancy have a higher 12-hour wait rate | KPIs 6, 8 | No clear positive link across trusts | Expected | Not supported across trusts (r 0.07) |
| H5 | Trusts with a larger delayed share of beds have higher occupancy and a higher 12-hour wait rate | KPIs 8, 6, 12 | No clear positive link | No prediction | Not supported |
| H6 | Discharges fall at weekends | KPI 14 | Weekend daily discharges within 10% of the weekday average | Expected | Supported: ratio 0.61 |
| H7 | Most delays are caused by capacity outside the hospital, not hospital processes | KPI 15 | Hospital-process reasons are the largest group | No prediction | Partly supported: capacity is the largest group (32.9%), not a majority |
| H8 | The waiting list grew between March 2024 and March 2026 | KPI 16 | List at March 2026 at or below March 2024 | No prediction | Rejected: down 6.8% |
| H9 | Admitted pathways wait longer than non-admitted pathways | KPI 17 | Similar 18-week shares | Expected | Supported: 48.0% against 67.5% |
| H10 | Trusts with fuller beds have a lower 18-week share for admitted pathways | KPIs 8, 17 | No link, or the opposite | No prediction | Not supported (r 0.02) |

H1 and H2 test the COO. H5 to H7 test the Director of Integrated Discharge. H8 to H10 test the Director of Planned Care. Several can be partly true at once.

## 6. KPI list

Short definitions only. Full definitions (formula, included and excluded, time rule, watch-outs) are in `05_kpi_definitions.md`.

| # | KPI | Definition | Source | Answers |
|---|---|---|---|---|
| 1 | A&E Attendances | Attendances, by A&E type (Type 1 is the main measure) | D1 | 1.1, 1.3, 1.4 |
| 2 | 4-Hour Performance % | Share of attendances completed within 4 hours | D1 | 2.1 |
| 3 | Emergency Admissions via A&E | Emergency admissions through A&E, by type | D1 | 1.2 |
| 4 | Type 1 Admission Rate | Emergency admissions via Type 1 A&E divided by Type 1 attendances | D1 | 1.2.2 |
| 5 | 12-Hour DTA Waits | Patients waiting 12 hours or more from decision to admit to admission | D1 | 2.2, 2.3 |
| 6 | 12-Hour DTA Wait Rate | KPI 5 per 1,000 emergency admissions via A&E | D1 | 2.4, 3.3 |
| 7 | G&A Beds Available | Average general and acute beds available overnight | D2 | 3.1 |
| 8 | G&A Bed Occupancy % | Occupied divided by available general and acute beds | D2 | 3.1 to 3.3 |
| 9 | Patients No Longer Meeting Criteria to Reside | Daily count (NCTR) | D3 | 4.1 |
| 10 | NCTR Discharged % | NCTR patients discharged that day divided by NCTR patients | D3 | 4.1 |
| 11 | Delayed Patients | Daily patients remaining in hospital who no longer meet the criteria to reside | D3 | 4.1, 4.2 |
| 12 | Delayed Share of Beds | Average delayed patients divided by average occupied G&A beds (approximate: adults against all ages) | D2, D3 | 4.2, 4.6 |
| 13 | Delayed Bed Days | Monthly total, with the published cost shown as an estimate | D3 | 4.3 |
| 14 | Weekend Discharge Ratio | Average daily discharges on Saturday and Sunday divided by the weekday average | D3 | 4.5 |
| 15 | Delay Reason Share | Share of delayed patients by reason group | D3 | 4.4 |
| 16 | RTT Waiting List | Incomplete pathways at the quarter end | D4 | 5.1 |
| 17 | RTT 18-Week Share | Incomplete pathways waiting 18 weeks or less divided by all with a known start date | D4 | 5.3 to 5.5 |
| 18 | 52-Week Waits | Incomplete pathways waiting over 52 weeks | D4 | 5.3 |
| 19 | New RTT Periods | New referrals starting a pathway in the month | D4 | 5.2.1 |
| 20 | Completed Pathways | Admitted and non-admitted clock stops in the month | D4 | 5.2.2 |

Distinctions to keep:
- Attendances are not unique patients.
- Attendances are not admissions.
- Beds available are not beds occupied.
- Delayed patients are counted per day, while delayed bed days are counted per month.
- RTT waits are weeks on a list. A&E waits are hours in a department.

## 7. Assumptions and questions log

| # | Question | Who I would ask | Assumption for now | Impact if wrong |
|---|---|---|---|---|
| 1 | Which providers count as acute trusts? | Data owner | The providers in D3, matched by Org Code to D1, D2 and D4 | Medium |
| 2 | Trust mergers inside the period | Data owner | Map old codes to the current code and report the merged trust for the whole period | High if missed |
| 3 | 4-hour performance: include booked appointments? | Data owner | Follow the published all-types definition, and show Type 1 without booked appointments as well | Medium |
| 4 | D2 beds include children, D3 is adults only | Data owner | Label KPI 12 as approximate; use it to rank trusts, not as an exact share | Medium |
| 5 | Quarterly beds against monthly A&E | Analyst choice | Compare at quarter level | Low |
| 6 | RTT quarter ends only | Analyst choice | 9 files: March 2024 as the opening list, then each quarter end to March 2026; monthly flow KPIs (19, 20) use the same months | Low: misses changes inside the quarter |
| 7 | Patients with an unknown clock start date | Data owner | Excluded from the 18-week share, shown as a separate count | Low |
| 8 | Is the published delayed bed day cost a real cost? | Finance | Treat it as a published estimate and label it so | Medium |
| 9 | Licence for each collection | Read each page | Open Government Licence, confirmed per collection before publishing | High if wrong |

## 8. Scope and deliverables

### In scope

| Area | Scope |
|---|---|
| Geography | England, acute trusts with a Type 1 A&E department, by region and trust |
| Period | April 2024 to March 2026 |
| Front door | A&E attendances, 4-hour performance, emergency admissions, waits from decision to admit |
| Beds | General and acute beds available and occupied, quarterly |
| Exit | Delayed discharges, daily; delay reasons and delayed bed days, monthly |
| Planned care | Waiting list, waits by week band, new referrals and completions, by specialty, at quarter ends |
| Questions | Branches 1 to 5 |

### Out of scope

| Item | Why |
|---|---|
| Patient-level analysis and length of stay per patient | Not in public NHS data |
| Hour-of-day patterns | Not in the data |
| Mortality and quality of care | Not an operations question; Project 2 territory |
| Cancer, diagnostic and ambulance waits | Separate collections; possible extension |
| Mental health, community and independent providers | Outside the acute trust population |
| Wales, Scotland and Northern Ireland | Different data systems |
| Forecasting | Trends are shown, not forecast |
| Staffing | Not in these collections |

### Limitations

- All data is aggregated. Links between trusts are associations, not proof of cause.
- The datasets have different grains (daily, monthly, quarterly).
- Bed data covers all ages, discharge data adults only.
- Reporting rules and file formats changed over time; each change is logged.
- Trust names are real. Comparisons use rates, not raw counts, and titles describe patterns, not blame.

### Deliverables

| # | Deliverable | Where |
|---|---|---|
| 1 | Dataset selection and this scope document | `02_documentation` |
| 2 | Data-quality log | `02_documentation` |
| 3 | KPI definitions | `02_documentation` |
| 4 | Data model document | `02_documentation` |
| 5 | Findings log and analysis | `02_documentation` |
| 6 | Power BI report (.pbix and .pbit) | `03_powerbi` |
| 7 | Management memo PDF, report PDF, screenshots | `04_outputs` |
| 8 | README, and a data README with download steps | Repository root and `01_data` |

### Planned report pages (final titles depend on findings)

1. Overview: the flow from front door to exit on one page, with headline numbers
2. Front Door: demand and A&E waits (Branches 1 and 2)
3. Beds: occupancy and its link to 12-hour waits (Branch 3)
4. Exit: delayed discharges, reasons and weekday pattern (Branch 4)
5. Planned Care: waiting lists by specialty (Branch 5)
6. Data Checks: reconciliation measures that return zero, and known limitations
