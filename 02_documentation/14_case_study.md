# Case Study: Hospital Operations Analytics

Text for the portfolio case-study page, in the same structure as the Harborview Bank page. Every number comes from `08_findings_log.md`, `11_recommendations.md` or `13_test_log.md`.

## Page settings

| Setting | Value |
|---|---|
| Page title | Hospital Operations Power BI Analysis \| Abdullah Alhaddad |
| Address | /projects/hospital-operations-analytics/ |
| Description | A Power BI case study on NHS England open data: 118 acute trusts, four sources, a star schema with five fact tables, and DAX checks |
| Breadcrumb | Projects > Project 05 |
| Previous and next | Project 04 Harborview Bank Analytics; Project 01 SQL Server Data Warehouse |

---

# Hospital Operations Analytics

Hospitals in England report crowded A&E departments, full beds and long waiting lists. Three directors disagreed about where patient flow gets stuck. I tested each claim with two years of NHS England data for 118 acute trusts, built entirely in Power BI.

Buttons:
- Source code on GitHub: `https://github.com/alhaddad-a/hospital-operations-analytics`
- Full report (PDF): `https://github.com/alhaddad-a/hospital-operations-analytics/blob/HEAD/04_outputs/hospital-operations-report.pdf`
- Management memo (PDF): `https://github.com/alhaddad-a/hospital-operations-analytics/blob/HEAD/04_outputs/hospital-operations-management-memo.pdf`

## What the data showed

![Overview page](../04_outputs/screenshots/p1_overview.png)
*Overview page. 12-hour waits for a bed rise above demand every winter. England, April 2024 to March 2026.*

1. **The front door is not the main problem.** Type 1 A&E attendances rose 2.2% and emergency admissions fell 1.0%, but 12-hour waits for a bed rose 7.3%.
2. **The clearest change is at the exit.** Discharges of patients who were ready to leave fell 3.4% a day, while the number ready stayed flat. About 1 in 7 occupied beds holds one of these patients.
3. **The waiting list fell, but not for everyone.** It fell 6.8%, yet only 48.0% of patients who need admission had waited 18 weeks or less, against 67.5% of other patients.

The discharge director's view fits the data best. Beds are full everywhere, but full beds do not explain why some trusts do worse. The first effort belongs to discharge and to a small group of trusts, not to more A&E capacity.

## How it's built

1. **Source files:** 65 published CSV and Excel files from four NHS England collections.
2. **Power Query:** one cleaning path per source, with each step named after the data issue it fixes.
3. **Star schema:** five fact tables at their published grain, four dimension tables and one date table.
4. **DAX and report:** 93 measures and a six-page report whose titles are measures.

## What I built

### Scope first
I wrote ten hypotheses before looking at any values. Each one states the result that would prove it wrong.

### Clean
I logged 42 data issues. 31 are fixed in Power Query and 11 are handled in the model, the measures or the report.

### Model and measure
Each source keeps its own grain (day, month or quarter). They meet through one date table and one trust table.

### Reconcile
Key figures were checked a second way, against published national totals or a different path through the model. A Data Checks page shows the checks inside the report.

## Technologies

- Power BI
- Power Query (M)
- DAX
- Star schema
- Git and GitHub

## Evidence and technical details

**The business question**

I took the role of an analyst in a regional NHS operations team. The data is real; the three directors are a role-play. The Chief Operating Officer believed A&E was overwhelmed by arrivals. The Director of Integrated Discharge believed beds were blocked by patients ready to go home. The Director of Planned Care believed emergency pressure took the beds and grew the waiting list. I turned each claim into a neutral question and a hypothesis that the data could prove wrong. Of ten hypotheses, five were supported, three were not supported, one was partly supported and one was rejected.

**What the data showed**

1. **Waits grew more than three times as fast as demand.** Type 1 attendances went from 16,575,867 to 16,937,027 (up 2.2%). Waits of 12 hours or more from the decision to admit went from 532,318 to 570,934 (up 7.3%). They peak every winter. January 2026 was the worst month, at 2,307 patients a day.
2. **Beds are full, but that does not separate trusts.** General and acute occupancy was 92.1% in both years. Across trusts, occupancy and the 12-hour wait rate barely move together (correlation 0.07).
3. **Discharge slowed.** Patients ready to leave but still in hospital rose from 12,346 to 12,670 a day (up 2.6%). The number becoming ready rose only 0.3%, while discharges of ready patients fell 3.4%. Weekend discharges are about 40% lower than weekday ones. Capacity outside the hospital (32.9%) and handover delays (30.4%) make up 63% of delays of 14 days or more.
4. **12-hour waits are concentrated.** The 20 trusts with the most waits hold 44% of them, and 14 of the 20 highest-rate trusts are the same in both years.
5. **Planned care improved, except for patients who need a bed.** The waiting list fell from 6,795,695 to 6,331,403 (down 6.8%), and 52-week waits fell from 4.3% to 1.4% of the list. Both March 2026 targets were still missed: 64.3% within 18 weeks against 65%, and 1.40% over 52 weeks against under 1%. The gap between admitted and other patients widened from 16.7 to 19.6 points, and fuller beds do not explain it (correlation 0.02).

![Exit page](../04_outputs/screenshots/p4_exit.png)
*Exit page. Sunday discharges are less than half of Friday's, and most long delays sit outside the hospital.*

**Verdict:** patients are stuck after the decision to admit, and the clearest measurable change is slower discharge, not more arrivals.

**Data cleaning in Power Query**

The four collections differ in layout, encoding and naming, and some files changed during the two years. Every issue is logged with how it was found, the rows affected and the fix. Examples:

- The February 2026 A&E file labels its England total row differently from the other 23 files. Filtering on one label would have doubled England's figures for that month.
- 14 bed returns show zero beds in every sector. They are missing submissions, not empty hospitals, so they are set to blank and flagged.
- Two discharge files use a different text encoding, and some metric names contain invisible special spaces. Both would have split one metric into two.
- Some discharge rows are published twice. The copy with a number is kept.
- North Middlesex merged into Royal Free London in January 2025. A reference table maps the old code to the new one, so trends do not break.

**Data model**

A star schema in Import mode. Each fact table keeps the grain it is published at. All 12 relationships are one-to-many and filter in one direction, from dimension to fact.

| Table | Rows | Role |
|---|---:|---|
| fact_ae_monthly | 4,758 | A&E activity and waits, by provider and month |
| fact_beds_quarterly | 1,478 | Beds available and occupied, by trust and quarter |
| fact_discharge_daily | 86,415 | Patients ready to leave and discharged, by trust and day |
| fact_discharge_detail | 239,857 | Delay reasons and bed days, by trust, date and metric |
| fact_rtt_quarterly | 146,326 | Waiting list and waits, by provider, specialty and quarter end |
| dim_date | 1,096 | Marked date table, financial years 2023-24 to 2025-26 |
| dim_trust | 646 | Trusts after mergers, with region and population flags |
| dim_specialty | 23 | Treatment functions |
| dim_rtt_part | 5 | Waiting list count types |

- **Each fact keeps its own grain.** Rolling daily discharge data up to quarters would have lost the weekday pattern behind finding 3.
- **The trust table is a DAX calculated table.** Building it in Power Query would re-read about 750 MB of waiting list files on every refresh.

**DAX measures and validation**

All 93 measures sit in one table. Trusts and regions are compared by rate (per 1,000 admissions) or share, so large trusts do not dominate the rankings. Trend charts use only trusts that reported in every period (114 or 117), so a missing return cannot look like a real change. Page and chart titles are measures, so a title that quotes a number stays true when a region is selected. The Data Checks page shows three model checks with results set in advance (0, 0 and 19). A final test log records 20 data and report checks, all passed.

![Planned Care page](../04_outputs/screenshots/p5_planned_care.png)
*Planned Care page. The waiting list fell 6.8%, but patients needing admission wait longer.*

**Recommendations and limits**

1. **Discharge seven days a week**, planned jointly with community and social care. Scenario: if weekend discharges reached 80% of the weekday level, about 4,000 more ready patients would leave each weekend.
2. **Focus 12-hour wait support on the 20 trusts with the most waits**, starting each with a local review of patient flow. Scenario: halving waits in these trusts would cut national 12-hour waits by about 22%.
3. **Set a separate 18-week target for admitted planned care**, starting with oral surgery, plastic surgery and trauma and orthopaedics.

The data is totalled by trust and period, so links across trusts are associations, not proof of cause. Bed data is a quarterly average of midnight counts and cannot show the hours when A&E waits for a bed. Discharge data covers adults only. The scenarios are simple arithmetic on observed numbers, not forecasts.

Button: See the 42 data problems logged for this project: `https://github.com/alhaddad-a/hospital-operations-analytics/blob/HEAD/02_documentation/03_data_quality_log.md`
