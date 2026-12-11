
# Server Information Script
# Version 2.0

$ComputerName = $env:COMPUTERNAME
$CurrentDate = Get-Date

Write-Host "================================" -ForegroundColor Cyan
Write-Host "SERVER INFORMATION REPORT" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan

Write-Host "Computer Name: $ComputerName"
Write-Host "Current Date: $CurrentDate"

# Operating System Information

Write-Host "`nOPERATING SYSTEM DETAILS" -ForegroundColor Yellow

Get-CimInstance Win32_OperatingSystem |
    Select-Object Caption, Version, LastBootUpTime |
    Format-List

# Hardware Information

Write-Host "`nHARDWARE DETAILS" -ForegroundColor Yellow

Get-CimInstance Win32_ComputerSystem |
    Select-Object Manufacturer, Model,
        NumberOfLogicalProcessors,
        @{Name="RAM_GB";Expression={
            [math]::Round($_.TotalPhysicalMemory / 1GB, 2)
        }} |
    Format-List

# Processor Information

Write-Host "`nPROCESSOR DETAILS" -ForegroundColor Yellow

Get-CimInstance Win32_Processor |
    Select-Object Name, NumberOfCores,
        NumberOfLogicalProcessors,
        VirtualizationFirmwareEnabled |
    Format-List

# Disk Information

Write-Host "`nDISK DETAILS" -ForegroundColor Yellow

Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID,
        @{Name="Total_GB";Expression={
            [math]::Round($_.Size / 1GB, 2)
        }},
        @{Name="Free_GB";Expression={
            [math]::Round($_.FreeSpace / 1GB, 2)
        }} |
    Format-Table -AutoSize

Write-Host "REPORT COMPLETED" -ForegroundColor Green
