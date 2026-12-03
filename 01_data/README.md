# Data Sources

All files are NHS England official statistics, published under the Open Government Licence. Period: April 2024 to March 2026. Each file is saved under `01_data/raw` with the name shown. The original NHS England file name is kept in the link column. Files in `raw` are never edited: all cleaning happens in Power Query.

To download everything again, run `05_scripts/download_raw_data.ps1` from the project root.

## Folder layout

| Folder | Contents | In Git |
|---|---|---|
| `raw/ae` | A&E monthly CSV files | Yes |
| `raw/beds` | KH03 quarterly Excel files | Yes |
| `raw/discharge` | Discharge sitrep monthly CSV files | Yes |
| `raw/rtt_zip` | RTT full extracts as published (ZIP) | Yes |
| `raw/rtt` | RTT CSV files unzipped from `rtt_zip` | No, about 80 MB each |
| `reference` | Small lookup tables kept by the analyst | Yes |

## File naming rule

Every raw file is named `<source>_<YYYY>_<MM>.<ext>`. `YYYY_MM` is the last month the file covers. For A&E and discharge that is the reporting month. For beds it is the last month of the quarter. For RTT it is the month-end snapshot. All names are lower case with no spaces, so they sort in date order.

Where NHS England has published a revised file, the revised one is listed.

## 1. A&E Attendances and Emergency Admissions (folder `01_data/raw/ae`, 24 CSV files)

Pages: https://www.england.nhs.uk/statistics/statistical-work-areas/ae-waiting-times-and-activity/

| Save as | Month | Link |
|---|---|---|
| ae_2024_04.csv | Apr 2024 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/11/Monthly-AE-April-2024-revised.csv |
| ae_2024_05.csv | May 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/06/Monthly-AE-May-2024.csv |
| ae_2024_06.csv | Jun 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/07/Monthly-AE-June-2024.csv |
| ae_2024_07.csv | Jul 2024 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/11/Monthly-AE-July-2024-revised.csv |
| ae_2024_08.csv | Aug 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/09/Monthly-AE-August-2024.csv |
| ae_2024_09.csv | Sep 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/10/Monthly-AE-September-2024.csv |
| ae_2024_10.csv | Oct 2024 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/05/Monthly-AE-October-2024-revised.csv |
| ae_2024_11.csv | Nov 2024 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/05/Monthly-AE-November-2024-revised.csv |
| ae_2024_12.csv | Dec 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/01/Monthly-AE-December-2024.csv |
| ae_2025_01.csv | Jan 2025 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/02/Monthly-AE-January-2025.csv |
| ae_2025_02.csv | Feb 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/05/Monthly-AE-February-2025-revised.csv |
| ae_2025_03.csv | Mar 2025 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/04/Monthly-AE-March-2025.csv |
| ae_2025_04.csv | Apr 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/April-2025-CSV-revised.csv |
| ae_2025_05.csv | May 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/May-2025-CSV-revised.csv |
| ae_2025_06.csv | Jun 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/June-2025-CSV-revised.csv |
| ae_2025_07.csv | Jul 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/July-2025-CSV-revised.csv |
| ae_2025_08.csv | Aug 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/August-2025-CSV-revised.csv |
| ae_2025_09.csv | Sep 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/September-2025-CSV-revised.csv |
| ae_2025_10.csv | Oct 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/05/Monthly-AE-October-2025-revised-fly02sk.csv |
| ae_2025_11.csv | Nov 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/05/Monthly-AE-Nov-25-CSV-revised.csv |
| ae_2025_12.csv | Dec 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/05/Monthly-AE-December-2025-revised-g9Hy6.csv |
| ae_2026_01.csv | Jan 2026 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/05/Monthly-AE-January-2026-revised-3dker.csv |
| ae_2026_02.csv | Feb 2026 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/03/February-2026-CSV-Dl8t54.csv |
| ae_2026_03.csv | Mar 2026 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/05/Monthly-AE-March-2026-revised-flkg42.csv |

## 2. KH03 Bed Availability and Occupancy, overnight (folder `01_data/raw/beds`, 8 Excel files)

Page: https://www.england.nhs.uk/statistics/statistical-work-areas/bed-availability-and-occupancy/bed-data-overnight/

The CSV time series on this page was uploaded in September 2024 and does not cover this period, so only the quarterly Excel files are used. Also download the KH03 guidance PDF from https://www.england.nhs.uk/statistics/statistical-work-areas/bed-availability-and-occupancy-kh03/

| Save as | Quarter | Link |
|---|---|---|
| beds_2024_06.xlsx | Q1 2024-25 (Apr to Jun 2024, revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/11/Beds-Open-Overnight-Web_File-Q1-2024-25-revised.xlsx |
| beds_2024_09.xlsx | Q2 2024-25 (Jul to Sep 2024) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/11/Beds-Open-Overnight-Web_File-Q2-2024-25.xlsx |
| beds_2024_12.xlsx | Q3 2024-25 (Oct to Dec 2024, revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/Beds-Open-Overnight-Web_File-Q3-2024-25-revised.xlsx |
| beds_2025_03.xlsx | Q4 2024-25 (Jan to Mar 2025) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/05/Beds-Open-Overnight-Web_File-Q4-2024-25.xlsx |
| beds_2025_06.xlsx | Q1 2025-26 (Apr to Jun 2025, revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/Beds-Open-Overnight-Web_File-Q1-2025-26-revised.xlsx |
| beds_2025_09.xlsx | Q2 2025-26 (Jul to Sep 2025) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/Beds-Open-Overnight-Web_File-Q2-2025-26.xlsx |
| beds_2025_12.xlsx | Q3 2025-26 (Oct to Dec 2025) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/02/Beds-Open-Overnight-Web_File-Q3-2025-26.xlsx |
| beds_2026_03.xlsx | Q4 2025-26 (Jan to Mar 2026) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/05/Beds-Open-Overnight-Web_File-Q4-2025-26.xlsx |

## 3. Acute Discharge Situation Report (folder `01_data/raw/discharge`, 24 CSV files)

Page: https://www.england.nhs.uk/statistics/statistical-work-areas/discharge-delays/acute-discharge-situation-report/

| Save as | Month | Link |
|---|---|---|
| discharge_2024_04.csv | Apr 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-1-CSV-apr24.csv |
| discharge_2024_05.csv | May 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-2-CSV-may24.csv |
| discharge_2024_06.csv | Jun 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-3-CSV-jun24.csv |
| discharge_2024_07.csv | Jul 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-4-CSV-jul24.csv |
| discharge_2024_08.csv | Aug 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-5-CSV-aug24.csv |
| discharge_2024_09.csv | Sep 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-6-CSV-sep24.csv |
| discharge_2024_10.csv | Oct 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-7-CSV-oct24.csv |
| discharge_2024_11.csv | Nov 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-8-CSV-nov24.csv |
| discharge_2024_12.csv | Dec 2024 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-9-CSV-dec24.csv |
| discharge_2025_01.csv | Jan 2025 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-10-CSV-jan25.csv |
| discharge_2025_02.csv | Feb 2025 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-11-CSV-feb25.csv |
| discharge_2025_03.csv | Mar 2025 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-12-CSV-mar25.csv |
| discharge_2025_04.csv | Apr 2025 (version 2) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-1-CSV-apr25v2.csv |
| discharge_2025_05.csv | May 2025 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-2-CSV-may25.csv |
| discharge_2025_06.csv | Jun 2025 (version 3) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-CSV-webfile-June2025v3.csv |
| discharge_2025_07.csv | Jul 2025 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-4-CSV-jul25.csv |
| discharge_2025_08.csv | Aug 2025 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-5-CSV-aug25.csv |
| discharge_2025_09.csv | Sep 2025 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-6-CSV-sep25.csv |
| discharge_2025_10.csv | Oct 2025 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-7-CSV-oct25.csv |
| discharge_2025_11.csv | Nov 2025 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-8-CSV-nov25.csv |
| discharge_2025_12.csv | Dec 2025 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-9-CSV-dec25.csv |
| discharge_2026_01.csv | Jan 2026 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-10-CSV-jan26.csv |
| discharge_2026_02.csv | Feb 2026 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-11-CSV-feb26.csv |
| discharge_2026_03.csv | Mar 2026 | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-12-CSV-mar26-1.csv |

## 4. Referral to Treatment Waiting Times, full CSV extract (folders `01_data/raw/rtt_zip` and `01_data/raw/rtt`, 9 files)

Pages: https://www.england.nhs.uk/statistics/statistical-work-areas/rtt-waiting-times/

Each ZIP holds one CSV of about 80 MB with a long publisher name. Unzip it into `raw/rtt` and rename it to match its ZIP, for example `rtt_2024_03.zip` becomes `rtt_2024_03.csv`. The download script does this. Power Query cannot read the ZIP directly. The unzipped CSVs are kept out of Git in `.gitignore`.

| Save as | Month end | Link |
|---|---|---|
| rtt_2024_03.zip | Mar 2024 (revised, opening list) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/07/Full-CSV-data-file-Mar24-ZIP-3832K-revised.zip |
| rtt_2024_06.zip | Jun 2024 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/02/Full-CSV-data-file-Jun24-ZIP-4M-revised.zip |
| rtt_2024_09.zip | Sep 2024 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/02/Full-CSV-data-file-Sep24-ZIP-4M-revised.zip |
| rtt_2024_12.zip | Dec 2024 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/07/Full-CSV-data-file-Dec24-ZIP-4M-revised.zip |
| rtt_2025_03.zip | Mar 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/07/Full-CSV-data-file-Mar25-ZIP-4M-revised.zip |
| rtt_2025_06.zip | Jun 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/02/Full-CSV-data-file-Jun25-ZIP-4M-revised.zip |
| rtt_2025_09.zip | Sep 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/02/Full-CSV-data-file-Sep25-ZIP-4M-revised.zip |
| rtt_2025_12.zip | Dec 2025 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Full-CSV-data-file-Dec25-ZIP-3M-revised.zip |
| rtt_2026_03.zip | Mar 2026 (revised) | https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Full-CSV-data-file-Mar26-ZIP-3M-revised.zip |

## Totals

| Dataset | Files | Approximate size |
|---|---:|---|
| A&E | 24 | under 1 MB |
| Beds | 8 | a few MB |
| Discharge | 24 | about 164 MB, largest file 9.5 MB |
| RTT | 9 | about 32 MB zipped, about 750 MB unzipped |

## Reference tables (folder `01_data/reference`)

| File | Purpose | Data quality log |
|---|---|---|
| ref_trust_merger.csv | Maps old trust codes to the trust that took them over | A5 |
| ref_value_exclusions.csv | Single-day discharge values treated as entry errors | D11 |
