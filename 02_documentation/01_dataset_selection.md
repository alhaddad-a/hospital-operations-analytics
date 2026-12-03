# Hospital Operations and Performance Analytics: Dataset Selection

Status: approved. Dataset chosen: the NHS England hospital flow package (section 1). Data downloaded (see `01_data/README.md`) and profiled (see `03_data_quality_log.md`).

## 1. Decision

Four NHS England collections, joined on the trust code (Org Code), for April 2024 to March 2026.

| # | Dataset | Grain | Verified at source | Role |
|---|---|---|---|---|
| D1 | A&E Attendances and Emergency Admissions | Trust and month | March 2026 CSV: 200 rows, 22 columns | Front-door demand, 4-hour performance, waits for a bed after decision to admit |
| D2 | Bed Availability and Occupancy, KH03 (overnight) | Trust, sector (and specialty) and quarter | Quarterly Excel files; the CSV time series ends before this period | Beds available and occupied |
| D3 | Acute Discharge Situation Report | Trust and day, plus monthly totals | September 2026 CSV: 42,335 rows, 10 columns, 115 providers. CSV files from April 2024; Excel before that | Patients who no longer need a bed, discharges, delay reasons, delayed bed days |
| D4 | Consultant-led Referral to Treatment (RTT) Waiting Times, full CSV extract | Trust, commissioner, specialty, count type and month | September 2026: 183,346 rows, 120 columns, 83 MB unzipped (3.5 MB zipped), 491 providers | Planned-care demand and waits by specialty |

**Why this package.** It is the only real, public option that has demand, waits, capacity and discharge delays for the same organisations and the same months. It allows the whole flow to be tested: patients who cannot leave, then full beds, then patients waiting in A&E for a bed, and the effect on planned care.

**Licence.** Open Government Licence (stated on the A&E page). To confirm on each collection's page before publishing.

### What was verified in each file

**D1 A&E (March 2026 CSV).** Columns: Period, Org Code, Parent Org, Org name; attendances for Type 1, Type 2 and Other A&E department, and booked appointments for each; attendances over 4 hours for the same six groups; patients who waited 4 to 12 hours and 12 hours or more from decision to admit (DTA) to admission; emergency admissions via A&E by type; other emergency admissions.

**D2 KH03.** Each quarterly Excel file has the sheets NHS Trust by Sector, Region by Sector and Occupied by Specialty. Main sheet: Year, Period End, Region Code, Org Code, Org Name, then available, occupied and % occupied beds for Total, General & Acute, Learning Disability, Maternity and Mental Illness (quarterly daily averages). The header is on row 15.

**D3 Discharge (September 2026 CSV).** Long format: Period (day), Level, Region, ICB, Org Code, Org Name, Metric, Metric Type, Metric Group, Value. Levels in one file: National, Region, ICB and PROVIDER. Metrics include:
- daily: patients who no longer meet the criteria to reside, patients discharged, patients remaining in hospital who no longer meet the criteria to reside
- monthly and weekly snapshots: discharges by pathway (0 home with no new support to 3 new care home placement), delay reasons grouped as hospital process, care transfer hub process, interface process, capacity and wellbeing concerns, total delayed bed days, total cost of delayed bed days

The scope covers adults (18 and over) in acute trusts with a Type 1 A&E department, excluding paediatrics, maternity and deceased patients (from the collection page).

**D4 RTT (September 2026 full extract).** Columns: Period, provider parent and provider codes and names, commissioner parent and commissioner codes and names, RTT Part Type and Description, Treatment Function Code and Name, 105 week-band columns (0 to 1 week up to over 104 weeks), Total, Patients with unknown clock start date, Total All. Part types:
- Part_1A Completed Pathways For Admitted Patients
- Part_1B Completed Pathways For Non-Admitted Patients
- Part_2 Incomplete Pathways (the waiting list)
- Part_2A Incomplete Pathways with DTA
- Part_3 New RTT Periods (new referrals)

Treatment functions: 18 named specialties (C_100 General Surgery to C_502 Gynaecology), five "Other" groups (X02 to X06) and C_999 Total.

## 2. Candidates considered and not chosen

| Candidate | Why not chosen |
|---|---|
| New York SPARCS inpatient discharges 2024 (2,196,737 rows) with NY bed capacity, ED by facility and inpatient by facility | Real and patient-level, with length of stay and case mix, but no waiting times, no month in the discharge file, and the datasets cover different periods |
| CMS Timely and Effective Care, Hospital (161,313 rows) | One median ED time per hospital per year; no capacity or monthly pattern |
| MIMIC-IV-ED | Patient-level with times, but needs credentialed access, cannot be shared, and has no bed capacity |
| Generated (synthetic) hospital dataset | Would answer every question, but would be a second synthetic project after Harborview, and the findings would be built into the data |

## 3. Period

April 2024 to March 2026: two full NHS financial years and two winters. The discharge CSV files start in April 2024, which sets the start. RTT is used at quarter ends only, because the waiting list is a snapshot and the monthly files are large: 9 files, March 2024 (the opening list) and then June, September, December and March to March 2026.

## Sources

- A&E Attendances and Emergency Admissions: https://www.england.nhs.uk/statistics/statistical-work-areas/ae-waiting-times-and-activity/
- KH03 overnight beds: https://www.england.nhs.uk/statistics/statistical-work-areas/bed-availability-and-occupancy/bed-data-overnight/
- Acute discharge situation report: https://www.england.nhs.uk/statistics/statistical-work-areas/discharge-delays/acute-discharge-situation-report/
- RTT waiting times: https://www.england.nhs.uk/statistics/statistical-work-areas/rtt-waiting-times/
- SPARCS De-Identified 2024 (not chosen): https://health.data.ny.gov/Health/Hospital-Inpatient-Discharges-SPARCS-De-Identified/sf4k-39ay
- CMS Provider Data Catalog (not chosen): https://data.cms.gov/provider-data
