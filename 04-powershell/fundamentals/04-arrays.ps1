# ============================================
# Activity: PS-07 - Arrays and Collections
# Purpose: Enterprise VM Inventory Analysis
# Version: 1.0
# ============================================

# Section 1 - Locate inventory

$ReportPath = Join-Path $PSScriptRoot "..\..\reports"

$InventoryFile = Join-Path $ReportPath "Simulated-VM-Inventory.csv"

# Validate input file

if (-not (Test-Path $InventoryFile)) {
    Write-Host "Inventory file not found." -ForegroundColor Red
    return
}

# Section 2 - Load inventory collection

$Inventory = @(Import-Csv $InventoryFile)

# Section 3 - Infrastructure summary

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "ENTERPRISE VM INVENTORY REPORT" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Write-Host "Total Virtual Machines: $($Inventory.Count)"

# Section 4 - Regional distribution

Write-Host "`nREGIONAL DISTRIBUTION" -ForegroundColor Yellow

$Inventory |
    Group-Object Location |
    Select-Object Name, Count |
    Format-Table -AutoSize

# Section 5 - Operating system distribution

Write-Host "`nOPERATING SYSTEM DISTRIBUTION" -ForegroundColor Yellow

$Inventory |
    Group-Object OS |
    Select-Object Name, Count |
    Format-Table -AutoSize

# Section 6 - Power state distribution

Write-Host "`nPOWER STATE DISTRIBUTION" -ForegroundColor Yellow

$Inventory |
    Group-Object PowerState |
    Select-Object Name, Count |
    Format-Table -AutoSize

# Section 7 - Storage capacity

$DiskSizesGB = @(
    $Inventory | ForEach-Object {
        [long]$_.OSDiskGB
    }
)

$TotalStorageGB = ($DiskSizesGB | Measure-Object -Sum).Sum

Write-Host "`nSTORAGE CAPACITY" -ForegroundColor Yellow

Write-Host "Total OS Disk Capacity: $TotalStorageGB GB"

# Section 8 - Duplicate detection

Write-Host "`nDUPLICATE VM CHECK" -ForegroundColor Yellow

$Duplicates = @(
    $Inventory |
        Group-Object VMName |
        Where-Object { $_.Count -gt 1 }
)

Write-Host "Duplicate VM Name Groups: $($Duplicates.Count)"

# Section 9 - Search for a VM

$TargetVM = "VM-0005"

$SearchResult = @(
    $Inventory |
        Where-Object { $_.VMName -eq $TargetVM }
)

Write-Host "`nVM SEARCH RESULT" -ForegroundColor Yellow

$SearchResult | Format-Table -AutoSize

# Section 10 - Completion

Write-Host "`nReport Date: $(Get-Date)"

Write-Host "Inventory analysis completed." -ForegroundColor Green