# ============================================
# Activity: PS-09 - Operators
# Project: Infrastructure Monitoring Report
# Version: 1.0
# ============================================

# SECTION 1 - Capacity planning configuration

$CapacityConfig = @{
    VMCount          = 50
    OSDiskGB         = 128
    DataDiskGB       = 256
    MemoryGB         = 16
    MonthlyCostPerVM = 4500
}

# SECTION 2 - Monitoring thresholds

$Thresholds = @{
    CPU    = 85
    Memory = 90
    Disk   = 80
}

# SECTION 3 - Simulated resource utilization

$Metrics = @{
    CPUUsage    = 92
    MemoryUsage = 78
    TotalDiskGB = 512
    UsedDiskGB  = 420
}

# SECTION 4 - Capacity calculations

$TotalOSStorage = $CapacityConfig.VMCount *
                  $CapacityConfig.OSDiskGB

$TotalDataStorage = $CapacityConfig.VMCount *
                    $CapacityConfig.DataDiskGB

$TotalStorage = $TotalOSStorage + $TotalDataStorage

$TotalMemory = $CapacityConfig.VMCount *
               $CapacityConfig.MemoryGB

$MonthlyCost = $CapacityConfig.VMCount *
               $CapacityConfig.MonthlyCostPerVM

$AnnualCost = $MonthlyCost * 12

# SECTION 5 - Disk utilization

$FreeDiskGB = $Metrics.TotalDiskGB -
              $Metrics.UsedDiskGB

$DiskUtilization = (
    $Metrics.UsedDiskGB / $Metrics.TotalDiskGB
) * 100

# SECTION 6 - Threshold comparisons

$CPUAlert = $Metrics.CPUUsage -ge $Thresholds.CPU

$MemoryAlert = $Metrics.MemoryUsage -ge $Thresholds.Memory

$DiskAlert = $DiskUtilization -ge $Thresholds.Disk

# SECTION 7 - Import VM inventory

$ReportPath = Join-Path $PSScriptRoot "..\..\reports"

$InventoryFile = Join-Path $ReportPath "Simulated-VM-Inventory.csv"

$Inventory = @(Import-Csv $InventoryFile -ErrorAction Stop)

# SECTION 8 - VM inventory analysis

$RunningVMs = @(
    $Inventory | Where-Object {
        $_.PowerState -eq "Running"
    }
)

$NonRunningVMs = @(
    $Inventory | Where-Object {
        $_.PowerState -ne "Running"
    }
)

$WindowsVMs = @(
    $Inventory | Where-Object {
        $_.OS -eq "Windows"
    }
)

$LinuxVMs = @(
    $Inventory | Where-Object {
        $_.OS -eq "Linux"
    }
)

$RunningPercentage = [math]::Round(
    ($RunningVMs.Count / $Inventory.Count) * 100, 2
)

# SECTION 9 - Generate report

Write-Host "`n====================================" -ForegroundColor Cyan
Write-Host "INFRASTRUCTURE MONITORING REPORT" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

Write-Host "`nCAPACITY PLANNING" -ForegroundColor Yellow

Write-Host "Planned VMs: $($CapacityConfig.VMCount)"
Write-Host "Total OS Storage: $TotalOSStorage GB"
Write-Host "Total Data Storage: $TotalDataStorage GB"
Write-Host "Combined Storage: $TotalStorage GB"
Write-Host "Total Memory: $TotalMemory GB"
Write-Host "Monthly Cost (INR): $MonthlyCost"
Write-Host "Annual Cost (INR): $AnnualCost"

Write-Host "`nRESOURCE UTILIZATION" -ForegroundColor Yellow

Write-Host "CPU Usage: $($Metrics.CPUUsage)%"
Write-Host "Memory Usage: $($Metrics.MemoryUsage)%"
Write-Host "Disk Utilization: $([math]::Round($DiskUtilization, 2))%"
Write-Host "Free Disk Space: $FreeDiskGB GB"

Write-Host "`nMONITORING ALERTS" -ForegroundColor Yellow

Write-Host "CPU Alert: $CPUAlert"
Write-Host "Memory Alert: $MemoryAlert"
Write-Host "Disk Alert: $DiskAlert"

Write-Host "`nVM INVENTORY SUMMARY" -ForegroundColor Yellow

Write-Host "Total VMs: $($Inventory.Count)"
Write-Host "Running VMs: $($RunningVMs.Count)"
Write-Host "Non-Running VMs: $($NonRunningVMs.Count)"
Write-Host "Windows VMs: $($WindowsVMs.Count)"
Write-Host "Linux VMs: $($LinuxVMs.Count)"
Write-Host "Running Percentage: $RunningPercentage%"

Write-Host "`nReport Date: $(Get-Date)"

Write-Host "Infrastructure analysis completed." -ForegroundColor Green