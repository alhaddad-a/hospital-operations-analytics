# Memo: Where patients get stuck, and what to do first

**To:** Chief Operating Officer; Director of Integrated Discharge; Director of Planned Care
**From:** Abdullah Alhaddad, Data Analyst
**Subject:** Hospital operations in England, April 2024 to March 2026
**Data:** NHS England official statistics for 118 acute trusts, Open Government Licence v3.0. The three director roles are a portfolio scenario; the data is real.

## The short answer

A&E is not overwhelmed by arrivals. Patients are getting stuck after the decision to admit, and the clearest change behind it is that fewer patients who are ready to leave hospital are discharged each day. The first actions belong to discharge and to a small group of trusts, not to more A&E capacity.

## What happened

| Measure | 2024-25 | 2025-26 | Change |
|---|---:|---:|---:|
| Type 1 A&E attendances | 16,575,867 | 16,937,027 | up 2.2% |
| Emergency admissions via A&E | 4,834,202 | 4,786,182 | down 1.0% |
| 12-hour waits from decision to admit | 532,318 | 570,934 | up 7.3% |
| General and acute bed occupancy | 92.1% | 92.1% | no change |
| Patients ready to leave but still in hospital, a day | 12,346 | 12,670 | up 2.6% |
| Planned care waiting list (March 2024 to March 2026) | 6,795,695 | 6,331,403 | down 6.8% |

Delayed patients rose because discharges of ready patients fell 3.4% while the number of patients ready to leave stayed flat (up 0.3%). About 1 in 7 occupied beds holds a patient who no longer needs to be there. Weekend discharges are about 40% lower than on weekdays: 5,576 a day on Sundays against 12,082 on Fridays.

The 12-hour waits are concentrated. The 20 trusts with the most waits hold 44% of them, and 14 of the 20 highest-rate trusts are the same in both years. They peak from December to February, and October is also high.

## What the data does not support

- **More A&E capacity as the main fix.** Arrivals rose 2.2%, but admissions fell. The extra waiting is for a bed, not for A&E.
- **Full beds as the reason some trusts do worse.** Across trusts, occupancy and the 12-hour wait rate barely move together (correlation 0.07). Trusts with a higher share of beds held by delayed patients do not have more 12-hour waits either (0.10).
- **Emergency pressure growing the waiting list.** The list fell 6.8% while 12-hour waits rose 7.3%, and across trusts fuller beds do not go with longer waits for admitted patients (correlation 0.02).

These are associations across trusts. They do not prove what happens inside any one hospital.

## What to do first

**1. Discharge seven days a week.** *Director of Integrated Discharge.* Set a weekend discharge target for each trust and report it monthly next to delayed patients. Agree a joint plan with community and social care, because capacity outside the hospital (33%) and interface delays (30%) make up 63% of long delays. Scenario: if weekend discharges reached 80% of the weekday level, about 4,000 more ready patients would leave each weekend, if those discharges are new and not moved from Monday.

**2. Focus 12-hour wait support on 20 trusts.** *Chief Operating Officer.* Agree a named plan with each, starting before October. National data does not show why these trusts differ, so each plan starts with a local review of patient flow by ward and by hour. Scenario: halving waits in these 20 trusts would cut national 12-hour waits by about 22%.

**3. Protect admitted planned care.** *Director of Planned Care.* Only 48.0% of patients waiting for admission have waited 18 weeks or less, against 67.5% of those who do not need admission, and the gap widened from 16.7 to 19.6 points. Set a separate target for admitted pathways, and start with trauma and orthopaedics, oral surgery and plastic surgery, which have the lowest 18-week shares. Both March 2026 targets were missed: 64.3% within 18 weeks against 65%, and 1.40% waiting over 52 weeks against under 1%.

## What I could not determine, and the data needed

| Open question | Data needed |
|---|---|
| Why the 20 trusts differ, when beds and delays do not explain it | Hourly or daily bed and flow data inside those trusts |
| Whether Milton Keynes truly has no 12-hour waits in 24 months | Confirmation from the trust's information team |
| Whether the delay reason labels joined in August 2025 are one series | Confirmation from NHS England |
| What drives the admitted waiting gap | Theatre time, day-case rates and staffing by specialty |

Scenarios are simple arithmetic on observed numbers, not forecasts. Full evidence, assumptions and all six recommendations are in `11_recommendations.md`; the interactive report is in `03_powerbi`.
