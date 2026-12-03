# Hospital Operations and Performance Analytics: Findings Log

Status: version 1.0. Notes on what each KPI showed when it was tested against the hypotheses. They feed the analysis (`09_analysis.md`), the hypothesis results in the scope document, the report titles and the memo. Each finding gives its evidence and what is still open.

All figures come from the model after the data quality fixes, including the second pass (A8 to A10, B8 to B10). Unless a row says otherwise, years are financial years, "acute" means the 118 acute trusts (P1), and trends use the stable reporters (P2).

---

## Branch 1: Front door (KPIs 1, 3, 4)

| # | Finding | Evidence | Still open |
|---|---|---|---|
| F1 | Type 1 attendances rose a little | Acute trusts: 16,575,867 (2024-25) to 16,937,027 (2025-26), up 361,160 or 2.2%. All types, all providers: 27,976,025 in 2025-26 | |
| F2 | Part of that rise is one trust's counting change | RWD went from about 10,000 to about 16,000 Type 1 attendances a month from January 2025 while its admissions stayed flat (A8). RWD adds 66,104 of the 361,160. Without RWD and RJL (A9), growth is 1.8% (16,325,192 to 16,617,901) | Confirm with RWD what changed in January 2025 |
| F3 | Emergency admissions via A&E fell while attendances rose | Acute: 4,834,202 to 4,786,182, down 1.0%. The Type 1 admission rate fell from 28.7% to 27.8%. Without RWD, RJL and RKB (A10) the fall is the same: 4,693,542 to 4,646,581, down 1.0% | Is the lower rate a change in case mix, in same-day emergency care, or in recording? |
| F4 | Demand per day is flat across the year | Acute Type 1 attendances per day ranged from 42,219 (August 2024) to 47,752 (November 2025). Every month is between 8% below and 4% above the 24-month average of 45,909. The low months are August and January, the opposite of the 12-hour wait pattern (F7) | |

Hypotheses: H1 supported (2.2%, and 1.8% without RWD and RJL, both above the 1% line). The COO is right that more patients arrived, but the rise is small and did not turn into more admissions.

---

## Branch 2: Waiting for a bed (KPIs 2, 5, 6)

| # | Finding | Evidence | Still open |
|---|---|---|---|
| F5 | 12-hour waits from decision to admit rose much faster than attendances | Acute: 532,318 to 570,934, up 7.3%, against attendances up 2.2% and admissions down 1.0%. Rate per 1,000 emergency admissions via A&E: 110.1 to 119.3. Without RWD, RJL and RKB: 510,618 to 548,011, also up 7.3% | |
| F6 | The rise is in the wait after the decision to admit, not in the front door | Admissions fell (F3), so the same or fewer patients needed a bed, and more of them waited 12 hours for one | Points to Branches 3 and 4 |
| F7 | 12-hour waits peak in winter | Per day, all providers: winter (December to February) 1,815 against a yearly average of 1,459 in 2024-25; 1,966 against 1,564 in 2025-26. Every winter month is above its yearly average. Highest month: January 2026, 71,517 waits (2,307 a day, 177.9 per 1,000 admissions). Lowest: August 2024, 919 a day | October is also high (1,601 a day in 2024, 1,753 in 2025) |
| F8 | 4-hour performance improved but missed the March 2026 target | All types: 73.9% (2024-25) to 74.9% (2025-26). Best month March 2026 at 77.1%, below the 78% target. Type 1, acute trusts: 59.0% to 60.6% | |
| F9 | 12-hour waits are concentrated in a few trusts, and the same trusts each year | 2025-26: median trust 108.5 per 1,000 admissions, middle half of trusts between 29.5 and 189.2. The 20 trusts with the most waits hold 43.9% of all waits. 14 of the 20 highest-rate trusts in 2024-25 are in the top 20 again in 2025-26; rank correlation between years about 0.92 | |
| F10 | Highest rates in 2025-26 | Croydon (RJ6) 546.1, Warrington and Halton (RWW) 458.9, East Cheshire (RJN) 420.5, Shrewsbury and Telford (RXW) 405.1, Epsom and St Helier (RVR) 383.7 per 1,000 admissions. 16 trusts are under 10 | Rates are shown next to counts, because small trusts move more |
| F11 | Regions differ by more than three times, and two regions rose sharply | 2025-26 rate per 1,000 admissions: North West 172.4, Midlands 168.5, London 160.4, South East 94.4, South West 88.3, East of England 84.2, North East and Yorkshire 52.8. Change on 2024-25: Midlands up 23.6%, South East up 20.7%, East of England up 14.4%, North East and Yorkshire down 8.7% | The Midlands rate includes RKB, whose admissions fell for a recording reason (A10) |
| DQ | Data question, not a finding: one trust reports no 12-hour waits at all | Milton Keynes (RD8) reports 0 in all 24 months with about 26,000 emergency admissions a year. Northumbria (RTF) reports 22 in 2024-25 and 0 in 2025-26 | Real performance or a recording difference? Kept as published and noted on the trust table |

Hypotheses: H2 supported. H3 supported.

---

## Branch 3: Beds (KPIs 7, 8)

| # | Finding | Evidence | Still open |
|---|---|---|---|
| F12 | Bed occupancy is high and did not change between the years | Acute G&A occupancy 92.1% in both years (92.10% and 92.06%). Quarterly, acute: lowest 90.9% (Q2 2024-25), highest 93.0% (Q4 2024-25 and Q4 2025-26) | |
| F13 | About a third of acute trusts run above 95% in winter | Q4 2025-26: 41 of 114 acute trusts with a return above 95%, and 74 above 92%. The highest is 99.9%. Q2 2024-25: 21 above 95% | The 95% and 92% bands are analyst thresholds, not targets |
| F14 | Beds open fell slightly | Stable acute trusts (114), Q4 against Q4: 99,593 to 98,371, down 1,223 or 1.2%. Yearly average: 98,293 to 97,597, down 0.7%. The 2024-25 average is a little low, because RKE's Q3 2024-25 value is blank (B8) and three partial returns are kept (B10), so Q4 against Q4 is the main comparison. 63 trusts down, 46 up, median trust change down 0.6% | Earlier "down 1.9%" came from data errors (B8, B9) and is withdrawn |
| F15 | Across trusts, fuller beds do not go with more 12-hour waits | 2025-26, 118 acute trusts: correlation 0.07 (rank 0.10). Pooled rate by band: up to 92% 111.1 (54 trusts), 92% to 95% 125.0 (30), over 95% 125.7 (34). 2024-25: correlation minus 0.02; bands 110.9, 123.4, 96.1. The band pattern does not repeat between years | |
| F16 | Within a trust, a rise in occupancy goes with only a small rise in 12-hour waits | Change between the two years, 118 trusts: correlation 0.09, about 2.1 more waits per 1,000 admissions for each point of occupancy | |
| F17 | Nationally, occupancy and 12-hour waits peak in the same quarters | Q4 is the highest quarter for occupancy in both years (93.0%) and holds the highest months for 12-hour waits (F7) | A shared winter pattern, not proof that one drives the other |

Hypotheses: H4 not supported across trusts. Both rise in winter, but the trusts with the fullest beds are not the trusts with the longest waits.

---

## Branch 4: Exit (KPIs 9 to 15)

| # | Finding | Evidence | Still open |
|---|---|---|---|
| F18 | About 1 in 7 occupied beds holds a patient who no longer needs to be there | Stable discharge trusts (114): delayed patients 12,346 a day (2024-25), 12,670 (2025-26). Delayed share of occupied G&A beds 13.7% and 14.1% (approximate: adults against all ages) | |
| F19 | Delays grew because fewer ready patients left each day, not because more became ready | Patients no longer meeting the criteria to reside 22,235 to 22,304 a day, up 0.3%. Discharged 9,888 to 9,550 a day, down 3.4%. Discharged share 44.5% to 43.2% (NCTR Discharged %, same 114 trusts; all 118 acute trusts: 44.3% to 42.9%). Check: 22,235 minus 9,888 is 12,347, which matches delayed patients | Why did discharges fall? |
| F20 | Delayed bed days cost an estimated £239.5m in March 2026 | 426,211 delayed bed days in March 2026. August 2025 to March 2026: 3,245,135 bed days, £1.82 billion. Published estimate, not money spent (assumption 8). Only 8 months exist (D5) | |
| F21 | Discharges drop sharply at weekends | Weekend ratio 0.63 (2024-25) and 0.61 (2025-26), far outside the 10% band. 2025-26 daily averages: Friday 12,082, Thursday 11,249, Wednesday 11,229, Tuesday 10,731, Monday 8,835, Saturday 7,741, Sunday 5,576 | Monday is also low, so the weekend backlog is not cleared at once |
| F22 | Capacity outside the hospital is the largest reason group, but not a majority | LOS 14+ series, 2025-26: capacity 32.9%, interface process 30.4%, hospital process 18.5%, care transfer hub process 12.7%, wellbeing concerns 5.6%. LOS 7+ series: 31.1%, 28.8%, 21.5%, 13.2%, 5.4%. Capacity and interface together are about 63% (LOS 14+) and 60% (LOS 7+) | Interface and hub delays sit between hospital and community, so both sides own them |
| F23 | Trusts differ widely in delayed share, and it does not track occupancy or 12-hour waits | 2025-26, 114 trusts: median 14.2%, from 2.0% (RJ6) to 26.4% (RTX). Correlation with occupancy minus 0.13, with the 12-hour rate 0.10. Change between years against change in the 12-hour rate: 0.17. Croydon (RJ6) has the highest 12-hour rate and the lowest delayed share | Approximate share (assumption 4) |

Hypotheses: H5 not supported. H6 supported. H7 partly supported: hospital process is not the largest group, so the test is passed, but capacity alone is a third, not "most".

**Conclusion.** Delays are large and grew a little, because discharges fell while the number of ready patients stayed the same. Across trusts, a larger delayed share does not go with fuller beds or longer A&E waits. National data at trust level cannot show the link the Director of Integrated Discharge expects. It may still exist inside trusts, by ward and by day.

---

## Branch 5: Planned care (KPIs 16 to 20)

| # | Finding | Evidence | Still open |
|---|---|---|---|
| F24 | The waiting list fell | Stable trusts (117): 6,795,695 (March 2024) to 6,331,403 (March 2026), down 464,292 or 6.8%. Peak June 2024 at 6,879,993. All providers: 7,568,737 to 7,045,510 (part of the later fall is RHQ missing, R5) | |
| F25 | Waits got shorter but missed both March 2026 targets | Stable trusts: 18-week share 56.0% to 64.3% (target 65%). All providers 65.2%, NHS England 65.3% with estimates. 52-week waits 293,854 to 88,602; share 4.32% to 1.40% (target under 1%) | |
| F26 | Patients needing admission wait longer, and the gap widened | 18-week share, stable trusts: admitted 41.8% (March 2024) and 48.0% (March 2026); non-admitted 58.5% and 67.5%. The gap grew from 16.7 to 19.6 points | |
| F27 | More patients were treated and more were referred | March 2025 to March 2026, stable trusts: completed pathways 1,310,890 to 1,485,152 (up 13.3%); new periods 1,551,745 to 1,699,119 (up 9.5%). March 2024 is not used for this comparison because Good Friday fell in that month | One month per quarter only; never added across months |
| F28 | Orthopaedics holds the largest list | Stable trusts, March 2026: trauma and orthopaedics 622,249 pathways (18-week share 56.8%, 52-week share 2.45%). Next are the grouped "other medical services" 574,618, then ENT 548,259 (57.8%) and gynaecology 517,965 (60.9%). The lowest 18-week shares are oral surgery 54.9%, plastic surgery 56.3% and trauma and orthopaedics 56.8% | |
| F29 | Fuller beds do not go with longer admitted waits across trusts | March 2026, 113 trusts: occupancy against admitted 18-week share, correlation 0.02. Median admitted share by band: up to 92% 49.1%, 92% to 95% 45.7%, over 95% 47.5%. 12-hour rate against admitted share: minus 0.05 | |

Hypotheses: H8 rejected. H9 supported. H10 not supported.

**Conclusion.** The Director of Planned Care's claim that emergency pressure grows the waiting list is not supported. The list fell by 6.8% while 12-hour waits rose by 7.3%. Admitted patients do wait longer, and the gap widened, but trusts with fuller beds do not have longer admitted waits.

---

## Data quality found during the analysis

The second pass compared each trust with its own median in every source. It found and fixed or flagged:

| ID | What | Effect on findings |
|---|---|---|
| A8, A9 | RWD counting change; RJL April 2024 entry error | F1 and F2 give both figures |
| A10 | RKB admissions recording change | F3 and F5 tested without RKB; same result |
| B8 | RKE available beds 10 times too high; RNU occupied 2 | Q3 2024-25 occupancy moved from 90.8% to 92.3% |
| B9 | 14 all-zero bed returns | Removed a false fall of about 2,500 beds in March 2026 and four trusts from P2 beds |
| B10 | Three partial bed returns | Bed trends compare Q4 with Q4 |

Without the second pass, F14 would have reported beds down 1.9%, and H4 would have been tested on a wrong Q3 2024-25.
