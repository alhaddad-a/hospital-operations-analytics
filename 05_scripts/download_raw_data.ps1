# One-off helper: downloads the 65 NHS England files listed in 01_data/README.md into 01_data/raw.
# Run once from the project root:  powershell -ExecutionPolicy Bypass -File .\05_scripts\download_raw_data.ps1
# It is not part of the analysis. All cleaning is done in Power Query.
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$root = Join-Path (Split-Path $PSScriptRoot -Parent) "01_data\raw"
$files = @(
  @("ae","ae_2024_04.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/11/Monthly-AE-April-2024-revised.csv"),
  @("ae","ae_2024_05.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/06/Monthly-AE-May-2024.csv"),
  @("ae","ae_2024_06.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/07/Monthly-AE-June-2024.csv"),
  @("ae","ae_2024_07.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/11/Monthly-AE-July-2024-revised.csv"),
  @("ae","ae_2024_08.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/09/Monthly-AE-August-2024.csv"),
  @("ae","ae_2024_09.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/10/Monthly-AE-September-2024.csv"),
  @("ae","ae_2024_10.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/05/Monthly-AE-October-2024-revised.csv"),
  @("ae","ae_2024_11.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/05/Monthly-AE-November-2024-revised.csv"),
  @("ae","ae_2024_12.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/01/Monthly-AE-December-2024.csv"),
  @("ae","ae_2025_01.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/02/Monthly-AE-January-2025.csv"),
  @("ae","ae_2025_02.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/05/Monthly-AE-February-2025-revised.csv"),
  @("ae","ae_2025_03.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/04/Monthly-AE-March-2025.csv"),
  @("ae","ae_2025_04.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/April-2025-CSV-revised.csv"),
  @("ae","ae_2025_05.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/May-2025-CSV-revised.csv"),
  @("ae","ae_2025_06.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/June-2025-CSV-revised.csv"),
  @("ae","ae_2025_07.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/July-2025-CSV-revised.csv"),
  @("ae","ae_2025_08.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/August-2025-CSV-revised.csv"),
  @("ae","ae_2025_09.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/September-2025-CSV-revised.csv"),
  @("ae","ae_2025_10.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/05/Monthly-AE-October-2025-revised-fly02sk.csv"),
  @("ae","ae_2025_11.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/05/Monthly-AE-Nov-25-CSV-revised.csv"),
  @("ae","ae_2025_12.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/05/Monthly-AE-December-2025-revised-g9Hy6.csv"),
  @("ae","ae_2026_01.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/05/Monthly-AE-January-2026-revised-3dker.csv"),
  @("ae","ae_2026_02.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/03/February-2026-CSV-Dl8t54.csv"),
  @("ae","ae_2026_03.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/05/Monthly-AE-March-2026-revised-flkg42.csv"),
  @("beds","beds_2024_06.xlsx","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/11/Beds-Open-Overnight-Web_File-Q1-2024-25-revised.xlsx"),
  @("beds","beds_2024_09.xlsx","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/11/Beds-Open-Overnight-Web_File-Q2-2024-25.xlsx"),
  @("beds","beds_2024_12.xlsx","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/Beds-Open-Overnight-Web_File-Q3-2024-25-revised.xlsx"),
  @("beds","beds_2025_03.xlsx","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/05/Beds-Open-Overnight-Web_File-Q4-2024-25.xlsx"),
  @("beds","beds_2025_06.xlsx","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/Beds-Open-Overnight-Web_File-Q1-2025-26-revised.xlsx"),
  @("beds","beds_2025_09.xlsx","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/11/Beds-Open-Overnight-Web_File-Q2-2025-26.xlsx"),
  @("beds","beds_2025_12.xlsx","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/02/Beds-Open-Overnight-Web_File-Q3-2025-26.xlsx"),
  @("beds","beds_2026_03.xlsx","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/05/Beds-Open-Overnight-Web_File-Q4-2025-26.xlsx"),
  @("discharge","discharge_2024_04.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-1-CSV-apr24.csv"),
  @("discharge","discharge_2024_05.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-2-CSV-may24.csv"),
  @("discharge","discharge_2024_06.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-3-CSV-jun24.csv"),
  @("discharge","discharge_2024_07.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-4-CSV-jul24.csv"),
  @("discharge","discharge_2024_08.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-5-CSV-aug24.csv"),
  @("discharge","discharge_2024_09.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-6-CSV-sep24.csv"),
  @("discharge","discharge_2024_10.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-7-CSV-oct24.csv"),
  @("discharge","discharge_2024_11.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-8-CSV-nov24.csv"),
  @("discharge","discharge_2024_12.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-9-CSV-dec24.csv"),
  @("discharge","discharge_2025_01.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-10-CSV-jan25.csv"),
  @("discharge","discharge_2025_02.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-11-CSV-feb25.csv"),
  @("discharge","discharge_2025_03.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-12-CSV-mar25.csv"),
  @("discharge","discharge_2025_04.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-1-CSV-apr25v2.csv"),
  @("discharge","discharge_2025_05.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-2-CSV-may25.csv"),
  @("discharge","discharge_2025_06.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-CSV-webfile-June2025v3.csv"),
  @("discharge","discharge_2025_07.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-4-CSV-jul25.csv"),
  @("discharge","discharge_2025_08.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-5-CSV-aug25.csv"),
  @("discharge","discharge_2025_09.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-6-CSV-sep25.csv"),
  @("discharge","discharge_2025_10.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-7-CSV-oct25.csv"),
  @("discharge","discharge_2025_11.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-8-CSV-nov25.csv"),
  @("discharge","discharge_2025_12.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-9-CSV-dec25.csv"),
  @("discharge","discharge_2026_01.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-10-CSV-jan26.csv"),
  @("discharge","discharge_2026_02.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-11-CSV-feb26.csv"),
  @("discharge","discharge_2026_03.csv","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Daily-discharge-sitrep-monthly-data-webfile-12-CSV-mar26-1.csv"),
  @("rtt_zip","rtt_2024_03.zip","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2024/07/Full-CSV-data-file-Mar24-ZIP-3832K-revised.zip"),
  @("rtt_zip","rtt_2024_06.zip","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/02/Full-CSV-data-file-Jun24-ZIP-4M-revised.zip"),
  @("rtt_zip","rtt_2024_09.zip","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/02/Full-CSV-data-file-Sep24-ZIP-4M-revised.zip"),
  @("rtt_zip","rtt_2024_12.zip","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/07/Full-CSV-data-file-Dec24-ZIP-4M-revised.zip"),
  @("rtt_zip","rtt_2025_03.zip","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2025/07/Full-CSV-data-file-Mar25-ZIP-4M-revised.zip"),
  @("rtt_zip","rtt_2025_06.zip","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/02/Full-CSV-data-file-Jun25-ZIP-4M-revised.zip"),
  @("rtt_zip","rtt_2025_09.zip","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/02/Full-CSV-data-file-Sep25-ZIP-4M-revised.zip"),
  @("rtt_zip","rtt_2025_12.zip","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Full-CSV-data-file-Dec25-ZIP-3M-revised.zip"),
  @("rtt_zip","rtt_2026_03.zip","https://www.england.nhs.uk/statistics/wp-content/uploads/sites/2/2026/07/Full-CSV-data-file-Mar26-ZIP-3M-revised.zip")
)
$ok = 0; $failed = @()
foreach ($f in $files) {
  $dir = Join-Path $root $f[0]
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  $out = Join-Path $dir $f[1]
  if (Test-Path $out) { Write-Host "Already there: $($f[1])"; $ok++; continue }
  try {
    Invoke-WebRequest -Uri $f[2] -OutFile $out -UserAgent "Mozilla/5.0" -UseBasicParsing
    $head = (Get-Content $out -TotalCount 3 -ErrorAction SilentlyContinue) -join " "
    if ($head -match "<html") { Remove-Item $out; throw "Got a web page, not a data file" }
    Write-Host "Downloaded: $($f[1])"; $ok++
  } catch { Write-Host "FAILED: $($f[1])  $($_.Exception.Message)" -ForegroundColor Red; $failed += $f[1] }
}
# Unzip the RTT files (Power Query cannot read ZIP files).
# Each ZIP holds one CSV. It is saved as rtt_YYYY_MM.csv, the same name as its ZIP.
$rttDir = Join-Path $root "rtt"
New-Item -ItemType Directory -Force -Path $rttDir | Out-Null
Get-ChildItem (Join-Path $root "rtt_zip") -Filter *.zip -ErrorAction SilentlyContinue | ForEach-Object {
  $target = Join-Path $rttDir ($_.BaseName + ".csv")
  if (Test-Path $target) { Write-Host "Already unzipped: $($_.BaseName).csv"; return }
  $tmp = Join-Path $rttDir "_unzip_tmp"
  Expand-Archive -Path $_.FullName -DestinationPath $tmp -Force
  Get-ChildItem $tmp -Filter *.csv | Select-Object -First 1 | Move-Item -Destination $target
  Remove-Item $tmp -Recurse -Force
  Write-Host "Unzipped: $($_.BaseName).csv"
}
Write-Host ""
Write-Host "Done: $ok of $($files.Count) files."
if ($failed.Count -gt 0) { Write-Host "Failed (download these by hand from 01_data/README.md):" -ForegroundColor Red; $failed | ForEach-Object { Write-Host "  $_" } }
