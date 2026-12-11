# Test-DomainControllerHealth.ps1

# 1. Define configuration
$HealthConfig = @{
    DomainName      = "corp.example.test"
    DomainController = "dc01.corp.example.test"
    EventLookback   = 24
    RequiredShares  = @("SYSVOL", "NETLOGON")
    ExpectedIP = "10.50.10.10"
}

# 2. Discover domain information
$Forest = Get-ADForest
$Domain = Get-ADDomain
$DomainControllers = Get-ADDomainController -Filter *

# 3. Validate critical services

$Services = @(
    "NTDS"
    "DNS"
    "Netlogon"
    "KDC"
    "DFSR"
    "ADWS"
)

$ServiceResults = Get-Service -Name $Services -ErrorAction Stop
$FailedServices = @(
    $ServiceResults |
        Where-Object { $_.Status -ne "Running" }
)
$ServicesHealthy = $FailedServices.Count -eq 0

# 4. Validate required shares
$ShareResults = Get-SmbShare
$MissingShares = @(
    $HealthConfig.RequiredShares |
        Where-Object { $_ -notin $ShareResults.Name }
)

$SharesHealthy = $MissingShares.Count -eq 0

$SrvConfig = @{
    Name        = "_ldap._tcp.dc._msdcs.corp.example.test"
    Type        = "SRV"
    ErrorAction = "Stop"
}

$SrvResults = Resolve-DnsName @SrvConfig
$SrvHealthy = $SrvResults.NameTarget -contains $HealthConfig.DomainController



$DnsConfig = @{
    Name        = $HealthConfig.DomainController
    Type        = "A"
    ErrorAction = "Stop"
}

$DnsResults = Resolve-DnsName @DnsConfig

$DnsHealthy = $DnsResults.IPAddress -contains $HealthConfig.ExpectedIP
# 5. Validate DFSR state
dcdiag /q

$DfsConfig = @{
    Namespace = "root\MicrosoftDFS"
    ClassName = "DfsrReplicatedFolderInfo"
    Filter    = "ReplicatedFolderName='SYSVOL Share'"
}

$DfsResults = Get-CimInstance @DfsConfig |
    Select-Object ReplicatedFolderName, State

$DfsHealthy = ($null -ne $DfsResults) -and
              ($DfsResults.State -eq 4)


# 6. Investigate event logs

$RecoveryFilter = @{
    LogName   = "DFS Replication"
    Id        = @(1206, 4602, 4604)
    StartTime = (Get-Date).AddHours(-$HealthConfig.EventLookback)
}

Get-WinEvent -FilterHashtable $RecoveryFilter |
    Select-Object TimeCreated, Id, Message |
    Format-List

# 7. Determine overall health

dcdiag /test:Advertising
dcdiag /test:SysVolCheck
dcdiag /test:NetLogons

# 8. Return structured results
$HealthReport = [PSCustomObject]@{
    Timestamp       = Get-Date
    Hostname        = $env:COMPUTERNAME
    Forest          = $Forest.Name
    Domain          = $Domain.DNSRoot
    ServicesHealthy = $ServicesHealthy
    FailedServices = @(
    $FailedServices | Select-Object -ExpandProperty Name
)
    SharesHealthy   = $SharesHealthy
    MissingShares   = $MissingShares
    DnsHealthy      = $DnsHealthy
    SrvHealthy      = $SrvHealthy
    DfsHealthy      = $DfsHealthy
}

$HealthReport
