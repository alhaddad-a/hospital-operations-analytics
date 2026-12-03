# Hospital Operations and Performance Analytics: Report Specification

Status: version 2.0. A page-by-page record of the Power BI report as built, after the final review. Every visual uses a measure from `07_dax_measures.md`. Page and chart titles state what the chart shows, using the findings in `08_findings_log.md`. Titles and subtitles are DAX measures, so they stay true when a year or region is selected (section 3). The titles quoted below are the values for England, 2025-26. Changes made in the final review are listed in section 5.

## 1. Global settings

| Item | Setting |
|---|---|
| Canvas | 16:9, 1280 by 720. Grid: 24 px margins, 12 to 16 px gaps. Header (title, context line, slicers) from y 16 to 86, visuals from y 96, footnote at y 664 |
| Theme | `03_powerbi/theme/hospital_operations_theme.json` (Design, Import theme) |
| Font | Segoe UI; titles Segoe UI Semibold |
| Colours | Blue `#257de0` is the main measure. A darker blue `#174A85` marks the one bar a title talks about (Front Door 2.1). Grey `#8C8C8C` is for targets and reference lines, dark grey `#595959` for a second series. Text labels `#444444`, comparison lines on cards `#666666` |
| Axes | One y-axis per chart. Never a secondary axis. Two measures with different scales go in two charts or on an index |
| Labels | Data labels on every bar and on sparse lines; none on dense lines. Values that a title quotes use the same rounding as the title |
| Gridlines | Horizontal only, light grey |
| Page header | Page title and context line are blank buttons whose text is a measure (`Title …` and `Title Page Subtitle`). Title: 20 pt bold `#666666`, position 24, 16, 880 by 48. Context line: 11 pt `#333333`, position 24, 58, 880 by 28. Footnote with source and population at the bottom |
| Slicers | Financial Year and Region on every page except Data Checks, synced (View, Sync slicers). No Trust slicer: the trust tables already list every trust |
| Population | Every page has a page-level filter `dim_trust[Is Acute Trust] = True`, except Data Checks. Trend visuals add the matching Stable flag as a visual-level filter |
| Interactions | Slicers filter every visual except where the notes say otherwise. The Front Door region chart ignores the Region slicer, so it always compares all seven regions |
| Tables | Total row on every trust table. Row padding 2 to 3 px so five whole rows show above the total |
| Alt text | Every visual has alt text that states its finding in one sentence |
| Tab order | Title, slicers, cards, charts from left to right and top to bottom |

## 2. Pages

### Page 1: Overview

Title: **Demand rose 2%, but 12-hour waits for a bed rose 7%** (measure `Title Overview`). Context line: `Title Page Subtitle Overview`.

| # | Visual | Fields | Position (x, y, w, h) | Notes |
|---|---|---|---|---|
| 1.1 | Card | Type 1 Attendances | 24, 96, 233, 108 | Label "Type 1 attendances". Reference label `Label Type 1 Attendances vs PY`: "up 2.2% on 2024-25" |
| 1.2 | Card | 12-Hour DTA Waits | 272, 96, 233, 108 | Label "12-hour waits for a bed". Reference label: "up 7.3% on 2024-25" |
| 1.3 | Card | G&A Bed Occupancy % | 520, 96, 233, 108 | Label "Bed occupancy (G&A)". Reference label: "no change on 2024-25" (change under 0.05 points) |
| 1.4 | Card | Delayed Patients | 768, 96, 233, 108 | Label "Delayed patients a day". Filter Stable Discharge = True. Reference label: "up 2.6% on 2024-25" |
| 1.5 | Card | RTT Waiting List | 1016, 96, 233, 108 | Label "Waiting list at year end". Filter Stable RTT = True. Reference label: "down 5.4% on March 2025" |
| 1.6 | Line chart | X: dim_date[Month Start]. Y: 12-Hour DTA Waits Index (blue), Type 1 Attendances Index (grey) | 24, 216, 1232, 436 | Title `Title Overview Trend`: "12-hour waits rise above demand every winter". Subtitle `Title Overview Trend Subtitle`. Index: 2024-25 daily average = 100. Financial Year slicer interaction set to None |

Card reference labels are grey `#666666`, Segoe UI 10 pt; callout size 64%. With 2024-25 selected they read "no 2023-24 data to compare", except the waiting list, which compares with March 2024.

### Page 2: Front Door

Title: **12-hour waits for a bed rose 7%, while admissions fell 1%** (`Title Front Door`).

| # | Visual | Fields | Position (x, y, w, h) | Notes |
|---|---|---|---|---|
| 2.1 | Clustered column chart | X: dim_date[Month Start]. Y: 12-Hour DTA Waits per Day (#,0) | 24, 96, 1232, 236 | Title `Title Front Door Peak`: "January 2026 was the worst month: 2,307 patients a day waited 12 hours or more for a bed". Bar colour by field value `Colour 12-Hour Waits Peak Month`: the peak month is dark blue, found by the measure. Financial Year slicer interaction None |
| 2.2 | Bar chart | Y: dim_trust[Region]. X: 12-Hour DTA Wait Rate | 24, 344, 400, 308 | Title `Title Front Door Regions`: "Three regions have about three times North East and Yorkshire's rate". Region slicer interaction None. 2025-26: North West 172.4, Midlands 168.5, London 160.4, North East and Yorkshire 52.8 |
| 2.3 | Line chart | X: dim_date[Month Start]. Y: 4-Hour Performance % | 440, 344, 400, 308 | Title `Title Front Door 4 Hour`: "4-hour performance reached 74.9% in March 2026, below the 78% target". Grey dashed line at 0.78. Financial Year slicer interaction None |
| 2.4 | Table | Trust (Trust Label), Rate, Waits | 856, 344, 400, 308 | Title: "Trusts by 12-hour wait rate, highest first". Trust names wrap. Total 119.3 and 570,934 for 2025-26 |

### Page 3: Beds

Title: **Beds stay over 90% full in every quarter** (`Title Beds`).

| # | Visual | Fields | Position (x, y, w, h) | Notes |
|---|---|---|---|---|
| 3.1 | Line chart | X: Financial Year Quarter. Y: G&A Bed Occupancy % | 24, 96, 608, 272 | Title `Title Beds Occupancy`: "Occupancy peaks at 93% every Q4 and never falls below 90%". Subtitle: "Dashed line: 92% reference level". Financial Year slicer interaction None |
| 3.2 | Column chart | X: Financial Year Quarter. Y: G&A Beds Available | 648, 96, 608, 272 | Title `Title Beds Open`: "Beds open fell 1.2%, Q4 against Q4". Subtitle: "Average G&A beds open. Trusts that reported every quarter (114 in England)". Filter Stable Beds = True |
| 3.3 | Scatter chart | Trust Label; X: occupancy; Y: 12-hour wait rate | 24, 380, 608, 272 | Title `Title Beds Scatter` (worded from the correlation: under 0.2 reads as no link). Subtitle `Title Beds Scatter Subtitle`: "Correlation in 2025-26: 0.07". Y-axis title "Per 1,000 admissions". Grey dashed X line at 0.92, labelled 92% |
| 3.4 | Table | Trust, Occupancy, Beds open | 648, 380, 608, 272 | Title: "Trusts by bed occupancy, fullest first". Total 92.1% and 99,267 |

Footnote: 92% is the level the 2023/24 planning guidance set for adult beds, used as a reference, not a current target; three partial returns in Q2 and Q3 2024-25 (B10).

### Page 4: Exit

Title: **1 in 7 beds holds a patient who is ready to leave** (`Title Exit`).

| # | Visual | Fields | Position (x, y, w, h) | Notes |
|---|---|---|---|---|
| 4.1 | Line chart | X: Month Start. Y: Delayed Patients | 24, 96, 608, 272 | Title `Title Exit Delayed`: "Delayed patients rose 2.6% and are highest from January to March". Subtitle: "A day, April 2024 to March 2026. Trusts that reported every month". Filter Stable Discharge = True. Financial Year slicer interaction None |
| 4.2 | Column chart | X: Weekday. Y: Discharges per Day | 648, 96, 608, 272 | Title `Title Exit Weekday`: "Sunday discharges are less than half of Friday's". Bank holidays left out |
| 4.3 | Bar chart | Y: Reason Group. X: Delay Reason Share % | 24, 380, 608, 272 | Title `Title Exit Reasons`: "Capacity outside the hospital is the largest delay reason, at a third". LOS 14+ series |
| 4.4 | Table | Trust, Share of beds, Delayed a day | 648, 380, 608, 272 | Title: "Trusts by share of beds held by delayed patients, highest first". Total row on: 14.2% and 13,090 (all 118 acute trusts) |

### Page 5: Planned Care

Title: **The waiting list fell 6.8%, but those needing admission wait longer** (`Title Planned Care`). All four visuals have the filter Stable RTT = True.

| # | Visual | Fields | Position (x, y, w, h) | Notes |
|---|---|---|---|---|
| 5.1 | Column chart | X: Year Month. Y: RTT Waiting List | 24, 96, 608, 272 | Title `Title Planned Care List`: "The waiting list peaked in June 2024, then fell to 6.33 million". Slicer interaction None |
| 5.2 | Line chart | X: Year Month. Y: 52-Week Share % | 648, 96, 608, 272 | Title `Title Planned Care 52 Week`: "52-week waits fell to 1.4% of the list, still above the 1% target". Labels one decimal, above the line; Y-axis 0 to 5% |
| 5.3 | Line chart | X: Year Month. Y: admitted (blue), non-admitted (dark grey) 18-week share | 24, 380, 608, 272 | Title `Title Planned Care Admitted`: "Patients needing admission wait longer, and the gap widened". Subtitle `Title Planned Care Admitted Subtitle`: "March 2026: admitted 48.0%, non-admitted 67.5%" |
| 5.4 | Bar chart | Y: Specialty Short. X: RTT 18-Week Share % | 648, 380, 608, 272 | Title `Title Planned Care Specialties`: "Oral surgery, plastic surgery and orthopaedics rank lowest". Subtitle `Title Planned Care Specialties Subtitle`: "Lowest 7 of 23, all below the 65% target". Top N: bottom 7 |

Footnote: "All four charts use trusts that reported every quarter (117 in England)".

### Page 6: Data Checks

Title: **What was checked, and what to read with care** (fixed text: this page has no slicers). Context line: "The whole period, March 2024 to March 2026. This page is not filtered by year or region."

| # | Visual | Fields | Position (x, y, w, h) | Notes |
|---|---|---|---|---|
| 6.1 | Card | The three check measures | 24, 96, 1232, 132 | Title: "All three model checks give the expected result: 0, 0 and 19" |
| 6.2 | Matrix | Quarter by A&E, Beds, Discharge, Planned care | 24, 240, 400, 412 | Title: "Reporting was nearly complete". Filter Is Acute Trust = True |
| 6.3 | Table | Bed Flag Label ("Flag"), Quarter, Trust | 440, 240, 400, 412 | Title: "19 bed returns were fixed or flagged". Bed Flag Label is sorted by Bed Flag Order, so the 2 entry errors (B8) and 3 partial returns (B10) show first and the 14 missing returns (B9) after |
| 6.4 | Text box | Six limitations | 856, 240, 400, 412 | Bed occupancy is described as "a quarterly average of midnight counts" |

## 3. Titles that follow the filters

A fixed title quoting England's figure becomes false when a region is selected. Every title and subtitle that states a number is therefore a measure in the hidden display folder `7 Titles` (27 measures, listed in `07_dax_measures.md`).

- **Area.** `Title Area` returns England, the selected region, or the selected trust. The page context line names it ("17 acute trusts in London"), so chart titles do not repeat it.
- **Wording follows the data.** Each title rebuilds its claim from the numbers: "rose" or "fell", the peak month, whether Q4 is the peak in every year, the share as "1 in N". A claim that does not hold for the selection is not made.
- **Two judgement titles are kept for England in 2025-26 only.** "Three regions have about three times North East and Yorkshire's rate" and "Oral surgery, plastic surgery and orthopaedics rank lowest" were written by hand after review. For any other selection the measure states a calculated fact instead, for example "Plastic Surgery ranks lowest, at 54.7%".
- **Counts in fixed text** are written so they stay true under a filter: "trusts that reported every month (114 in England)".
- **Bound how.** Page titles: Button, Style, Text, conditional formatting by field value. Chart titles: General, Title, Text, conditional formatting by field value.

Tested with London and Midlands on every page (test R9 in `13_test_log.md`).

## 4. Readability and clutter review

| Change | Why |
|---|---|
| Every monthly time axis uses dim_date[Month Start] (a date). Planned Care is the exception: RTT data exists only for quarter-end months, so Year Month gives 9 clear labels | One label a quarter instead of 24 crowded labels |
| Vertical gridlines off; Y-axis display units None | "2,000" reads better than "2K" |
| Visual titles 13 pt, subtitles 11 to 12 pt, labels 10 pt, set in the theme | One size per role |
| Page titles state one finding, with no semicolons | A title should be read in one glance |
| Context line under each page title names the population and which charts follow the year filter | The reader always knows the population and the period |
| Footnotes cut to the source, the licence and one or two definitions | Long footnotes are not read |
| `dim_trust[Trust Label]`: short name in normal capitals plus the code, for example "Croydon Health Services (RJ6)" | Capitals are hard to read; the code keeps every row traceable to the source |
| Financial Year and Region slicers synced on the five pages that have them | A year picked on one page stays picked on the next |
| Alt text on every visual | Screen reader users get the same message as the title |

## 5. Changes made in the final review

| Page | Change | Why |
|---|---|---|
| Overview | Grey comparison line on every card; waiting list card renamed "Waiting list at year end"; cards 108 px high | A KPI without a reference cannot be judged (IBCS); the old label did not say which date |
| Overview | File saved on this page | The report opens on the summary |
| Front Door | Trust names wrap; region title matches the bar label; January 2026 bar highlighted by measure | Codes were cut off; "North East" did not match "North East and Yorkshire"; the bar the title names should stand out |
| Beds | 92% described as a reference level from the 2023/24 guidance, not a current target; whole rows in the table; scatter axis "Per 1,000 admissions" and 92% label | The old wording implied a current target |
| Exit | Total row on; time range in the line subtitle; footer definition reworded | Same pattern as the other trust tables |
| Planned Care | 52-week labels one decimal, above the line; specialty title no longer says "wait the longest" | Labels matched the title and cleared the target line; the chart shows the 18-week share, not wait length |
| Data Checks | Flag table sorted B8, B10, B9; "All providers" removed from the context line; bed limitation reworded | Every fix showed without scrolling; the matrix counts acute trusts only |
| All | Titles and subtitles bound to measures (section 3); region chart ignores the Region slicer | Titles were false under a region filter (test R9) |

## 6. Checks before the report is finished

| Check | Result |
|---|---|
| Every number on Overview matches `09_analysis.md` for 2025-26 | Pass |
| Each slicer changes every visual on the page, except where the notes say otherwise | Pass |
| No visual has a secondary axis | Pass |
| Every title stays true with a region or the other year selected | Pass (R9) |
| Alt text on every visual | Pass |
| Data Checks values are 0, 0 and 19 | Pass |
| File saved on Overview, 2025-26, Region All | Pass |
