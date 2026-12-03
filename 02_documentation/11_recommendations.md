# Hospital Operations and Performance Analytics: Recommendations

Status: version 1.0. What the three directors should do next, based on the findings in `08_findings_log.md` and the answers in `09_analysis.md`. F numbers refer to the findings log; A, B, D and R numbers refer to the data quality log.

## How to read this document

Every number carries one of three labels, so a reader can tell what the data shows from what I think it means. The "What to do" parts are my recommendations, built on those numbers.

| Label | Meaning |
|---|---|
| **Observed** | A number taken from the model. It can be checked in the report or the findings log |
| **Assumption** | Something I take to be true that the data cannot show. Each is listed in section 6 |
| **Scenario** | Simple arithmetic on observed numbers: what would change if one thing moved. It is an illustration, not a forecast |

The data is national and totalled by trust and by month, quarter or day. It shows what happened and which measures move together across trusts. It does not prove cause. The recommendations are written with that limit in mind.

---

## 1. The answer in one paragraph

The front door is not where the system broke. Type 1 attendances rose 2.2% and emergency admissions fell 1.0%, but 12-hour waits for a bed rose 7.3% (observed, F1, F3, F5). The pressure sits after the decision to admit, and the clearest change behind it is at the exit: patients ready to leave stayed flat, while the number discharged each day fell 3.4% (observed, F19). Weekend discharges are about 40% lower than weekday discharges, and Sunday's are less than half of Friday's (observed, F21). So the first actions belong to discharge, not to A&E capacity. The 12-hour waits are concentrated in about 20 trusts, mostly the same ones each year (observed, F9), so the effort should go there, not spread across every trust. Planned care is improving, but patients who need a bed are falling further behind (observed, F26).

---

## 2. Summary of recommendations

| # | Recommendation | Owner | Main evidence | Confidence |
|---|---|---|---|---|
| R1 | Make weekend and Monday discharges a standing target | Director of Integrated Discharge | Weekend discharges 0.61 of the weekday level; Monday also low (F21) | High: large, stable gap in both years |
| R2 | Agree a joint plan with community and social care for the two largest delay groups | Director of Integrated Discharge, with community and social care leads | Capacity outside the hospital 32.9% and interface delays 30.4% of long delays (F22) | Medium: reason codes are recorded by trusts and one label join is unconfirmed (D14) |
| R3 | Focus 12-hour wait support on the 20 trusts that hold 44% of the waits | Chief Operating Officer | 20 trusts hold 43.9% of 12-hour waits; 14 of the top 20 are the same in both years (F9, F10) | High for where; low for why, which the data cannot show |
| R4 | Do not treat more A&E capacity as the main fix | Chief Operating Officer | Attendances up 2.2%, admissions down 1.0%, 12-hour waits up 7.3% (F1, F3, F5) | High |
| R5 | Protect admitted planned care, starting with three specialties | Director of Planned Care | Admitted 18-week share 48.0% against 67.5% non-admitted, gap up from 16.7 to 19.6 points (F26); oral surgery, plastic surgery and orthopaedics lowest (F28) | Medium: the cause of the gap is not in this data |
| R6 | Close four data questions before the next report | Analytics lead, with NHS England data owners | RD8 zero 12-hour waits, RWD counting change, delay label join, no hourly bed data (DQ, A8, D14, limitations) | Not a finding: needed to trust R1 to R5 |

---

## 3. Recommendations in detail

### R1. Make weekend and Monday discharges a standing target

**Observed.** In 2025-26, trusts discharged 12,082 ready patients a day on Fridays but 7,741 on Saturdays and 5,576 on Sundays. The weekend average is 0.61 of the weekday average; in 2024-25 it was 0.63 (F21). Monday is also low, at 8,835, so the weekend backlog is not cleared at the start of the week.

**Observed.** Delayed patients rose from 12,346 to 12,670 a day, and the reason is the exit: patients ready to leave rose 0.3%, while discharges of them fell 3.4% (F19).

**What to do.**
- Set a weekend discharge ratio for each trust, and report it every month next to delayed patients.
- Ask the trusts with the lowest ratio what stops weekend discharges: senior review, pharmacy, transport, or community services that do not take patients at weekends.
- Track Monday separately, because a low Monday means the weekend gap carries into the week.

**How to measure.** KPI 14 (Weekend Discharge Ratio) and KPI 11 (Delayed Patients), monthly, for the 114 stable trusts.

**Scenario.** If weekend discharges rose to 0.80 of the weekday average (8,660 a day instead of 6,659), about 4,000 more ready patients would leave each weekend. That is close to a third of the 12,670 patients delayed on an average day. This only helps if the extra discharges are new, not moved from Monday or Tuesday (assumption 1).

**What could prove it wrong.** If the trusts that raise their weekend ratio see no fall in delayed patients after three months, the gap is being moved between days, not closed.

### R2. Agree a joint plan with community and social care for the two largest delay groups

**Observed.** For patients delayed 14 days or more in 2025-26, the reason groups were: capacity outside the hospital 32.9%, interface process 30.4%, hospital process 18.5%, care transfer hub process 12.7% and wellbeing concerns 5.6% (F22). The 7-day series gives the same order.

**Observed.** Capacity and interface together are about 63% of long delays. Hospital process is the third group, not the first.

**What to do.**
- Treat capacity and interface delays as a shared problem. Agree one plan with community health and social care, with a named owner on each side for each reason group.
- Inside the hospital, deal with the 18.5% that is hospital process, because that part the trust can fix alone.
- Show the reason split by trust every month, so each local partnership sees its own picture.

**How to measure.** KPI 15 (Delay Reason Share) by reason group and trust, and KPI 11 (Delayed Patients).

**Scenario.** If the same share of ready patients left each day as in 2024-25 (9,888 of 22,235 a day, 44.5%), about 370 more would leave each day in 2025-26 (9,919 instead of 9,550). Each extra discharge is one fewer delayed patient, so delayed patients would fall by about 370 a day, about 3% of 12,670. The share here comes from the daily averages. The NCTR Discharged % measure gives the same 44.5% for these 114 trusts; the 44.3% sometimes quoted is for all 118 acute trusts.

**Assumption.** The reason codes are recorded the same way in every trust (assumption 2). The joined LOS 14+ label from August 2025 is not yet confirmed by NHS England (D14).

**What could prove it wrong.** If a partnership's capacity and interface delays fall but its delayed patients a day do not, the reason codes are not showing what really keeps patients in hospital.

### R3. Focus 12-hour wait support on the 20 trusts that hold 44% of the waits

**Observed.** In 2025-26 the median acute trust had 108.5 waits of 12 hours or more per 1,000 emergency admissions. The 20 trusts with the most waits hold 43.9% of all 570,934 waits, and 14 of the 20 trusts with the highest rate in 2024-25 are in the top 20 again (F9). The highest rates were Croydon 546.1, Warrington and Halton 458.9, East Cheshire 420.5, Shrewsbury and Telford 405.1 and Epsom and St Helier 383.7 (F10).

**Observed.** Waits peak from December to February in both years, and October is also high (F7).

**Observed.** These trusts are not simply the fullest or the most delayed. Across trusts, occupancy and the 12-hour rate have a correlation of 0.07, and delayed share and the 12-hour rate 0.10 (F15, F23). Croydon has the highest 12-hour rate and the lowest delayed share.

**What to do.**
- Agree a named support plan with each of the 20 trusts, starting before October, not in December.
- Because national data does not show why these trusts differ, start each plan with a short local review of patient flow by ward and by hour. The answer is likely to be different in each trust.
- Report the 20 trusts as a group every month, next to the national figure, so the national average does not hide them.

**How to measure.** KPI 6 (12-Hour DTA Wait Rate) by trust, monthly, with the group's share of national waits.

**Scenario.** If the 20 trusts halved their waits, national 12-hour waits would fall by about 22%, from 570,934 to about 445,600 a year.

**What could prove it wrong.** If the 20 trusts still hold about 44% of national waits after a winter of support, the support is not reaching the cause, and the local reviews need to be repeated.

### R4. Do not treat more A&E capacity as the main fix

**Observed.** Type 1 attendances rose 2.2% (1.8% without one trust's counting change), demand per day stays within 8% of its average in every month, and emergency admissions via A&E fell 1.0% (F1 to F4). Over the same years, 12-hour waits rose 7.3% (F5).

**What this means.** The Chief Operating Officer is right that more patients arrived (H1), but the rise is small and did not become more admissions. The extra waiting happens after the decision to admit. More A&E space would not give those patients a bed.

**What to do.**
- Keep A&E capacity under review, but put new money and staff time into R1 to R3 first.
- Report 4-hour performance next to the 12-hour wait, because 4-hour performance improved (73.9% to 74.9%, F8) while the 12-hour wait got worse. One number alone gives the wrong picture.

**How to measure.** KPI 5 (12-hour waits a day) against KPI 1 (Type 1 attendances a day), both as an index, monthly, as on the Overview page.

**What could prove it wrong.** If 12-hour waits start to rise and fall with attendances month by month, the front door is part of the problem after all, and A&E capacity should move up the list.

### R5. Protect admitted planned care, starting with three specialties

**Observed.** The waiting list at the 117 stable trusts fell 6.8%, from 6,795,695 to 6,331,403, and 52-week waits fell from 4.32% to 1.40% of the list (F24, F25). Both March 2026 targets were missed: the 18-week share was 64.3% against 65%, and the 52-week share 1.40% against under 1%.

**Observed.** Patients who need admission wait longer, and the gap widened. In March 2026, 48.0% of admitted pathways were within 18 weeks, against 67.5% of non-admitted, a gap of 19.6 points, up from 16.7 (F26).

**Observed.** The lowest 18-week shares are oral surgery 54.9%, plastic surgery 56.3% and trauma and orthopaedics 56.8%. Trauma and orthopaedics is also the largest list, at 622,249 pathways (F28).

**Observed.** Trusts with fuller beds do not have longer admitted waits (correlation 0.02, F29). The Director of Planned Care's claim that emergency pressure grows the waiting list is not supported (H8 rejected, H10 not supported).

**What to do.**
- Set a separate target for the admitted 18-week share, so the overall figure does not hide it.
- Start with trauma and orthopaedics, oral surgery and plastic surgery, and look at theatre time and day-case rates in those three first.
- Because full beds do not explain the gap across trusts, ask what does: theatre lists, staffing or the mix of operations. This needs local data that this project does not have.

**How to measure.** KPI 17 (RTT 18-Week Share), admitted and non-admitted, and KPI 18 (52-Week Waits), every quarter end.

**Scenario.** For the 117 stable trusts at the March 2026 list size, meeting the 65% target needs about 41,800 more pathways within 18 weeks, and getting 52-week waits under 1% needs about 25,300 fewer of them (88,602 to under 63,314). For scale, completed pathways in March 2026 were 1,485,152, which is 174,262 more than in March 2025 (F27). That extra activity is about 40,000 a week, so each gap is about one week of it or less, if it went to the right patients (assumption 4).

**What could prove it wrong.** If the admitted 18-week share rises in the three specialties but the national gap to non-admitted patients does not narrow, the cause is wider than these specialties.

### R6. Close four data questions before the next report

These are not findings. They are gaps that limit how far R1 to R5 can be trusted.

| Question | Why it matters | Who to ask |
|---|---|---|
| Milton Keynes (RD8) reports no 12-hour waits in 24 months, with about 26,000 emergency admissions a year | If it is a recording gap, the national total is too low and RD8's rank is wrong | Trust information team |
| What did RWD change in its Type 1 count in January 2025? (A8) | It adds 66,104 of the 361,160 rise in attendances | Trust information team |
| Are the two delay reason labels joined in August 2025 the same series? (D14) | R2 depends on the reason split being stable across the join | NHS England discharge data team |
| Can hourly or daily bed data be added? | Occupancy as a quarterly average of midnight counts cannot show the hours when A&E waits for a bed, so H4 could not be tested inside trusts | Trust or regional operations centre |

---

## 4. What to tell each director

| Director | Their belief | What the data says | What to do |
|---|---|---|---|
| Chief Operating Officer | More patients arrive, so A&E needs more capacity | Partly right: attendances rose 2.2%. But admissions fell, and the extra waiting is after the decision to admit | R3 and R4 |
| Director of Integrated Discharge | Beds are full of patients ready to leave, waiting for care outside the hospital | Right about the size: about 1 in 7 occupied beds, and 63% of long delays are capacity or interface reasons. Not shown across trusts: more delays do not go with more A&E waits | R1 and R2 |
| Director of Planned Care | Emergency pressure takes beds, so waiting lists grow | Not supported: the list fell 6.8% while 12-hour waits rose 7.3%. Admitted patients do wait longer, but not more so in fuller trusts | R5 |

---

## 5. What this project does not recommend

- **More beds as the main answer.** Beds open fell 1.2% and occupancy stayed at 92.1%, but across trusts fuller beds do not go with longer 12-hour waits or longer admitted waits (F14, F15, F29). The data does not support beds as the lever that separates the worst trusts from the rest.
- **One national target for all trusts.** The 12-hour wait rate ranges from under 10 to over 500 per 1,000 admissions. A single national average hides where the problem is.
- **Reading any link as cause.** Where measures move together, such as occupancy and 12-hour waits both peaking in winter (F17), it is a shared pattern, not proof that one drives the other.

---

## 6. Assumptions used in this document

| # | Assumption | Used in | If wrong |
|---|---|---|---|
| 1 | Extra weekend discharges would be new discharges, not moved from early in the week | R1 scenario | The fall in delayed patients would be smaller, possibly close to none |
| 2 | Trusts record delay reasons the same way | R2 | The reason split would show recording habits, not real causes |
| 3 | The 20 trusts with the most waits can cut them without moving the waits to other trusts | R3 scenario | The national fall would be smaller than 22% |
| 4 | The March 2026 waiting list size stays about the same while the targets are chased | R5 scenario | A growing list would need more than 41,800 extra pathways within 18 weeks |
| 5 | Patterns in 2024-25 and 2025-26 continue into 2026-27 | All | The recommendations would need checking against the new year's data |

Each scenario changes one number and keeps the rest of the observed figures as they are. None of them is a forecast.
