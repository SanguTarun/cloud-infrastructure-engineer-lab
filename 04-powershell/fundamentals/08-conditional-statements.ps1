# PS-11 - Conditional Statements
# Infrastructure Health Assessment

$Server = @{
    VMName        = "VM-PROD-001"
    CPUUsage      = 92
    MemoryUsage   = 78
    DiskUsage     = 82.03
    BackupEnabled = $false
    PowerState    = "Running"
}

# CPU classification
if ($Server.CPUUsage -ge 95) {
    $CPUStatus = "Critical"
} elseif ($Server.CPUUsage -ge 85) {
    $CPUStatus = "Warning"
} elseif ($Server.CPUUsage -ge 70) {
    $CPUStatus = "Moderate"
} else {
    $CPUStatus = "Healthy"
}

# Memory classification
if ($Server.MemoryUsage -ge 95) {
    $MemoryStatus = "Critical"
} elseif ($Server.MemoryUsage -ge 90) {
    $MemoryStatus = "Warning"
} else {
    $MemoryStatus = "Healthy"
}

# Disk classification
if ($Server.DiskUsage -ge 90) {
    $DiskStatus = "Critical"
} elseif ($Server.DiskUsage -ge 80) {
    $DiskStatus = "Warning"
} else {
    $DiskStatus = "Healthy"
}

# Backup compliance
if ($Server.BackupEnabled) {
    $BackupStatus = "Compliant"
} else {
    $BackupStatus = "Non-Compliant"
}

# Overall health decision
if ("Critical" -in @($CPUStatus, $MemoryStatus, $DiskStatus)) {
    $OverallStatus = "Critical"
} elseif (-not $Server.BackupEnabled) {
    $OverallStatus = "Action Required"
} elseif ("Warning" -in @($CPUStatus, $MemoryStatus, $DiskStatus)) {
    $OverallStatus = "Warning"
} elseif ($CPUStatus -eq "Moderate") {
    $OverallStatus = "Moderate"
} else {
    $OverallStatus = "Healthy"
}

# Power state decision
switch ($Server.PowerState) {
    "Running" {
        $Action = "Verify application health"
    }
    "Stopped" {
        $Action = "Investigate shutdown reason"
    }
    "Deallocated" {
        $Action = "Review operational requirement"
    }
    default {
        $Action = "Investigate unknown power state"
    }
}

# Generate report
Write-Host "`nINFRASTRUCTURE HEALTH REPORT" -ForegroundColor Cyan

Write-Host "VM Name: $($Server.VMName)"
Write-Host "CPU Status: $CPUStatus"
Write-Host "Memory Status: $MemoryStatus"
Write-Host "Disk Status: $DiskStatus"
Write-Host "Backup Status: $BackupStatus"
Write-Host "Overall Status: $OverallStatus"
Write-Host "Power State Action: $Action"

Write-Host "`nAnalysis completed." -ForegroundColor Green