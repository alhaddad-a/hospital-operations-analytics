# Hospital Operations and Performance Analytics: Profiling Steps

Goal of this step: load each dataset into Power Query and record what the data really looks like. Do not fix anything yet. Every problem is logged first, then fixed in a later step with a named Power Query step.

## 0. Set up the Power BI file (once)

1. Open Power BI Desktop and save a new file as `03_powerbi/hospital-operations-analytics.pbix`.
2. File > Options and settings > Options:
   - Current File > Data Load: untick **Auto date/time**.
   - Current File > Data Load: untick **Detect column types and headers for unstructured sources**. Power Query then stops guessing types, so you see the raw values.
3. Open Power Query (Home > Transform data).
4. View tab: tick **Column quality**, **Column distribution** and **Column profile**.
5. Click the text at the bottom left, "Column profiling based on top 1000 rows", and choose **Column profiling based on entire data set**. Check it again each time you open Power Query, because it can reset.
6. Create two query groups (right-click in the Queries pane > New Group): **Raw** for the four data queries, **Checks** for test queries. Check queries are deleted or set to not load (right-click > untick Enable load) once their result is logged.

Why reference queries for checks: a check like "group by Org Code" changes the table. Doing it in a separate query (right-click the raw query > Reference) keeps the raw query untouched.

## 1. A&E (folder `01_data/raw/ae`, 24 CSV files)

### Load

1. Home > New Source > More > **Folder** > Connect. Browse to `01_data/raw/ae` > OK.
2. In the file list window, open the **Combine** drop-down and choose **Combine & Transform Data**.
3. In the Combine Files window: File Origin **65001: Unicode (UTF-8)**, Delimiter **Comma**, Data Type Detection **Do not detect data types**. OK.
4. Rename the new query `raw_ae` and move it to the Raw group. Power Query also creates helper queries (Sample File, Parameter, Transform Sample File, Transform File). Leave them as they are.
5. Keep the `Source.Name` column. It tells you which file each row came from.

### Check the headers are the same in all 24 files

Power Query takes the column names from the first file only. If a later file has a different column order, its values land under the wrong name without any error.

1. Home > New Source > More > Folder > `01_data/raw/ae` > **Transform Data** (not Combine).
2. Add Column > Custom Column, name `Header`, formula:
   ```
   Text.Combine(Table.ColumnNames(Table.PromoteHeaders(Csv.Document([Content]))), "|")
   ```
3. Look at the Column distribution of `Header`. **1 distinct value** means all 24 headers are identical. More than 1: filter to see which files differ.
4. Rename the query `chk_ae_headers`, put it in Checks.

### Profile

In `raw_ae`:

1. **Row count:** select any column; the Column profile pane shows Count. Note it.
2. **Rows per month:** Reference `raw_ae` > Transform > Group By `Period`, operation Count Rows. Note the 24 counts. Name the query `chk_ae_rows_per_month`.
3. **Every column:** note Valid, Error and Empty % (Column quality) and Distinct and Unique (Column distribution).
4. **Org Codes:** in `raw_ae`, how many distinct `Org Code` values?
5. **Code with more than one name:** Reference `raw_ae` > select `Org Code` and `Org name` > right-click > Remove Other Columns > Home > Remove Rows > Remove Duplicates > Group By `Org Code`, Count Rows > filter Count greater than 1. Name it `chk_ae_code_names`. Note any codes that appear.
6. **Number columns:** in `raw_ae`, select all the count columns (attendances, over 4hrs, DTA waits, admissions) > Transform > Data Type > **Whole Number**. Look for errors (Column quality shows red). Note the minimum and maximum of each from the Column profile, and any negatives.
7. **Rule check, over 4 hours never above attendances:** Add Column > Custom Column, name `chk_t1`:
   ```
   [Attendances over 4hrs Type 1] > [A&E attendances Type 1]
   ```
   Count the TRUE values. Repeat for Type 2 (`[Attendances over 4hrs Type 2] > [A&E attendances Type 2]`) and for the other department, where the two names differ slightly (`[Attendances over 4hrs Other Department] > [A&E attendances Other A&E Department]`). Delete the check columns afterwards.

### Record

- Total rows and the 24 rows-per-month counts
- Header check result
- Column quality and distribution for each column
- Distinct Org Codes, and any code with more than one name
- Min and max of each number column, any errors or negatives
- TRUE counts from the rule check

## 2. Beds (folder `01_data/raw/beds`, 8 Excel files)

### Load

1. New Source > More > Folder > `01_data/raw/beds` > Combine & Transform Data.
2. In the Combine Files window, Power Query shows the sheets of the first file. Select **NHS Trust by Sector** > OK.
3. Rename the query `raw_beds`, move it to Raw.

### Shape the sample file (needed before profiling)

The sheet has 14 rows of titles and notes above the real header. The fix is made once, in the helper query **Transform Sample File**, and Power Query applies it to all 8 files.

1. Click **Transform Sample File**.
2. Find the row that starts with `Year`, `Period End`, `Region Code`, `Org Code`. Count how many rows sit above it.
3. Home > Remove Rows > **Remove Top Rows**, enter that number.
4. Home > **Use First Row as Headers**.
5. The Excel sheet uses a merged row above the header to say which block is Available, Occupied or % Occupied. That row is gone, so the column names now repeat (Total, General & Acute and so on, three times). Rename each column so the block is in its name, for example `Available Total`, `Available G&A`, `Occupied G&A`, `Pct Occupied G&A`. Leave the empty separator columns as they are for now.
6. Go back to `raw_beds`. Delete the automatic Changed Type step at the bottom if there is one.

### Check every file has the same layout

1. In `raw_beds`, look at the `Year` and `Period End` columns. There should be 8 combinations (2024-25 June, September, December, March; 2025-26 the same).
2. Filter `Year` for any value that is not `2024-25` or `2025-26` (for example `Year`, null or a title). Any such rows mean a file had a different number of title rows. Note which `Source.Name`.

### Profile

1. Row count, and rows per file (Reference > Group By `Source.Name`, Count Rows).
2. Distinct `Org Code` per quarter: Reference `raw_beds` > keep only `Source.Name` and `Org Code` (Remove Other Columns) > Remove Duplicates > Group By `Source.Name`, Count Rows.
3. Is there an England row (`Org Name` = England, empty `Org Code`)? How many?
4. The % Occupied columns: how many cells hold `-`? (Column distribution, or filter.)
5. The separator columns: are they empty in every row?
6. Set the bed columns to **Decimal Number**. Note errors, min and max, and any occupied value above available for the same block (Custom Column check as in A&E).
7. Does every file have the sheet name `NHS Trust by Sector`? If a file used another name, the combine step shows an error for that file.

### Record

- Number of rows to remove at the top, and whether it worked for all 8 files
- Rows per file, distinct Org Codes per quarter
- England rows, `-` counts, separator column result
- Min and max of bed columns, errors, occupied above available

## 3. Discharge (folder `01_data/raw/discharge`, 24 CSV files, 164 MB)

### Load

1. New Source > More > Folder > `01_data/raw/discharge` > Combine & Transform Data.
2. Combine Files window: Delimiter Comma, Data Type Detection **Do not detect data types**.
3. **File Origin:** try **1252: Western European (Windows)** first. In the preview, find a `Metric` name with a dash, for example one starting "Capacity". If the dash shows as a broken character, switch to 65001 UTF-8 and compare. Note which encoding shows it correctly.
4. Rename the query `raw_discharge`, move it to Raw. Loading 164 MB takes a little longer; wait for the row count to finish.

### Profile

1. Row count, and rows per file (Reference > Group By `Source.Name`). Compare with the file sizes: April 2024 is about 4.4 MB and March 2026 about 9.3 MB. Rows per file should show the same jump.
2. `Level`: list the values and their counts.
3. `Metric Type` and `Metric Group`: list the values.
4. **Metrics across months:** Reference `raw_discharge` > Group By two columns, `Metric` and `Source.Name`, Count Rows > then Group By `Metric` alone, Count Rows. The result is the number of months each metric appears in. Note any metric that is not in all 24 months (new or renamed measures).
5. `Period`: this is day/month/year. Set it with Transform > Data Type > **Using Locale** > Date, **English (United Kingdom)**. A plain Date type on a US-style PC would swap day and month, or fail on days above 12. Note errors, the earliest and latest date.
6. `Value`: set to **Decimal Number**. Note errors, empties, min and max, and any negatives.
7. Org Codes at provider level: filter `Level` = PROVIDER, then the distinct count of `Org Code`. Note it, and remove the filter step.
8. `[z]` values in `Region` and `ICB`: note which levels they appear on.

### Record

- Encoding that shows dashes correctly
- Total rows and rows per file
- Level, Metric Type and Metric Group values with counts
- Metrics that are not in all 24 months
- Period errors, earliest and latest date
- Value errors, empties, min, max, negatives
- Distinct provider Org Codes

## 4. RTT waiting times (folder `01_data/raw/rtt`, 9 CSV files, about 750 MB)

This is the heaviest table: about 1.6 million rows and 120 columns. Profiling the entire data set will be slow. Be patient, and close other programs.

### Load

1. New Source > More > Folder > `01_data/raw/rtt` > **Transform Data** (not Combine).
2. Filter the `Extension` column to `.csv` only, so nothing else in the folder is read.
3. Click the double-arrow button in the `Content` column header (Combine Files).
4. Combine Files window: File Origin 65001 UTF-8, Delimiter Comma, Data Type Detection **Do not detect data types**. OK.
5. Rename the query `raw_rtt`, move it to Raw.

### Check the headers

Repeat the header check from A&E on the rtt folder (filter to `.csv` first). 1 distinct header means all 9 files match.

### Profile

Start with the text columns, then the number columns.

1. Row count and rows per file (Group By `Source.Name`).
2. `Period`: 9 values expected.
3. `RTT Part Type` and `RTT Part Description`: list the values and counts.
4. `Treatment Function Code` and `Treatment Function Name`: list the values. Check that each code always has the same name.
5. Distinct `Provider Org Code` and distinct `Commissioner Org Code`.
6. **Empty cells by part type:** Reference `raw_rtt` > filter `RTT Part Type` to one value at a time > look at Column quality for `Gt 00 To 01 Weeks SUM 1`, `Gt 104 Weeks SUM 1`, `Total`, `Patients with unknown clock start date` and `Total All`. Note which columns are empty for which part type. Some part types may not have a week breakdown or a Total.
7. Set `Total`, `Patients with unknown clock start date` and `Total All` to **Whole Number**. Note errors, min, max, negatives.
8. **Total All rule:** Custom Column:
   ```
   (if [Total] = null then 0 else [Total]) + (if [Patients with unknown clock start date] = null then 0 else [Patients with unknown clock start date]) - [Total All]
   ```
   Count the rows where the result is not 0, by part type.
9. **Week columns add up to Total:** Custom Column (this adds all 105 week columns of the row):
   ```
   List.Sum(List.Transform(Record.ToList(Record.SelectFields(_, List.Select(Record.FieldNames(_), each Text.StartsWith(_, "Gt ")))), each if _ = null or _ = "" then 0 else Number.From(_))) - (if [Total] = null then 0 else [Total])
   ```
   Count the rows where the result is not 0, by part type.
10. Delete the check columns after noting the results.

### Record

- Header check result
- Total rows and rows per file
- Part type values and counts
- Treatment function list, and any code with two names
- Distinct providers and commissioners
- Which columns are empty for which part type
- Results of the two sum checks, by part type

## After all four

Save the .pbix. Do not click Close & Apply until the checks are logged. Record the results one dataset at a time, then write the data quality log (`03_data_quality_log.md`). Log only what the profiling shows.
