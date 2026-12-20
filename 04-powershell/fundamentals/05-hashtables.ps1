# ============================================
# Activity: PS-08 - Hashtables
# Project: Enterprise VM Configuration
# Version: 1.0
# ============================================

# SECTION 1 - Infrastructure configuration

$VMConfig = [ordered]@{
    VMName        = "VM-PROD-001"
    ResourceGroup = "RG-PRODUCTION"
    Location      = "centralindia"
    VMSize        = "Standard_D4s_v5"
    OS            = "Windows Server 2022"
    OSDiskGB      = 256
    Environment   = "Production"
}

# SECTION 2 - Security configuration

$SecurityConfig = @{
    Encryption      = $true
    PatchManagement = "Automatic"
    DefenderEnabled = $true
}

# SECTION 3 - Backup configuration

$BackupConfig = @{
    Enabled       = $true
    PolicyName    = "Daily-Backup"
    RetentionDays = 30
}

# SECTION 4 - Monitoring configuration

$MonitoringConfig = @{
    Enabled        = $true
    CPUThreshold   = 85
    MemoryThreshold = 90
    DiskThreshold  = 80
}

# SECTION 5 - Azure resource tags

$Tags = @{
    Environment = "Production"
    Application = "Finance"
    Owner       = "Infrastructure-Team"
    CostCenter  = "IT-001"
    ManagedBy   = "Automation"
}

# SECTION 6 - Consolidated nested hashtable

$DeploymentConfig = @{
    Infrastructure = $VMConfig
    Security       = $SecurityConfig
    Backup         = $BackupConfig
    Monitoring     = $MonitoringConfig
    Tags           = $Tags
}

# SECTION 7 - Display infrastructure report

Write-Host "`n====================================" -ForegroundColor Cyan
Write-Host "ENTERPRISE VM CONFIGURATION REPORT" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

Write-Host "`nINFRASTRUCTURE" -ForegroundColor Yellow
$DeploymentConfig.Infrastructure | Format-Table -AutoSize

Write-Host "`nSECURITY" -ForegroundColor Yellow
$DeploymentConfig.Security | Format-Table -AutoSize

Write-Host "`nBACKUP" -ForegroundColor Yellow
$DeploymentConfig.Backup | Format-Table -AutoSize

Write-Host "`nMONITORING" -ForegroundColor Yellow
$DeploymentConfig.Monitoring | Format-Table -AutoSize

Write-Host "`nRESOURCE TAGS" -ForegroundColor Yellow
$DeploymentConfig.Tags | Format-Table -AutoSize

# SECTION 8 - Access nested configuration

Write-Host "`nCONFIGURATION SUMMARY" -ForegroundColor Cyan

Write-Host "VM Name: $($DeploymentConfig.Infrastructure.VMName)"
Write-Host "VM Size: $($DeploymentConfig.Infrastructure.VMSize)"
Write-Host "Backup Enabled: $($DeploymentConfig.Backup.Enabled)"
Write-Host "Backup Retention: $($DeploymentConfig.Backup.RetentionDays) days"
Write-Host "CPU Alert Threshold: $($DeploymentConfig.Monitoring.CPUThreshold)%"
Write-Host "Cost Center: $($DeploymentConfig.Tags.CostCenter)"

# SECTION 9 - Demonstrate PowerShell splatting

$SearchParameters = @{
    Path    = $PSScriptRoot
    Filter  = "*.ps1"
    File    = $true
}

Write-Host "`nAVAILABLE POWERSHELL SCRIPTS" -ForegroundColor Yellow

Get-ChildItem @SearchParameters |
    Select-Object Name, Length |
    Format-Table -AutoSize

# SECTION 10 - Completion

Write-Host "`nConfiguration Groups: $($DeploymentConfig.Count)"
Write-Host "Report Date: $(Get-Date)"

Write-Host "Configuration analysis completed." -ForegroundColor Green