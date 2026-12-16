# Hospital Operations and Performance Analytics: DAX Measures

Status: version 2.1, updated after the design review (new folder `8 SPC` and the `Colour …` measures; tests in section 4). This document lists every measure in the model, the DAX patterns behind them, and the test each one passed before it was used in a visual. The rules they follow are in `05_kpi_definitions.md`.

## 1. Conventions

| Rule | How it is applied |
|---|---|
| One home for measures | All 104 measures live in the table `_Measures`. Its only column is hidden, so the table shows as a measure table |
| Folders | `1 Front Door`, `2 Beds`, `3 Exit`, `4 Planned Care`, `5 Data Checks`, `6 Labels`, `7 Titles` (hidden), `8 SPC` |
| Names | Each KPI measure has the exact KPI name from `05_kpi_definitions.md`. Units go in the name: `%`, `per Day`, `Rate` |
| Descriptions | Every measure has a description. KPI measures start with their KPI number, so a report user can hover and read the rule; label and title measures say where they are used |
| Formats | Counts `#,0`; shares `0.0%` (52-week share `0.00%`); rates per 1,000 `0.0`; ratio `0.00`; cost `£#,0.0,,"m"` |
| Base measures first | Sums are written once. Ratios, rates and labels reuse them |
| Helpers hidden | `A&E Days With Data`, `RTT Latest Period End` and the 28 title measures are hidden. They are building blocks or report text, not numbers to show |
| No implicit measures | `discourageImplicitMeasures` is on, so a column can never be summed by dragging it into a visual |
| Comments | A comment sits above any line whose reason is not obvious, with the data quality log ID |

## 2. Measure list

### 1 Front Door

| Measure | KPI | Pattern | What it returns |
|---|---|---|---|
| A&E Attendances | 1 | Flow | Sum of the six attendance columns, all types, including booked |
| Type 1 Attendances | 1 | Flow | Type 1 plus Type 1 booked |
| A&E Days With Data (hidden) | | Helper | Calendar days in the months that have A&E rows |
| Type 1 Attendances per Day | 1 | Flow per day | Type 1 attendances divided by days with data |
| Attendances Over 4 Hours | | Flow | Sum of the six over 4 hours columns |
| 4-Hour Performance % | 2 | Ratio | 1 minus over 4 hours divided by attendances, blank when there are no attendances |
| Type 1 Over 4 Hours | | Flow | Type 1 plus Type 1 booked over 4 hours |
| Type 1 4-Hour Performance % | 2 | Ratio | Type 1 view |
| Emergency Admissions via A&E | 3 | Flow | Sum of the three emergency admission columns |
| Type 1 Emergency Admissions | 3 | Flow | Type 1 only |
| Type 1 Admission Rate | 4 | Ratio | Type 1 emergency admissions divided by Type 1 attendances |
| Other Emergency Admissions | | Flow | Emergency admissions not via A&E |
| 12-Hour DTA Waits | 5 | Flow | Waits of 12 hours or more from decision to admit |
| 12-Hour DTA Waits per Day | 5 | Flow per day | For month comparisons |
| 12-Hour DTA Wait Rate | 6 | Ratio | 1,000 times waits divided by emergency admissions via A&E |
| Type 1 Attendances Index | | Index | Attendances per day, 2024-25 daily average = 100 |
| 12-Hour DTA Waits Index | | Index | 12-hour waits per day, 2024-25 daily average = 100. With the attendance index, shares one axis (scope 2.3) |

### 2 Beds

| Measure | KPI | Pattern | What it returns |
|---|---|---|---|
| G&A Beds Available | 7 | Period average | Sum across trusts for each quarter, then the average of quarters |
| G&A Beds Occupied | | Period average | Same pattern for occupied beds |
| G&A Bed Occupancy % | 8 | Ratio, matched rows | Occupied divided by available, on rows where both exist (B8) |
| Trusts Over 92% Occupancy | | Count of trusts | Trusts whose occupancy in the filter is above 92% |
| Trusts Over 95% Occupancy | | Count of trusts | Same above 95% |

### 3 Exit

| Measure | KPI | Pattern | What it returns |
|---|---|---|---|
| Patients No Longer Meeting Criteria to Reside | 9 | Daily stock, per trust | Each trust's average over the days it reported, summed across trusts |
| Delayed Patients | 11 | Daily stock, per trust | Same for remaining patients, negatives counted as 0 (D10) |
| Patients Discharged | | Flow | Sum of discharged |
| Discharges per Day | | Daily average | Average of daily national totals |
| NCTR Discharged % | 10 | Ratio, matched rows | Discharged divided by NCTR, where both exist |
| Delayed Share of Beds % | 12 | Ratio of two stocks | Delayed patients against occupied G&A beds, for trusts with both values |
| Delayed Bed Days | 13 | Flow | One metric, August 2025 onwards (D5) |
| Delayed Bed Days Estimated Cost | 13 | Flow | Published estimate, labelled as such |
| Weekend Discharge Ratio | 14 | Ratio of daily averages | Weekend average divided by working weekday average, P2 trusts |
| Delay Reason Patients | 15 | Period average, one series | Average snapshot day by reason, for one delay series |
| Delay Reason Share % | 15 | Share within a total | Reason group against all reason groups in the same series |
| Accumulated Delay Days 7+ | | Period average | Weekly snapshot of additional days, averaged across weeks |

### 4 Planned Care

| Measure | KPI | Pattern | What it returns |
|---|---|---|---|
| RTT Latest Period End (hidden) | | Helper | Latest RTT quarter end in the filter |
| RTT Waiting List | 16 | Snapshot | Part_2 pathways at the latest quarter end |
| RTT Within 18 Weeks | | Snapshot | Part_2 pathways within 18 weeks |
| RTT 18-Week Share % | 17 | Ratio of snapshots | Within 18 weeks divided by the waiting list |
| RTT 18-Week Share Admitted % | 17 | Ratio of snapshots | Part_2A only |
| RTT 18-Week Share Non-Admitted % | 17 | Ratio of snapshots | Part_2 minus Part_2A, for both parts of the ratio |
| 52-Week Waits | 18 | Snapshot | Part_2 pathways over 52 weeks |
| 52-Week Share % | 18 | Ratio of snapshots | 52-week waits divided by the waiting list |
| New RTT Periods | 19 | One-month flow | Part_3 in the latest quarter-end month |
| Completed Pathways Admitted | 20 | One-month flow | Part_1A in the latest quarter-end month |
| Completed Pathways Non-Admitted | 20 | One-month flow | Part_1B in the latest quarter-end month |
| RTT Waiting List Previous Quarter | | Snapshot, shifted | List at the quarter end before the latest one |
| Waiting List Change | | Difference | Latest list minus previous quarter |
| Waiting List Change Since March 2024 | | Difference | Latest list minus the opening list (H8) |

### 5 Data Checks

| Measure | Expected | What it checks |
|---|---|---|
| Reporting Trusts A&E, Beds, Discharge, RTT | Varies | Who reported in the filter. Beds counts real returns only (B9) |
| Missing Trust-Days % | 1.29% over 24 months | Share of trust-days with no discharge submission (D9) |
| Delayed Patients Simple Average | Lower than Delayed Patients | Shows why the per-trust method is used |
| Check Remaining Rule Breaks | 0 | Remaining equals NCTR minus discharged (X6) |
| Check RTT Bands Over Pathways | 0 | Week bands never exceed pathways |
| Check Bed Rows Flagged | 19 | 14 missing returns, 2 entry errors, 3 partial returns (B8 to B10) |

### 6 Labels

| Measure | Returns |
|---|---|
| Label Latest RTT Quarter | "Quarter ending 31 Mar 2026" for card subtitles |
| Label Discharge Coverage | "Trust-days missing: 1.3%" for the Exit page footnote |
| Label Type 1 Attendances vs PY | Overview card comparison: "up 2.2% on 2024-25" |
| Label 12-Hour DTA Waits vs PY | "up 7.3% on 2024-25" |
| Label G&A Bed Occupancy vs PY | In percentage points; under 0.05 points reads "no change on 2024-25" |
| Label Delayed Patients vs PY | "up 2.6% on 2024-25" (card filter Stable Discharge) |
| Label RTT Waiting List vs PY | Last quarter end of the year against a year earlier: "down 5.4% on March 2025" (card filter Stable RTT) |
| Colour Region Wait Rate | Front Door region bars: `#005EB8` for the highest region and any region at 2.5 times the lowest or more, grey `#BFC5CC` for the others |
| Colour Beds Open Quarter | Beds open bars: blue for the latest quarter and the same quarter a year earlier |
| Colour Weekday Discharges | Weekday bars: blue for the highest and lowest day |
| Colour Delay Reason | Delay reason bars: blue for the largest reason |
| Colour Waiting List Month | Waiting list bars: blue for the peak and the latest quarter end |
| Colour Specialty Lowest | Specialty bars: blue for the lowest three |

Each colour measure builds its list of bars over the chart's sort column as well as its label column (for example `Weekday Number` with `ALLSELECTED ( dim_date )`), because a visual sorted by a hidden column keeps that column as a filter (section 5).

The four "vs PY" labels for a year with no earlier data return "no 2023-24 data to compare" rather than blank, because a blank card reference label shows the text "(Blank)".

### 7 Titles

Hidden measures that return the text of page titles, chart titles and subtitles, so they stay true under the Financial Year and Region slicers. How they are bound to the report is in `10_report_specification.md`, section 3.

| Measure | Used for | England, 2025-26 |
|---|---|---|
| Title Area | Helper: "England", the selected region, or the selected trust | England |
| Title Prefix | Helper, kept blank: the page subtitle names the area | (blank) |
| Title Page Subtitle Overview; Title Page Subtitle | Context line under each page title | "118 acute trusts in England. …" |
| Title Overview | Overview page. Names the ratio of the two growth rates in words when both rose and waits grew at least twice as fast; otherwise states both changes | "12-hour waits for a bed grew three times as fast as A&E demand" |
| Title Overview Trend; Title Overview Trend Subtitle | Overview line chart. "every winter" only if December to February is above demand in every year | "12-hour waits rise above demand every winter" |
| Title Front Door | Front Door page | "12-hour waits for a bed rose 7%, while admissions fell 1%" |
| Title Front Door SPC | Control chart: the months above the upper process limit | "January 2026 is the only month above the upper process limit: 2,307 patients a day" |
| Title Front Door Regions | Region chart. Reviewed headline for 2025-26; otherwise highest region and its ratio to the lowest | "Three regions have about three times North East and Yorkshire's rate" |
| Title Front Door 4 Hour | Latest month against the 78% target | "4-hour performance reached 74.9% in March 2026, below the 78% target" |
| Title Beds | Whole percentage occupancy stayed above in every quarter | "Beds stay over 90% full in every quarter" |
| Title Beds Occupancy | "peaks every Q4" only if Q4 is the highest quarter in every year | "Occupancy peaks at 93% every Q4 and never falls below 90%" |
| Title Beds Open | Latest quarter against the same quarter a year earlier | "Beds open fell 1.2%, Q4 against Q4" |
| Title Beds Correlation r | Helper: Pearson correlation of occupancy and 12-hour rate across trusts | 0.07 |
| Title Beds Scatter; Title Beds Scatter Subtitle | Worded from r: under 0.2 either way is "no link", 0.2 to 0.5 "slightly", 0.5 or more a clear link | "Fuller trusts do not have more 12-hour waits" |
| Title Exit | Delayed share as 1 in N | "1 in 7 beds holds a patient who is ready to leave" |
| Title Exit Delayed | Change between the last two years; "highest from January to March" only if true in every year | "Delayed patients rose 2.6% and are highest from January to March" |
| Title Exit Weekday | Lowest weekday against the highest | "Sunday discharges are less than half of Friday's" |
| Title Exit Reasons | Largest reason group and its share | "Capacity outside the hospital is the largest delay reason, at a third" |
| Title Planned Care | Change in the waiting list, first to last quarter end, stable trusts | "Waiting list down 6.8% since March 2024" |
| Title Planned Care List | Peak quarter end and latest size | "The waiting list peaked in June 2024, then fell to 6.33 million" |
| Title Planned Care 52 Week | Latest share against the 1% target | "52-week waits fell to 1.4% of the list, still above the 1% target" |
| 52-Week Share End Points | Helper series: the 52-week share at the first and last quarter end only, so the chart labels just those two points | 4.3%, 1.4% |
| Title Planned Care Admitted; … Admitted Subtitle | Gap in percentage points between non-admitted and admitted 18-week shares at the latest quarter end | "Admitted patients still trail non-admitted by 20 points" |
| Title Planned Care Specialties; … Specialties Subtitle | Reviewed headline for England 2025-26; otherwise the lowest specialty | "Oral, plastic and orthopaedic surgery rank lowest" |

### 8 SPC

Measures for the Front Door statistical process control chart (XmR chart, NHS England Making Data Count). Each one works over the months in the chart, so the limits follow the Region filter.

| Measure | What it returns |
|---|---|
| SPC 12-Hour Waits Mean | Average of 12-hour waits a day over the months in the chart |
| SPC 12-Hour Waits Moving Range (hidden) | Average absolute change from one month to the next |
| SPC 12-Hour Waits Upper Limit | Mean plus 2.66 times the average moving range |
| SPC 12-Hour Waits Lower Limit | Mean minus 2.66 times the average moving range, not below 0 |
| SPC 12-Hour Waits Outside Limits | The month's value when it is above the upper or below the lower limit; blank otherwise. Drawn as orange markers |

## 3. Key patterns

### Flow per day

Months differ in length, so monthly flows are compared per day. The helper counts only months that have data, so a filter on a month with no rows does not divide by 31.

```dax
A&E Days With Data =
SUMX (
    FILTER ( VALUES ( dim_date[Month Start] ), CALCULATE ( NOT ISEMPTY ( fact_ae_monthly ) ) ),
    CALCULATE ( MAX ( dim_date[Days In Month] ) )
)
```

### Period average for beds

A KH03 value is already a quarterly average of daily counts. Two quarters are averaged, never added.

```dax
G&A Beds Available =
AVERAGEX (
    FILTER ( VALUES ( dim_date[Quarter End] ), CALCULATE ( NOT ISEMPTY ( fact_beds_quarterly ) ) ),
    CALCULATE ( SUM ( fact_beds_quarterly[Available G&A] ) )
)
```

### Ratio on matched rows

Numerator and denominator must come from the same rows. After B8, a row can have occupied beds but no available beds, or the other way round. Both sides drop that row.

```dax
G&A Bed Occupancy % =
DIVIDE (
    CALCULATE ( SUM ( fact_beds_quarterly[Occupied G&A] ), NOT ISBLANK ( fact_beds_quarterly[Available G&A] ) ),
    CALCULATE ( SUM ( fact_beds_quarterly[Available G&A] ), NOT ISBLANK ( fact_beds_quarterly[Occupied G&A] ) )
)
```

### Daily stock, per trust

A simple average of national daily totals falls on any day a trust does not submit. Averaging each trust over its own reported days, then adding trusts, removes that bias.

```dax
Delayed Patients =
SUMX (
    VALUES ( dim_trust[Trust Code] ),
    CALCULATE (
        AVERAGEX (
            FILTER ( fact_discharge_daily, NOT ISBLANK ( fact_discharge_daily[Remaining] ) ),
            MAX ( fact_discharge_daily[Remaining], 0 )
        )
    )
)
```

### Snapshot at the latest quarter end

The waiting list is a count on one day. Over a year, the measure returns the value at the last quarter end in the filter, not a sum of four lists.

```dax
RTT Waiting List =
VAR PeriodEnd = [RTT Latest Period End]
RETURN
    CALCULATE ( SUM ( fact_rtt_quarterly[Pathways] ), dim_rtt_part[Part Type] = "Part_2", dim_date[Date] = PeriodEnd )
```

### One series, reasons kept

Delay reasons come in series with different populations (D14). The measure reads the series the user selected with `FILTERS`, uses LOS 14+ when nothing is selected, and returns blank when two are selected. `KEEPFILTERS` keeps a reason group chosen in a visual.

```dax
Delay Reason Patients =
VAR Picked = FILTERS ( fact_discharge_detail[Delay Series] )
VAR Series =
    IF (
        ISFILTERED ( fact_discharge_detail[Delay Series] ),
        IF ( COUNTROWS ( Picked ) = 1, MAXX ( Picked, fact_discharge_detail[Delay Series] ) ),
        "LOS 14+"
    )
RETURN
    IF (
        Series IN { "LOS 14+", "LOS 7+" },
        AVERAGEX (
            FILTER (
                VALUES ( dim_date[Month Start] ),
                CALCULATE ( NOT ISEMPTY ( fact_discharge_detail ), fact_discharge_detail[Delay Series] = Series )
            ),
            CALCULATE (
                SUM ( fact_discharge_detail[Value] ),
                fact_discharge_detail[Delay Series] = Series,
                KEEPFILTERS ( fact_discharge_detail[Reason Group] <> "Group total, not a reason" )
            )
        )
    )
```

## 4. Tests

Each measure was run with a DAX query against the model and compared with its reference value in `05_kpi_definitions.md`. Where a published figure exists, it is the second check.

| Measure | Filter | Result | Reference or published | Match |
|---|---|---:|---:|---|
| A&E Attendances | 2025-26 | 27,976,025 | 27,976,025; NAO: 28 million | Yes |
| 4-Hour Performance % | 2025-26 | 74.9% | NAO: 74.9% | Yes |
| Type 1 Emergency Admissions | 2025-26 | 4,741,001 | 4,741,001 | Yes |
| Type 1 Admission Rate | 2025-26 | 27.7% | 28.3% in version 1.0 | No: the reference was wrong (section 5) |
| 12-Hour DTA Waits | March 2026 | 46,665 | RCEM: 46,665 | Yes |
| 12-Hour DTA Wait Rate | 2025-26 | 118.5 | 118.5 | Yes |
| G&A Beds Available | 2025-26 | 103,407 | 103,407 | Yes |
| G&A Beds Occupied | Q4 2025-26 | 94,734.9 | 94,736.9 before B8 | Yes, after the RNU fix (2.0 beds) |
| G&A Bed Occupancy % | 2025-26; Q4 2025-26 | 91.6%; 92.6% | NAO: 92% | Yes |
| Trusts Over 95% Occupancy | Q4 2025-26, acute | 41 | 41 | Yes |
| Patients No Longer Meeting Criteria to Reside | March 2026 | 23,026 | Simple method: 22,937 | Yes; the gap is the missing trust-days |
| Delayed Patients | March 2026 | 13,600 | Simple: 13,554. Published detail file: 13,749 | Yes |
| NCTR Discharged % | March 2026 | 40.9% | 40.9% | Yes |
| Delayed Share of Beds % | Q4 2025-26 | 14.8% | 14.5% by the simple method | Yes; the method differs as documented |
| Delayed Bed Days | March 2026 | 426,211 | 426,211 | Yes |
| Delayed Bed Days Estimated Cost | March 2026 | £239.5m | £239.5m | Yes |
| Weekend Discharge Ratio | 2025-26, P2 | 0.614 | Day-of-week averages: 0.615 | Yes |
| Delay Reason Patients | March 2026, LOS 14+ | 9,326 | 9,326 | Yes |
| Delay Reason Share % | March 2026, capacity | 32.0% | 32.0% | Yes |
| RTT Waiting List | March 2026, P3; P2 | 7,045,510; 6,331,403 | Data quality log; data model | Yes |
| RTT 18-Week Share % | March 2026 | 65.2% | NHS England: 65.3% | Yes, within 0.1 points (X8) |
| RTT 18-Week Share Admitted % | March 2026 | 50.3% | 50.3% | Yes |
| 52-Week Waits | March 2026 | 95,824 (1.36%) | 95,824 | Yes |
| New RTT Periods | March 2026 | 1,932,318 | First publication: 1,925,831 | Yes, revisions |
| Completed Pathways | March 2026 | 320,541; 1,375,272 | First publication: 319,211; 1,370,774 | Yes, revisions |
| Waiting List Change Since March 2024 | March 2026, P3 | minus 523,227 | 7,045,510 minus 7,568,737 | Yes |
| Type 1 Attendances Index; 12-Hour DTA Waits Index | 2025-26, acute | 102.2; 107.3 | Growth of 2.2% and 7.3% | Yes |
| 12-Hour DTA Waits Index | January 2026 | 158.1 | 2,307 a day against 1,459 | Yes |
| Check Remaining Rule Breaks | All | 0 | 0 | Yes |
| Check RTT Bands Over Pathways | All | 0 | 0 | Yes |
| Check Bed Rows Flagged | All | 19 | 19 | Yes |
| Label … vs PY (four measures) | 2025-26; 2024-25 | up 2.2%, up 7.3%, no change, up 2.6%; "no 2023-24 data to compare" | Findings F1, F5, F12, F18 | Yes |
| Label RTT Waiting List vs PY | 2025-26; 2024-25 | down 5.4% on March 2025; down 1.5% on March 2024 | 6,331,403 against 6,692,961 | Yes |
| SPC 12-Hour Waits Mean; Upper Limit; Lower Limit | 24 months, acute | 1,513.0; 2,060.4; 965.6 | Hand calculation from the 24 monthly values and their 23 moving ranges | Yes |
| SPC 12-Hour Waits Outside Limits | 24 months, acute | January 2026 (2,306.9, above); August 2024 (919.2, below) | The same hand calculation | Yes |
| Colour … (six measures) | England 2025-26 | Blue: North West, Midlands, London; Q4 2024-25 and Q4 2025-26; Friday and Sunday; Capacity; June 2024 and March 2026; Oral Surgery, Plastic Surgery, Trauma and Orthopaedics | The bars each title names | Yes |
| 52-Week Share End Points | 9 quarter ends, stable trusts | Values only for March 2024 (4.3%) and March 2026 (1.4%) | First and last quarter end | Yes |
| Title measures | England 2025-26; London; Midlands; 2024-25 | Every England 2025-26 title equals the reviewed text; London and Midlands titles state each region's own figures | Test R9 in `13_test_log.md` | Yes |

The measures used in the analysis were also run by trust, by region and by month or quarter (`09_analysis.md`). Type 1 attendances by region add up to the England total (`06_data_model.md`, section 7). The report itself was then tested through its visuals, with the year and region slicers changed (`13_test_log.md`).

## 5. Errors caught in testing

| Measure | What went wrong | Fix |
|---|---|---|
| Delay Reason Share % | Returned 100% for every reason. The filter on reason groups inside the measure replaced the reason group on the row of the visual | `KEEPFILTERS` on the reason group filter |
| Delay Reason Patients | With LOS 7+ selected and a period before April 2025, it returned LOS 14+ values. `SELECTEDVALUE` read the series left in the filtered rows. There were none, so it fell back to the default | `FILTERS` reads what the user selected, whatever rows remain |
| G&A Bed Occupancy % | Occupied beds of a row with no available beds still counted in the numerator after B8 | Both sides filter to rows where the other side exists |
| Reporting Trusts Beds | Counted trusts with an all-zero return (B9) as reporting | Counts rows that are not "Missing submission (B9)" |
| Delayed Share of Beds % | Trusts with an all-zero bed return had delayed patients but 0 beds, which raised the share | Fixed at source by B9: those beds are now blank and the trust drops out |
| KPI 4 reference value | The reference left booked attendances out of the denominator. The measure follows the written formula | Reference value corrected in `05_kpi_definitions.md` |
| Colour 12-Hour Waits Peak Month (since replaced by the control chart) | Every bar turned dark. The peak was searched over the months with each bar's own month filter still in place, so every month matched itself | `CALCULATE ( MAXX ( VALUES ( Month Start ), … ), ALLSELECTED ( dim_date ) )` |
| Colour Weekday Discharges; Colour Waiting List Month; Colour Specialty Lowest | Every bar stayed blue. These charts sort by a hidden column (`Weekday Number`, `Year Month Sort`, `Specialty Sort`), and that column stays in the filter, so `ALLSELECTED` on the label column alone still saw one bar | The list of bars is built over the sort column with `ALLSELECTED ( dim_date )`, or with `REMOVEFILTERS ( dim_specialty )` |
| Label … vs PY | For 2024-25 the cards showed the text "(Blank)" | The measure returns "no 2023-24 data to compare" |
| Title Planned Care Specialties Subtitle | Read "Lowest 7 of 7": the chart's own Top N filter limited the specialties the measure counted, and `REMOVEFILTERS ( dim_specialty )` did not lift it | Total counted with `COUNTROWS ( ALL ( dim_specialty ) )` |
| Title measures | Two measures failed to save: `Top` and `Name` are reserved words in DAX and cannot be variable names | Variables renamed `Pk` and `GroupName` |
| Test queries | A query used `CALCULATE` inside the table argument of a filter, which DAX does not allow. Another used `SUMMARIZE` over a table variable and then `CALCULATE`, which lost the filter | Filter conditions go inside `CALCULATE`; row tests go in `FILTER` |

## 6. Lessons

- A measure can be right on every row of a test table and wrong in a visual. Test with the filters a report user will set, including filters that leave no data.
- `SELECTEDVALUE` on a fact column answers "which values are left in the rows", not "what did the user pick". For a parameter-style choice, use `FILTERS` or a disconnected table.
- An inner filter on a column replaces the outer filter on the same column. Use `KEEPFILTERS` when the measure must narrow, not replace.
- When a fix changes the data, re-run every test, not only the one for the measure that was changed. The B9 fix moved KPI 12 by 0.4 points.
- A title is a claim. If it quotes a number, it must be a measure, or it will be false the first time someone uses a slicer.
- A visual's own filters (Top N, visual-level filters) reach the measures in its title. Count totals from the dimension, not from what the visual shows.
- A reference value is also code. It can be wrong. When a measure and its reference disagree, check both against the written definition.

## 7. How to add a measure

1. Write the definition in `05_kpi_definitions.md` first, with its aggregation type and population.
2. Add the measure to `_Measures`, in the right folder, with a description that starts with the KPI number.
3. Reuse base measures. Do not repeat a sum that already exists.
4. Test it with a DAX query against a reference value, at England, region, trust and month or quarter level.
5. Add the test to section 4 of this document.
