
# ============================================
# Activity: PS-05 - Data Types
# Project: Cloud Infrastructure Engineer Lab
# Purpose: Infrastructure capacity reporting
# Version: 1.0
# ============================================

# Section 1 - Explicit data types

[string]$EnvironmentName = "Production"
[string]$ResourceGroup = "RG-PRODUCTION"

[int]$VMCount = 10
[int]$OSDiskSizeGB = 128
[int]$DataDiskSizeGB = 256
[int]$MemoryPerVMGB = 16

[double]$AverageCPUUsage = 65.5
[decimal]$EstimatedCostPerVM = 4500.75

[bool]$BackupEnabled = $true
[bool]$MonitoringEnabled = $true

[datetime]$ReportDate = Get-Date

# Section 2 - Capacity calculations

$TotalOSDiskGB = $VMCount * $OSDiskSizeGB
$TotalDataDiskGB = $VMCount * $DataDiskSizeGB

$TotalStorageGB = $TotalOSDiskGB + $TotalDataDiskGB

$TotalMemoryGB = $VMCount * $MemoryPerVMGB

$EstimatedMonthlyCost = $VMCount * $EstimatedCostPerVM

# Section 3 - Simulate CSV data conversion

$ImportedDiskSize = "512"
$ConvertedDiskSize = [int]$ImportedDiskSize

# Section 4 - Display report

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "INFRASTRUCTURE CAPACITY REPORT" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

Write-Host "Environment       : $EnvironmentName"
Write-Host "Resource Group    : $ResourceGroup"
Write-Host "Total VMs         : $VMCount"
Write-Host "Average CPU Usage : $AverageCPUUsage %"
Write-Host "Backup Enabled    : $BackupEnabled"
Write-Host "Monitoring Enabled: $MonitoringEnabled"

Write-Host "`nCAPACITY DETAILS" -ForegroundColor Yellow

Write-Host "Total OS Disk     : $TotalOSDiskGB GB"
Write-Host "Total Data Disk   : $TotalDataDiskGB GB"
Write-Host "Total Storage     : $TotalStorageGB GB"
Write-Host "Total Memory      : $TotalMemoryGB GB"

Write-Host "`nESTIMATED COST" -ForegroundColor Yellow

Write-Host "Monthly Cost      : INR $EstimatedMonthlyCost"

Write-Host "`nDATA TYPE VALIDATION" -ForegroundColor Yellow

Write-Host "VM Count Type     : $($VMCount.GetType().Name)"
Write-Host "CPU Usage Type    : $($AverageCPUUsage.GetType().Name)"
Write-Host "Backup Status Type: $($BackupEnabled.GetType().Name)"
Write-Host "Cost Type         : $($EstimatedMonthlyCost.GetType().Name)"

Write-Host "Imported Type     : $($ImportedDiskSize.GetType().Name)"
Write-Host "Converted Type    : $($ConvertedDiskSize.GetType().Name)"

Write-Host "`nReport Date: $ReportDate"
Write-Host "Report completed." -ForegroundColor Green