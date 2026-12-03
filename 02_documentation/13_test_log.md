# Hospital Operations and Performance Analytics: Test Log

This log records the final checks on the data model and the report. Each check has an expected result, set before the check was run, and the actual result. Data checks were run as DAX queries against the model. Report checks were run in Power BI Desktop by changing the filters and reading the visuals.

## 1. Data checks

| ID | Check | Expected | Actual | Result |
|---|---|---|---|---|
| D1 | Rows per fact table | A&E 4,758; beds 1,478; discharge 86,415; discharge detail 239,857; RTT 146,326 | Same | Pass |
| D2 | Acute trusts in dim_trust | 118 | 118 | Pass |
| D3 | Bed rows flagged (B8, B9, B10) | 19: 2, 14 and 3 | 19: 2, 14 and 3 | Pass |
| D4 | Discharge trust-days flagged (D9, D10, D11) | 1,115; 51; 4 | 1,115; 51; 4 | Pass |
| D5 | Fact rows with no matching trust, date, specialty or RTT part | 0 in every fact table | 0 | Pass |
| D6 | Duplicate keys in dim_trust, dim_date, dim_specialty | 0 | 0 | Pass |
| D7 | Duplicate rows at the table grain (provider and period) for A&E, beds, discharge | 0 | 0 | Pass |
| D8 | Date table | 1 April 2023 to 31 March 2026, no missing days | Same, 0 gaps | Pass |
| D9 | Periods in each fact table | A&E 24 months; beds 8 quarters; discharge 730 days; RTT 9 quarter ends | Same | Pass |
| D10 | Relationships | 12, all many-to-one and single direction; no fact-to-fact joins | Same | Pass |
| D11 | Cleaning steps against the data quality log | Every ID in a step name is in the log; every step the log names exists | 32 of 32; 35 of 35 | Pass |

## 2. Report checks

| ID | Page | Check | Expected | Actual | Result |
|---|---|---|---|---|---|
| R1 | Overview | Financial Year 2024-25 | Cards 16.6M, 532.3K, 92.1%, 12.3K, 6.7M; waiting list "down 1.5% on March 2024"; the other comparison lines say there is no earlier year | First run showed the text "(Blank)" on four cards. Fixed in the four label measures, which now return "no 2023-24 data to compare". Rerun as expected | Pass after fix |
| R2 | Overview | Financial Year 2025-26 | up 2.2%; up 7.3%; no change; up 2.6%; down 5.4% on March 2025 | Same | Pass |
| R3 | Front Door | January 2026 value | 2,307 a day | Tooltips on; DAX gives 2,306.9 | Pass |
| R4 | Front Door | Region London: one dark bar at London's own peak | One dark bar, London's tallest | Same | Pass |
| R5 | Front Door | Click North West bar | Other visuals filter or highlight to North West; table Total 172.4 | Same | Pass |
| R6 | Front Door | Region Midlands: table Total equals the region bar | 168.5 | 168.5 | Pass |
| R7 | Beds, Exit | Trust tables show whole rows and a Total | Beds 92.1% and 99,267; Exit 14.2% and 13,090 | Same | Pass |
| R8 | Data Checks | Not affected by year or region | Cards 0, 0, 19 unchanged | Same | Pass |
| R9 | All pages | Titles stay true when a region is selected | Titles describe what the visual shows | First run failed: titles quoted England figures as fixed text. Fixed with 28 title measures (folder "7 Titles") bound to every page and chart title. Rerun with London and Midlands: every title states that region's own figures (for example London: 389 a day in January 2026; Midlands: 12-hour waits up 19%); the default view shows the reviewed England titles unchanged | Pass after fix |

## 3. Changes made to pass R9

- Page titles and subtitles are blank buttons whose text comes from a measure; chart titles use conditional formatting on the title text.
- The page subtitle names the area ("17 acute trusts in London"), so chart titles do not repeat it.
- The Front Door region chart ignores the Region filter, so it always compares all seven regions.
- Fixed trust counts in subtitles and footers now read "trusts that reported every month (114 in England)", which stays true under a region filter.
- Where a reviewed headline is a judgement that cannot be rebuilt by rule (the region ratio and the specialty headline), the measure keeps it for England in 2025-26 and states a computed fact for any other selection.

## 4. Open issues

None.
