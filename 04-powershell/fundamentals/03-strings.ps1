# ============================================
# Activity: PS-06 - Strings
# Project: Cloud Infrastructure Engineer Lab
# Purpose: Azure resource naming automation
# Version: 1.0
# ============================================

# Section 1 - Infrastructure configuration

[string]$EnvironmentName = "Production"
[string]$EnvironmentCode = "PROD"
[string]$ApplicationName = "WEB"
[string]$RegionCode = "CIN"

[int]$InstanceNumber = 1
[int]$DiskSizeGB = 128

[bool]$BackupEnabled = $true

# Section 2 - Normalize string values

$EnvironmentCode = $EnvironmentCode.Trim().ToLower()
$ApplicationName = $ApplicationName.Trim().ToLower()
$RegionCode = $RegionCode.Trim().ToLower()

# Section 3 - Format instance number

$FormattedInstance = "{0:D3}" -f $InstanceNumber

# Section 4 - Generate resource names

$VMName = "vm-$EnvironmentCode-$ApplicationName-$RegionCode-$FormattedInstance"

$ResourceGroup = "rg-$EnvironmentCode-$ApplicationName-$RegionCode"

$VNetName = "vnet-$EnvironmentCode-$RegionCode"

$SubnetName = "snet-$ApplicationName"

$NSGName = "nsg-$EnvironmentCode-$ApplicationName"

$DiskName = "${VMName}-osdisk"

$BackupVault = "rsv-$EnvironmentCode-$RegionCode"

# Section 5 - String validation

$NameLength = $VMName.Length

$PrefixValid = $VMName.StartsWith("vm-")

$EnvironmentPresent = $VMName.Contains($EnvironmentCode)

# Section 6 - Generate report

$Report = @"
========================================
AZURE RESOURCE NAMING REPORT
========================================

Environment     : $EnvironmentName
Virtual Machine : $VMName
Resource Group  : $ResourceGroup
Virtual Network : $VNetName
Subnet          : $SubnetName
Network SG      : $NSGName
OS Disk         : $DiskName
Backup Vault    : $BackupVault

CONFIGURATION DETAILS

Disk Size       : $DiskSizeGB GB
Backup Enabled  : $BackupEnabled

STRING VALIDATION

VM Name Length  : $NameLength
VM Prefix Valid : $PrefixValid
Environment Found: $EnvironmentPresent

Report Date     : $(Get-Date)

========================================
"@

Write-Host $Report -ForegroundColor Cyan

Write-Host "Report completed." -ForegroundColor Green