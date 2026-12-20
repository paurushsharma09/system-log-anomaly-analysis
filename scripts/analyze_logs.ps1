# System Log Anomaly Analysis Script
# Extracts failed logins (Event ID 4625) and Critical/Error/Warning System events

$outputDir = "..\sample-logs"
if (-not (Test-Path $outputDir)) { New-Item -ItemType Directory -Path $outputDir | Out-Null }

# Extract Failed Logins (Event ID 4625) from the last 24 hours
$startTime = (Get-Date).AddDays(-1)
Write-Host "Extracting Security anomalies (Event ID 4625)..." -ForegroundColor Cyan

Get-WinEvent -FilterHashtable @{
    LogName   = 'Security'
    Id        = 4625
    StartTime = $startTime
} -ErrorAction SilentlyContinue |
Select-Object TimeCreated, Id, LevelDisplayName, ProviderName, @{Name='Message';Expression={$_.Message -replace "`r`n"," "}} |
Export-Csv -Path "$outputDir\security_anomalies.csv" -NoTypeInformation

# Extract System Critical (1), Error (2), and Warning (3) events from the last 7 days
Write-Host "Extracting System errors and warnings..." -ForegroundColor Cyan

Get-WinEvent -FilterHashtable @{
    LogName   = 'System'
    Level     = 1, 2, 3
    StartTime = (Get-Date).AddDays(-7)
} -ErrorAction SilentlyContinue |
Select-Object -First 50 TimeCreated, Id, LevelDisplayName, ProviderName, @{Name='Message';Expression={$_.Message -replace "`r`n"," "}} |
Export-Csv -Path "$outputDir\system_anomalies.csv" -NoTypeInformation

Write-Host "Done! CSV files saved to $outputDir" -ForegroundColor Green