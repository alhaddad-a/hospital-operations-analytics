# Hospital Operations and Performance Analytics: Report Specification

Status: version 2.1. A page-by-page record of the Power BI report as built, after the final review and the design review in section 7. Every visual uses a measure from `07_dax_measures.md`. Page and chart titles state what the chart shows, using the findings in `08_findings_log.md`. Titles and subtitles are DAX measures, so they stay true when a year or region is selected (section 3). The titles quoted below are the values for England, 2025-26. Changes made in the final review are listed in section 5, and those from the design review in section 7.

## 1. Global settings

| Item | Setting |
|---|---|
| Canvas | 16:9, 1280 by 720. Grid: 24 px margins, 12 to 16 px gaps. Header (title, context line, slicers) from y 16 to 86, visuals from y 96, footnote at y 664 |
| Theme | `03_powerbi/theme/hospital_operations_theme.json` (Design, Import theme) |
| Font | Segoe UI; titles Segoe UI Semibold |
| Colours | Bars are grey `#BFC5CC`. NHS blue `#005EB8` marks only the bars a title talks about, set by a `Colour …` measure (section 7). Single lines are blue; a second line is dark grey `#595959`. Grey `#8C8C8C` is for targets, reference lines and process limits. Orange `#ED8B00` marks months outside the process limits (Front Door 2.1). Text labels `#444444`, comparison lines on cards `#666666` |
| Axes | One y-axis per chart. Never a secondary axis. Two measures with different scales go in two charts or on an index |
| Labels | Data labels on bars. On lines, labels only where a title quotes a value (the first and last points of Planned Care 5.2). Lines with two or more series are named at their end instead of in a legend. Values that a title quotes use the same rounding as the title |
| Gridlines | Horizontal only, light grey |
| Page header | Page title and context line are blank buttons whose text is a measure (`Title …` and `Title Page Subtitle`). Title: 20 pt bold `#666666`, position 24, 16, 880 by 48. Context line: 11 pt `#333333`, position 24, 58, 880 by 28. Footnote with source and population at the bottom |
| Slicers | Financial Year (two buttons, 2024-25 and 2025-26) and Region (drop-down, seven regions) on every page except Data Checks, synced (View, Sync slicers). Both headers 12 pt `#333333`. No Trust slicer: the trust tables already list every trust |
| Population | Every page has a page-level filter `dim_trust[Is Acute Trust] = True`, except Data Checks. Trend visuals add the matching Stable flag as a visual-level filter |
| Interactions | Slicers filter every visual except where the notes say otherwise. The Front Door region chart ignores the Region slicer, so it always compares all seven regions |
| Tables | Total row on every trust table. Row padding 2 to 3 px so five whole rows show above the total |
| Alt text | Every visual has alt text that states its finding in one sentence |
| Tab order | Title, slicers, cards, charts from left to right and top to bottom |

## 2. Pages

### Page 1: Overview

Title: **12-hour waits for a bed grew three times as fast as A&E demand** (measure `Title Overview`). Context line: `Title Page Subtitle Overview`.

| # | Visual | Fields | Position (x, y, w, h) | Notes |
|---|---|---|---|---|
| 1.1 | Card | Type 1 Attendances | 24, 96, 233, 108 | Label "Type 1 attendances". Reference label `Label Type 1 Attendances vs PY`: "up 2.2% on 2024-25" |
| 1.2 | Card | 12-Hour DTA Waits | 272, 96, 233, 108 | Label "12-hour waits for a bed". Reference label: "up 7.3% on 2024-25" |
| 1.3 | Card | G&A Bed Occupancy % | 520, 96, 233, 108 | Label "Bed occupancy (G&A)". Reference label: "no change on 2024-25" (change under 0.05 points) |
| 1.4 | Card | Delayed Patients | 768, 96, 233, 108 | Label "Delayed patients a day". Filter Stable Discharge = True. Reference label: "up 2.6% on 2024-25" |
| 1.5 | Card | RTT Waiting List | 1016, 96, 233, 108 | Label "Waiting list at year end". Filter Stable RTT = True. Reference label: "down 5.4% on March 2025" |
| 1.6 | Line chart | X: dim_date[Month Start]. Y: 12-Hour DTA Waits Index (blue), Type 1 Attendances Index (grey) | 24, 216, 1232, 436 | Title `Title Overview Trend`: "12-hour waits rise above demand every winter". Subtitle `Title Overview Trend Subtitle`. Index: 2024-25 daily average = 100. Lines named at their end, no legend. Financial Year slicer interaction set to None |

Card reference labels are grey `#666666`, Segoe UI 10 pt; callout size 64%. With 2024-25 selected they read "no 2023-24 data to compare", except the waiting list, which compares with March 2024.

### Page 2: Front Door

Title: **12-hour waits for a bed rose 7%, while admissions fell 1%** (`Title Front Door`).

| # | Visual | Fields | Position (x, y, w, h) | Notes |
|---|---|---|---|---|
| 2.1 | Line chart (statistical process control) | X: dim_date[Month Start]. Y: 12-Hour DTA Waits per Day (blue), SPC 12-Hour Waits Mean (dark grey), Upper and Lower Limit (dashed grey), Outside Limits (orange markers, no line) | 24, 96, 1232, 236 | Title `Title Front Door SPC`: "January 2026 is the only month above the upper process limit: 2,307 patients a day". Subtitle explains the limits (mean plus or minus 2.66 times the average moving range) and the orange dots. Series named at the line end, no legend. Financial Year slicer interaction None |
| 2.2 | Bar chart | Y: dim_trust[Region]. X: 12-Hour DTA Wait Rate | 24, 344, 400, 308 | Title `Title Front Door Regions`: "Three regions have about three times North East and Yorkshire's rate". Bar colour `Colour Region Wait Rate`: blue for the highest region and any at 2.5 times the lowest or more. Region slicer interaction None. 2025-26: North West 172.4, Midlands 168.5, London 160.4, North East and Yorkshire 52.8 |
| 2.3 | Line chart | X: dim_date[Month Start]. Y: 4-Hour Performance % | 440, 344, 400, 308 | Title `Title Front Door 4 Hour`: "4-hour performance reached 74.9% in March 2026, below the 78% target". Subtitle: "Share seen within 4 hours, all A&E types". Grey dashed line at 0.78. Financial Year slicer interaction None |
| 2.4 | Table | Trust (Trust Label), Rate, Waits | 856, 344, 400, 308 | Title: "Trusts by 12-hour wait rate, highest first". Trust names wrap. Total 119.3 and 570,934 for 2025-26 |

### Page 3: Beds

Title: **Beds stay over 90% full in every quarter** (`Title Beds`).

| # | Visual | Fields | Position (x, y, w, h) | Notes |
|---|---|---|---|---|
| 3.1 | Line chart | X: Financial Year Quarter. Y: G&A Bed Occupancy % | 24, 96, 736, 272 | Title `Title Beds Occupancy`: "Occupancy peaks at 93% every Q4 and never falls below 90%". Subtitle: "Dashed line: 92% reference level". Financial Year slicer interaction None |
| 3.2 | Column chart | X: Financial Year Quarter. Y: G&A Beds Available | 776, 96, 480, 272 | Title `Title Beds Open`: "Beds open fell 1.2%, Q4 against Q4". Subtitle: "Average G&A beds open. 114 trusts reporting every quarter". Bar colour `Colour Beds Open Quarter`: the two quarters the title compares. Filter Stable Beds = True |
| 3.3 | Scatter chart | Trust Label; X: occupancy; Y: 12-hour wait rate | 24, 380, 608, 272 | Title `Title Beds Scatter` (worded from the correlation: under 0.2 reads as no link). Subtitle `Title Beds Scatter Subtitle`: "Correlation in 2025-26: 0.07". Y-axis title "Per 1,000 admissions". Grey dashed X line at 0.92, labelled 92% |
| 3.4 | Table | Trust, Occupancy, Beds open | 648, 380, 608, 272 | Title: "Trusts by bed occupancy, fullest first". Total 92.1% and 99,267 |

Footnote: 92% is the level the 2023/24 planning guidance set for adult beds, used as a reference, not a current target; three partial returns in Q2 and Q3 2024-25 (B10).

### Page 4: Exit

Title: **1 in 7 beds holds a patient who is ready to leave** (`Title Exit`).

| # | Visual | Fields | Position (x, y, w, h) | Notes |
|---|---|---|---|---|
| 4.1 | Line chart | X: Month Start. Y: Delayed Patients | 24, 96, 736, 272 | Title `Title Exit Delayed`: "Delayed patients rose 2.6% and are highest from January to March". Subtitle: "A day, April 2024 to March 2026. Trusts that reported every month". Filter Stable Discharge = True. Financial Year slicer interaction None |
| 4.2 | Column chart | X: Weekday. Y: Discharges per Day | 776, 96, 480, 272 | Title `Title Exit Weekday`: "Sunday discharges are less than half of Friday's". Subtitle: "Discharges a day, selected year, bank holidays excluded". Bar colour `Colour Weekday Discharges`: the highest and lowest day |
| 4.3 | Bar chart | Y: Reason Group. X: Delay Reason Share % | 24, 380, 608, 272 | Title `Title Exit Reasons`: "Capacity outside the hospital is the largest delay reason, at a third". Bar colour `Colour Delay Reason`: the largest reason. LOS 14+ series |
| 4.4 | Table | Trust, Share of beds, Delayed a day | 648, 380, 608, 272 | Title: "Trusts by share of beds held by delayed patients, highest first". Total row on: 14.2% and 13,090 (all 118 acute trusts) |

### Page 5: Planned Care

Title: **Waiting list down 6.8% since March 2024** (`Title Planned Care`). All four visuals have the filter Stable RTT = True.

| # | Visual | Fields | Position (x, y, w, h) | Notes |
|---|---|---|---|---|
| 5.1 | Column chart | X: Year Month. Y: RTT Waiting List | 24, 96, 608, 272 | Title `Title Planned Care List`: "The waiting list peaked in June 2024, then fell to 6.33 million". Bar colour `Colour Waiting List Month`: the peak and the latest quarter end. Slicer interaction None |
| 5.2 | Line chart | X: Year Month. Y: 52-Week Share % | 648, 96, 608, 272 | Title `Title Planned Care 52 Week`: "52-week waits fell to 1.4% of the list, still above the 1% target". Labels only on the first and last quarter end, through a second series `52-Week Share End Points` drawn as markers with no line; Y-axis 0 to 5% |
| 5.3 | Line chart | X: Year Month. Y: admitted (blue), non-admitted (dark grey) 18-week share | 24, 380, 736, 272 | Title `Title Planned Care Admitted`: "Admitted patients still trail non-admitted by 20 points". Subtitle `Title Planned Care Admitted Subtitle`: "Share waiting 18 weeks or less, axis starts at 30%. March 2026: admitted 48.0%, non-admitted 67.5%". Y-axis 30% to 80% (the lowest region is 34.9%). Lines named at their end |
| 5.4 | Bar chart | Y: Specialty Short. X: RTT 18-Week Share % | 776, 380, 480, 272 | Title `Title Planned Care Specialties`: "Oral, plastic and orthopaedic surgery rank lowest". Subtitle `Title Planned Care Specialties Subtitle`: "Within 18 weeks, selected year. Lowest 7 of 23, all below 65% target". Bar colour `Colour Specialty Lowest`: the lowest three. Top N: bottom 7 |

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

A fixed title quoting England's figure becomes false when a region is selected. Every title and subtitle that states a number is therefore a measure in the hidden display folder `7 Titles` (listed in `07_dax_measures.md`).

- **Area.** `Title Area` returns England, the selected region, or the selected trust. The page context line names it ("17 acute trusts in London"), so chart titles do not repeat it.
- **Wording follows the data.** Each title rebuilds its claim from the numbers: "rose" or "fell", the peak month, whether Q4 is the peak in every year, the share as "1 in N". A claim that does not hold for the selection is not made.
- **Two judgement titles are kept for England in 2025-26 only.** "Three regions have about three times North East and Yorkshire's rate" and "Oral, plastic and orthopaedic surgery rank lowest" were written by hand after review. For any other selection the measure states a calculated fact instead, for example "Plastic Surgery ranks lowest, at 54.7%".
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

## 7. Design review

The report was reviewed against NHS England's Making Data Count guidance and newsroom chart practice (the FT and The Economist): one accent colour, titles that state the finding, labels only where they are read, and no default legends.

| Page | Change | Why |
|---|---|---|
| All | Bars grey, NHS blue only on the bars a title names, set by six `Colour …` measures | When every bar is blue, nothing stands out. The colour now points at the claim in the title |
| All | Financial Year as two buttons instead of a drop-down | With two values, buttons show the choice without a click |
| Beds, Exit, Planned Care | The chart a page is about is wider (736 px) than the one beside it (480 px) | Equal boxes give every chart the same weight |
| Overview, Planned Care | Page titles reworded without "but" or a semicolon | Several titles used the same "X, but Y" pattern |
| Front Door | Monthly column chart replaced by a statistical process control chart (XmR: mean plus or minus 2.66 times the average moving range) | NHS England asks for this chart for monthly performance data. It separates normal month-to-month variation from a real change: only January 2026 is above the upper limit, and August 2024 is below the lower limit |
| Overview, Front Door, Planned Care | Lines named at their end; legends removed | The reader does not have to match colours to a legend |
| Planned Care | 52-week chart labels only the first and last quarter end | A number on every point competes with the line |
| Planned Care | Admitted chart title states the gap (20 points); axis from 30%, said in the subtitle | "The gap widened" was true from start to end but driven by the last quarter; it had narrowed to 13.9 points in between |
| Planned Care | Specialty title shortened to one line | The two-line title pushed the seventh bar behind a scrollbar |
| Front Door | 4-hour subtitle says what the axis measures | The axis had no title |
