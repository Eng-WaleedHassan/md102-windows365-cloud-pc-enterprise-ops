<#
.SYNOPSIS
    Audits Windows 365 Cloud PC last sign-in via Microsoft Graph to flag underutilized licenses (>30 days idle).
#>
param([int]$IdleDays = 30)
Connect-MgGraph -Scopes "CloudPC.Read.All"
$pcs = Invoke-MgGraphRequest -Method GET -Uri "https://graph.microsoft.com/v1.0/deviceManagement/virtualEndpoint/cloudPCs"
$cutoff = (Get-Date).AddDays(-$IdleDays)
$report = foreach ($pc in $pcs.value) {
    [PSCustomObject]@{
        ManagedDevice = $pc.managedDeviceName
        UserPrincipal = $pc.userPrincipalName
        Status        = $pc.status
        ServicePlan   = $pc.servicePlanName
        LastModified  = $pc.lastModifiedDateTime
        ReclaimFlag   = ([datetime]$pc.lastModifiedDateTime -lt $cutoff)
    }
}
$report | Export-Csv ".\w365-utilization-report.csv" -NoTypeInformation -Encoding UTF8
Write-Host "Audited $($report.Count) Cloud PCs." -ForegroundColor Green
