
# ============================================
# Activity: PS-04 - PowerShell Variables
# Project: Cloud Infrastructure Engineer Lab
# Purpose: Simulate Azure VM configuration
# Version: 1.0
# ============================================

# Section 1 - Infrastructure variables

$VMName = "VM-PROD-001"
$ResourceGroup = "RG-PRODUCTION"
$Location = "centralindia"
$VMSize = "Standard_D2s_v5"
$DiskSizeGB = 128
$OperatingSystem = "Windows Server 2022"
$EnvironmentName = "Production"
$BackupEnabled = $true

# Section 2 - Local environment variables

$ComputerName = $env:COMPUTERNAME
$CurrentUser = $env:USERNAME

# Section 3 - Automatic variables

$PowerShellVersion = $PSVersionTable.PSVersion
$ScriptDirectory = $PSScriptRoot

# Section 4 - Dynamic information

$ReportDate = Get-Date

# Section 5 - Display infrastructure details

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "AZURE VM CONFIGURATION REPORT" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

Write-Host "VM Name         : $VMName"
Write-Host "Resource Group  : $ResourceGroup"
Write-Host "Azure Region    : $Location"
Write-Host "VM Size         : $VMSize"
Write-Host "Disk Size       : $DiskSizeGB GB"
Write-Host "Operating System: $OperatingSystem"
Write-Host "Environment     : $EnvironmentName"
Write-Host "Backup Enabled  : $BackupEnabled"

Write-Host "`nLOCAL EXECUTION DETAILS" -ForegroundColor Yellow

Write-Host "Computer Name   : $ComputerName"
Write-Host "Current User    : $CurrentUser"
Write-Host "PS Version      : $PowerShellVersion"
Write-Host "Script Directory: $ScriptDirectory"
Write-Host "Report Date     : $ReportDate"

Write-Host "`nConfiguration report completed." -ForegroundColor Green