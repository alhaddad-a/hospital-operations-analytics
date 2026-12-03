# Hospital Operations and Performance Analytics: Analysis

Status: version 1.0. Answers to every question in the scope document's issue tree, with the number that answers it and where it comes from. All figures come from the Power BI model, April 2024 to March 2026. F numbers refer to the findings log (`08_findings_log.md`); A, B, D and R numbers refer to the data quality log (`03_data_quality_log.md`).

Years are financial years. "Acute" means the 118 acute trusts (P1). Trends over time use the stable reporters (P2), so a change in who reports is not read as a change in activity.

---

## The answer in five points

1. **Demand rose a little, but waits for a bed rose much more.** Type 1 attendances rose 2.2% (1.8% without one trust's counting change) and emergency admissions fell 1.0%. Yet 12-hour waits from decision to admit rose 7.3%, to 570,934 in 2025-26.
2. **The problem is getting admitted patients into a bed, and it peaks in winter.** Every December to February is above the yearly average, and January 2026 was the worst month, with 2,307 patients a day waiting 12 hours or more.
3. **Beds are full all year, and about 1 in 7 is held by a patient who no longer needs it.** Occupancy stayed at 92.1%. Delayed patients rose from 12,346 to 12,670 a day because discharges fell 3.4%, not because more patients became ready to leave. Discharges on a Sunday are less than half of those on a Friday.
4. **The national data does not show the trust-level links the directors expect.** Trusts with fuller beds, or more delayed patients, do not have higher 12-hour wait rates. The 12-hour waits are concentrated in a stable group of trusts: the 20 with the most waits hold 44% of them.
5. **Planned care improved while emergency pressure grew.** The waiting list fell 6.8% and 52-week waits fell by 70%. Both March 2026 targets were still missed. Patients who need admission wait longer, and that gap widened.

---

## Branch 1: How did front-door demand change, and where?

| Question | Answer | Evidence |
|---|---|---|
| 1.1 Attendances per month, two years | Acute Type 1: 16,575,867 (2024-25) to 16,937,027 (2025-26), up 2.2%. All types, all providers: 27,976,025 in 2025-26 | KPI 1 (F1) |
| 1.2.1 Type 1 attendances | Up 2.2%. One trust, RWD, changed what it counts from January 2025 and adds 66,104 of the 361,160 rise. Without RWD and RJL, up 1.8% | KPI 1 (F2, A8, A9) |
| 1.2.2 Share admitted | Down from 28.7% to 27.8% of Type 1 attendances, so emergency admissions via A&E fell 1.0% (4,834,202 to 4,786,182). The same without RWD, RJL and RKB | KPI 3, KPI 4 (F3, A10) |
| 1.3 Highest demand months | Demand per day is flat. Every month is between 8% below and 4% above the average of 45,909 a day. The highest is November 2025 (47,752); the lowest are August and January | KPI 1 per day (F4) |
| 1.4 Regions | South West up 4.6%, North West 3.4%, North East and Yorkshire 2.3%, Midlands 2.2% (0.1% without RWD), South East 1.9%, London 1.8%, East of England down 0.5%. Regions add up to the national total | KPI 1 by region |

**Verdict.** The COO is right that more patients arrived (H1 supported), but the rise is small, and it did not lead to more admissions.

---

## Branch 2: Where and when do patients wait longest in A&E?

| Question | Answer | Evidence |
|---|---|---|
| 2.1 4-hour performance | All types, all providers: 73.9% to 74.9%. Best month March 2026 at 77.1%, below the 78% target for that month. All types at the 118 acute trusts: 71.1% to 72.4%, March 2026 74.9% (the figure on the Front Door page). Type 1 at acute trusts 59.0% to 60.6% | KPI 2 (F8) |
| 2.2 12-hour waits per month | 532,318 (2024-25) to 570,934 (2025-26) at acute trusts, up 7.3%. Rate 110.1 to 119.3 per 1,000 emergency admissions. Peak January 2026: 71,513 at acute trusts (71,517 for all providers), 2,307 a day. Low: August 2024 (919 a day) | KPI 5, KPI 6 (F5, F7) |
| 2.3 Faster than attendances? | Yes: 12-hour waits up 7.3%, attendances up 2.2%, admissions down 1.0%. The extra pressure comes after the decision to admit, not at the front door | F5, F6 |
| 2.4 Which trusts, and are they the same? | Highly concentrated. Median trust 108.5 per 1,000, the middle half between 29.5 and 189.2, 16 trusts under 10. The 20 trusts with the most waits hold 43.9% of all waits. 14 of the top 20 by rate are the same in both years (rank correlation about 0.92). Highest in 2025-26: Croydon 546.1, Warrington and Halton 458.9, East Cheshire 420.5 | KPI 6 by trust (F9, F10) |
| Regions | North West 172.4, Midlands 168.5, London 160.4, South East 94.4, South West 88.3, East of England 84.2, North East and Yorkshire 52.8 per 1,000. The Midlands rose 23.6% and the South East 20.7% | KPI 6 by region (F11) |

**Verdict.** H2 supported. H3 supported: every December, January and February is above its year's average.

---

## Branch 3: How full are the beds, and does it link to A&E waits?

| Question | Answer | Evidence |
|---|---|---|
| 3.1 Occupancy per quarter | Acute: 92.1% in both years. Lowest quarter 90.9% (Q2 2024-25), highest 93.0% (Q4 of both years). Beds open, stable trusts, Q4 against Q4: 99,593 to 98,371, down 1.2% | KPI 7, KPI 8 (F12, F14) |
| 3.2 Trusts above 92% and 95% | Q4 2025-26: 74 of 114 acute trusts above 92%, 41 above 95%, highest 99.9%. Q2 2024-25: 21 above 95% | Trusts Over 95% Occupancy (F13) |
| 3.3 Fuller beds, more 12-hour waits? | Not across trusts. 2025-26 correlation 0.07 (rank 0.10). Pooled rate by band: 111.1, 125.0, 125.7; in 2024-25 the bands were 110.9, 123.4, 96.1, so the pattern does not repeat. Change within a trust between years: correlation 0.09 | KPI 6 against KPI 8 (F15, F16) |

Nationally, occupancy and 12-hour waits both peak in Q4 (F17). Across trusts, the fullest are not the ones with the longest waits. Occupancy measured as a quarterly average cannot show the hours when a hospital runs out of beds, so the national data can neither prove nor disprove the link inside a trust.

**Verdict.** H4 not supported across trusts. I expected it to hold, and it did not.

---

## Branch 4: How many beds are held by patients who are ready to leave, and why?

| Question | Answer | Evidence |
|---|---|---|
| 4.1 Patients ready to leave who stayed | Stable trusts: 12,346 a day (2024-25), 12,670 (2025-26), up 2.6%. Patients ready to leave rose only 0.3% (22,235 to 22,304); discharges of them fell 3.4% (9,888 to 9,550 a day). By month, January to March is the highest quarter in both years (February 2026: 13,604). December 2024 was the lowest month (11,663) | KPI 9, KPI 10, KPI 11 (F18, F19) |
| 4.2 Share of occupied beds | 13.7% to 14.1% for the 114 stable trusts; 14.2% in 2025-26 for all 118 acute trusts (approximate, adults against all ages). By trust in 2025-26: median 14.2%, from 2.0% (Croydon) to 26.4% (Morecambe Bay) | KPI 12 (F18, F23) |
| 4.3 Delayed bed days and cost | 426,211 in March 2026, estimated cost £239.5m. August 2025 to March 2026: 3,245,135 bed days, £1.82 billion. Published estimate, not money spent | KPI 13 (F20) |
| 4.4 Main reasons | LOS 14+, 2025-26: capacity 32.9%, interface process 30.4%, hospital process 18.5%, care transfer hub process 12.7%, wellbeing concerns 5.6%. The LOS 7+ series gives the same order | KPI 15 (F22) |
| 4.5 Weekends | Ratio 0.63 (2024-25) and 0.61 (2025-26). 2025-26: Friday 12,082 a day, Sunday 5,576, Monday 8,835 | KPI 14 (F21) |
| 4.6 Delayed share linked to occupancy and 12-hour waits? | No. Correlation with occupancy minus 0.13, with the 12-hour rate 0.10, change within trusts 0.17. Croydon has the highest 12-hour rate and the lowest delayed share | F23 |

**Verdict.** H5 not supported. H6 supported, by a wide margin. H7 partly supported: hospital process is not the largest group, so the test is passed, but capacity outside the hospital is a third of delays, not most of them. Interface and hub delays, which sit between hospital and community, are another 43%.

---

## Branch 5: How did planned-care waiting lists change, and is emergency pressure linked?

| Question | Answer | Evidence |
|---|---|---|
| 5.1 Waiting list per quarter end | Stable trusts: 6,795,695 (March 2024), peak 6,879,993 (June 2024), 6,331,403 (March 2026), down 6.8%. All providers: 7,568,737 to 7,045,510 | KPI 16 (F24) |
| 5.2 Parts of the change | March 2025 to March 2026: completed pathways up 13.3% (1,310,890 to 1,485,152), new periods up 9.5% (1,551,745 to 1,699,119). More patients were treated, faster than referrals grew | KPI 19, KPI 20 (F27) |
| 5.3 18-week share and 52-week waits | 18-week share 56.0% to 64.3% (target 65%; all providers 65.2%, NHS England 65.3%). 52-week waits 293,854 to 88,602, share 4.32% to 1.40% (target under 1%) | KPI 17, KPI 18 (F25) |
| 5.4 Longest waits by specialty | Lowest 18-week shares: oral surgery 54.9%, plastic surgery 56.3%, trauma and orthopaedics 56.8%. Trauma and orthopaedics is also the largest list (622,249) | KPI 17 by specialty (F28) |
| 5.5 Admitted waits linked to beds or A&E? | Admitted pathways wait longer: 18-week share 48.0% against 67.5% non-admitted (March 2026), gap up from 16.7 to 19.6 points. But across trusts there is no link with occupancy (correlation 0.02) or with the 12-hour rate (minus 0.05) | F26, F29 |

**Verdict.** The Director of Planned Care's claim is not supported. H8 rejected: the list fell. H9 supported. H10 not supported.

---

## Hypothesis scorecard

| # | Hypothesis | Prediction | Result | Key evidence |
|---|---|---|---|---|
| H1 | Type 1 attendances in 2025-26 were higher than in 2024-25 | No prediction | Supported | Up 2.2%; 1.8% without RWD and RJL (F1, F2) |
| H2 | 12-hour waits rose faster than attendances | No prediction | Supported | Up 7.3% against 2.2% (F5) |
| H3 | 12-hour waits peak in winter | Expected | Supported | Winter 1,966 a day against 1,564 average in 2025-26 (F7) |
| H4 | Fuller trusts have a higher 12-hour wait rate | Expected | Not supported | Correlation 0.07; bands not consistent between years (F15) |
| H5 | A larger delayed share goes with higher occupancy and 12-hour waits | No prediction | Not supported | Correlations minus 0.13 and 0.10 (F23) |
| H6 | Discharges fall at weekends | Expected | Supported | Ratio 0.61, against a 0.90 test line (F21) |
| H7 | Most delays are capacity outside the hospital, not hospital process | No prediction | Partly supported | Capacity 32.9% is the largest group; hospital process 18.5% (F22) |
| H8 | The waiting list grew | No prediction | Rejected | Down 6.8% (F24) |
| H9 | Admitted pathways wait longer | Expected | Supported | 48.0% against 67.5% within 18 weeks (F26) |
| H10 | Fuller trusts have a lower admitted 18-week share | No prediction | Not supported | Correlation 0.02 (F29) |

One of my four predictions was wrong (H4). I expected bed occupancy to explain the difference between trusts, and it does not.

---

## What the analysis points to

These are not yet recommendations. They are the questions that the recommendations (`11_recommendations.md`) must answer.

- **Where to act on 12-hour waits.** The waits are in a stable group of about 20 trusts. A national average hides them.
- **Discharge, not admission.** Patients ready to leave stayed flat, and discharges fell. Weekend and Monday discharges are the clearest gap.
- **Who owns the delays.** About 63% of long delays are capacity or interface reasons, which the hospital cannot fix on its own.
- **Planned care.** The list is falling. The gap between admitted and non-admitted waits is the part that is getting worse.

---

## Limitations

- **Association, not cause.** All data is aggregated by trust and month, quarter or day. A missing link across trusts does not prove there is no link inside a trust.
- **Quarterly beds.** KH03 occupancy is a quarterly average of a midnight count. It cannot show the hours of the day when A&E waits for a bed.
- **Approximate delayed share.** Delayed patients are adults only; G&A beds include children (assumption 4).
- **12 hours from decision to admit.** Not 12 hours from arrival, which is a different and larger measure that is not in this model.
- **Recording differences.** RWD's Type 1 count, RKB's admissions and RD8's zero 12-hour waits are kept as published. Every finding they touch was tested without them.
- **Bed data quality.** Two values are set to null, 14 missing returns are null, and 3 partial returns are kept and flagged (B8 to B10).
- **RTT months.** Only quarter-end months are in the model. New and completed pathways are one month each and are compared March with March.
- **Delay reasons.** The LOS 14+ series joins two labels in August 2025 (D14). The join looks consistent, but the data owner has not confirmed it.
