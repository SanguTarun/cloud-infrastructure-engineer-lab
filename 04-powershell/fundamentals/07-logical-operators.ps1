# ============================================
# Activity: PS-10 - Logical Operators
# Project: Enterprise Infrastructure Health
# Version: 1.0
# ============================================

# SECTION 1 - Monitoring thresholds

$Thresholds = @{
    CPU    = 85
    Memory = 90
    Disk   = 80
}

# SECTION 2 - Simulated server metrics

$ServerMetrics = @{
    VMName            = "VM-PROD-001"
    CPUUsage          = 92
    MemoryUsage       = 78
    DiskUsage         = 82.03
    BackupEnabled     = $false
    MonitoringEnabled = $true
}

# SECTION 3 - Individual resource alerts

$CPUAlert = $ServerMetrics.CPUUsage -ge $Thresholds.CPU

$MemoryAlert = $ServerMetrics.MemoryUsage -ge $Thresholds.Memory

$DiskAlert = $ServerMetrics.DiskUsage -ge $Thresholds.Disk

# SECTION 4 - Combined monitoring conditions

# AND - Both conditions must be true

$CPUAndMemoryAlert = $CPUAlert -and $MemoryAlert

# OR - At least one condition must be true

$ResourceAlert = $CPUAlert -or $MemoryAlert -or $DiskAlert

# NOT - Identify missing protection

$BackupComplianceIssue = -not $ServerMetrics.BackupEnabled

$MonitoringComplianceIssue = -not $ServerMetrics.MonitoringEnabled

# Combined operational concern

$CombinedRisk = $ResourceAlert -and $BackupComplianceIssue

# Check overall configuration compliance

$ConfigurationCompliant = (
    $ServerMetrics.BackupEnabled -and
    $ServerMetrics.MonitoringEnabled
)

# SECTION 5 - Redundant server simulation

$PrimaryServerRunning = $true
$SecondaryServerRunning = $false

# XOR - Exactly one server is running

$ExactlyOneServerRunning = (
    $PrimaryServerRunning -xor
    $SecondaryServerRunning
)

$BothServersRunning = (
    $PrimaryServerRunning -and
    $SecondaryServerRunning
)

$BothServersDown = (
    (-not $PrimaryServerRunning) -and
    (-not $SecondaryServerRunning)
)

# SECTION 6 - Import existing VM inventory

$ReportPath = Join-Path $PSScriptRoot "..\..\reports"

$InventoryFile = Join-Path $ReportPath "Simulated-VM-Inventory.csv"

$Inventory = @(Import-Csv $InventoryFile -ErrorAction Stop)

# SECTION 7 - Running Windows VMs

$RunningWindowsVMs = @(
    $Inventory | Where-Object {
        ($_.OS -eq "Windows") -and
        ($_.PowerState -eq "Running")
    }
)

# SECTION 8 - Stopped or deallocated VMs

$NonRunningVMs = @(
    $Inventory | Where-Object {
        ($_.PowerState -eq "Stopped") -or
        ($_.PowerState -eq "Deallocated")
    }
)

# SECTION 9 - Regional Linux inventory

$SouthIndiaLinuxVMs = @(
    $Inventory | Where-Object {
        ($_.Location -eq "South India") -and
        ($_.OS -eq "Linux") -and
        ($_.PowerState -eq "Running")
    }
)

# SECTION 10 - VMs outside South India

$OtherRegionVMs = @(
    $Inventory | Where-Object {
        -not ($_.Location -eq "South India")
    }
)

# SECTION 11 - Potential maintenance candidates

$MaintenanceCandidates = @(
    $Inventory | Where-Object {
        ($_.Location -eq "South India") -and
        ($_.OS -eq "Windows") -and
        ($_.PowerState -eq "Running")
    }
)

# SECTION 12 - Generate infrastructure report

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "ENTERPRISE INFRASTRUCTURE HEALTH REPORT" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Write-Host "`nSERVER INFORMATION" -ForegroundColor Yellow

Write-Host "VM Name: $($ServerMetrics.VMName)"
Write-Host "CPU Usage: $($ServerMetrics.CPUUsage)%"
Write-Host "Memory Usage: $($ServerMetrics.MemoryUsage)%"
Write-Host "Disk Usage: $($ServerMetrics.DiskUsage)%"

Write-Host "`nRESOURCE ALERTS" -ForegroundColor Yellow

Write-Host "CPU Alert: $CPUAlert"
Write-Host "Memory Alert: $MemoryAlert"
Write-Host "Disk Alert: $DiskAlert"
Write-Host "CPU AND Memory Alert: $CPUAndMemoryAlert"
Write-Host "Any Resource Alert: $ResourceAlert"

Write-Host "`nCONFIGURATION COMPLIANCE" -ForegroundColor Yellow

Write-Host "Backup Enabled: $($ServerMetrics.BackupEnabled)"
Write-Host "Monitoring Enabled: $($ServerMetrics.MonitoringEnabled)"
Write-Host "Backup Compliance Issue: $BackupComplianceIssue"
Write-Host "Monitoring Compliance Issue: $MonitoringComplianceIssue"
Write-Host "Configuration Compliant: $ConfigurationCompliant"
Write-Host "Resource Alert with Missing Backup: $CombinedRisk"

Write-Host "`nREDUNDANT SERVER STATUS" -ForegroundColor Yellow

Write-Host "Primary Server Running: $PrimaryServerRunning"
Write-Host "Secondary Server Running: $SecondaryServerRunning"
Write-Host "Exactly One Server Running: $ExactlyOneServerRunning"
Write-Host "Both Servers Running: $BothServersRunning"
Write-Host "Both Servers Down: $BothServersDown"

Write-Host "`nVM INVENTORY SUMMARY" -ForegroundColor Yellow

Write-Host "Total VMs: $($Inventory.Count)"
Write-Host "Running Windows VMs: $($RunningWindowsVMs.Count)"
Write-Host "Stopped or Deallocated VMs: $($NonRunningVMs.Count)"
Write-Host "Running Linux VMs in South India: $($SouthIndiaLinuxVMs.Count)"
Write-Host "VMs Outside South India: $($OtherRegionVMs.Count)"

Write-Host "`nPOTENTIAL MAINTENANCE CANDIDATES" -ForegroundColor Yellow

Write-Host "Total Candidates: $($MaintenanceCandidates.Count)"

$MaintenanceCandidates |
    Select-Object -First 10 VMName, Location, OS, PowerState |
    Format-Table -AutoSize

# SECTION 13 - Completion

Write-Host "`nReport Date: $(Get-Date)"

Write-Host "Infrastructure health analysis completed." -ForegroundColor Green