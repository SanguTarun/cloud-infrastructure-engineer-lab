# PS-12 - Loops
# Enterprise VM Inventory Processing

# Import existing inventory
$InventoryFile = Join-Path $PSScriptRoot `
    "..\..\reports\Simulated-VM-Inventory.csv"

$Inventory = @(Import-Csv $InventoryFile -ErrorAction Stop)

if ($Inventory.Count -eq 0) {
    Write-Host "Inventory is empty" -ForegroundColor Red
    return
}

# SECTION 1 - Foreach loop
# Process all virtual machines

$RunningCount = 0
$StoppedCount = 0
$DeallocatedCount = 0
$UnknownCount = 0
$WindowsCount = 0
$LinuxCount = 0
$TotalStorageGB = 0

foreach ($VM in $Inventory) {

    switch ($VM.PowerState) {
        "Running"     { $RunningCount++ }
        "Stopped"     { $StoppedCount++ }
        "Deallocated" { $DeallocatedCount++ }
        default       { $UnknownCount++ }
    }

    if ($VM.OS -eq "Windows") {
        $WindowsCount++
    } elseif ($VM.OS -eq "Linux") {
        $LinuxCount++
    }

    $TotalStorageGB += [long]$VM.OSDiskGB
}

Write-Host "`nVM INVENTORY SUMMARY" -ForegroundColor Cyan

Write-Host "Total VMs: $($Inventory.Count)"
Write-Host "Running VMs: $RunningCount"
Write-Host "Stopped VMs: $StoppedCount"
Write-Host "Deallocated VMs: $DeallocatedCount"
Write-Host "Unknown Power States: $UnknownCount"
Write-Host "Windows VMs: $WindowsCount"
Write-Host "Linux VMs: $LinuxCount"
Write-Host "Total OS Storage: $TotalStorageGB GB"

# SECTION 2 - For loop
# Display first five virtual machines

Write-Host "`nFIRST FIVE VMs" -ForegroundColor Yellow

for ($i = 0; $i -lt [math]::Min(5, $Inventory.Count); $i++) {
    Write-Host "$($i + 1). $($Inventory[$i].VMName)"
}

# SECTION 3 - While loop
# Simulate three monitoring attempts

Write-Host "`nMONITORING ATTEMPTS" -ForegroundColor Yellow

$Attempt = 1

while ($Attempt -le 3) {
    Write-Host "Monitoring attempt: $Attempt"
    $Attempt++
}

# SECTION 4 - Do-While loop
# Simulate retry attempts

Write-Host "`nRETRY SIMULATION" -ForegroundColor Yellow

$Retry = 1

do {
    Write-Host "Retry attempt: $Retry"
    $Retry++
} while ($Retry -le 3)

# SECTION 5 - Continue
# Skip VMs that are not running

$MaintenanceCount = 0

foreach ($VM in $Inventory) {

    if ($VM.PowerState -ne "Running") {
        continue
    }

    if (($VM.OS -eq "Windows") -and
        ($VM.Location -eq "South India")) {
        $MaintenanceCount++
    }
}

Write-Host "`nMAINTENANCE CANDIDATES" -ForegroundColor Yellow
Write-Host "Potential Candidates: $MaintenanceCount"

# SECTION 6 - Break
# Stop searching once the target VM is found

$TargetVM = "VM-0500"
$Found = $false

Write-Host "`nVM SEARCH" -ForegroundColor Yellow

foreach ($VM in $Inventory) {

    if ($VM.VMName -eq $TargetVM) {
        Write-Host "VM Found: $($VM.VMName)"
        Write-Host "Location: $($VM.Location)"
        Write-Host "Power State: $($VM.PowerState)"
        $Found = $true
        break
    }
}

if (-not $Found) {
    Write-Host "VM not found"
}

Write-Host "`nReport Date: $(Get-Date)"
Write-Host "Inventory processing completed." -ForegroundColor Green