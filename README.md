# System Log Anomaly Analysis

A Windows log-analysis project that identifies unusual security and system events using **Windows Event Viewer** and **PowerShell (`Get-WinEvent`)**, summarizes their timing, and provides actionable remediation steps.

## Objective
Review operating system event logs to detect anomalies (failed logons, unexpected shutdowns, and service/permission errors), organize them into a timeline, and recommend follow-up security and maintenance actions.

## Project Structure
- `scripts/analyze_logs.ps1` — PowerShell script to query and export filtered Security and System anomalies to CSV.
- `sample-logs/` — Exported CSV logs of captured anomalies (`security_anomalies.csv` and `system_anomalies.csv`).
- `screenshots/` — Visual evidence captured from Windows Event Viewer.

## Tools Used
- Windows 10/11 Event Viewer
- PowerShell (`Get-WinEvent` with `-FilterHashtable`)

## How to Run
1. Open PowerShell **as Administrator**.
2. Navigate to the `scripts/` folder:
   ```powershell
   cd scripts
   .\analyze_logs.ps1