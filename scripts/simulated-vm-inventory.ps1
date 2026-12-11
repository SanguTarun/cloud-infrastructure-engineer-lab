
# Simulated Enterprise VM Inventory
# Version 1.0
# Generates 1000 sample VM records

$VMCount = 1000

$ReportPath = Join-Path $PSScriptRoot "..\..\reports"

New-Item -Path $ReportPath -ItemType Directory -Force |
    Out-Null

$OutputFile = Join-Path $ReportPath "Simulated-VM-Inventory.csv"

$Regions = @("Central India", "South India", "East US")
$OperatingSystems = @("Windows", "Linux")
$PowerStates = @("Running", "Stopped", "Deallocated")
$VMSizes = @("Standard_B2s", "Standard_D2s_v5", "Standard_D4s_v5")

Write-Host "Generating VM Inventory..." -ForegroundColor Cyan

$VMInventory = foreach ($i in 1..$VMCount) {

    [PSCustomObject]@{
        VMName        = "VM-{0:D4}" -f $i
        Subscription  = "Lab-Subscription"
        ResourceGroup = "rg-infra-lab"
        Location      = Get-Random -InputObject $Regions
        OS            = Get-Random -InputObject $OperatingSystems
        VMSize        = Get-Random -InputObject $VMSizes
        PowerState    = Get-Random -InputObject $PowerStates
        OSDiskGB      = 128
        Environment   = "Simulation"
        ReportDate    = Get-Date -Format "yyyy-MM-dd"
    }
}

$VMInventory |
    Export-Csv -Path $OutputFile -NoTypeInformation -Encoding UTF8

Write-Host "Inventory Report Completed" -ForegroundColor Green
Write-Host "Total VMs: $($VMInventory.Count)"
Write-Host "Report Location: $OutputFile"
