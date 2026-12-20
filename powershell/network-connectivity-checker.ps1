
# ==========================================
# NEXUS IT - NETWORK CONNECTIVITY CHECKER
# ==========================================

Clear-Host

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "       NETWORK CONNECTIVITY CHECKER" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan

# 1. NETWORK ADAPTER INFORMATION

Write-Host "`n[ NETWORK ADAPTERS ]" -ForegroundColor Yellow

$Adapters = Get-NetAdapter | Where-Object Status -eq "Up"

if ($Adapters) {
    $Adapters | Format-Table Name, InterfaceDescription, Status -AutoSize
}
else {
    Write-Host "No active network adapters found." -ForegroundColor Red
}

# 2. IP CONFIGURATION

Write-Host "`n[ IP CONFIGURATION ]" -ForegroundColor Yellow

$IPConfig = Get-NetIPConfiguration |
Where-Object { $_.IPv4Address }

foreach ($Interface in $IPConfig) {
    Write-Host "Adapter: $($Interface.InterfaceAlias)"
    Write-Host "IPv4 Address: $($Interface.IPv4Address.IPAddress)"
    Write-Host "Gateway: $($Interface.IPv4DefaultGateway.NextHop)"
    Write-Host "DNS Servers: $($Interface.DNSServer.ServerAddresses -join ', ')"
}

# 3. GATEWAY CONNECTIVITY

Write-Host "`n[ GATEWAY CONNECTIVITY ]" -ForegroundColor Yellow

$Gateway = $IPConfig |
Where-Object IPv4DefaultGateway |
Select-Object -First 1

if ($Gateway) {
    $GatewayIP = $Gateway.IPv4DefaultGateway.NextHop

    if (Test-Connection -ComputerName $GatewayIP -Count 2 -Quiet) {
        Write-Host "Gateway reachable: $GatewayIP" -ForegroundColor Green
    }
    else {
        Write-Host "Gateway unreachable: $GatewayIP" -ForegroundColor Red
    }
}
else {
    Write-Host "No default gateway configured." -ForegroundColor Red
}

# 4. INTERNET CONNECTIVITY

Write-Host "`n[ INTERNET CONNECTIVITY ]" -ForegroundColor Yellow

if (Test-Connection -ComputerName "1.1.1.1" -Count 2 -Quiet) {
    Write-Host "Internet IP connectivity successful." -ForegroundColor Green
}
else {
    Write-Host "Internet IP connectivity failed." -ForegroundColor Red
}

# 5. DNS RESOLUTION

Write-Host "`n[ DNS RESOLUTION ]" -ForegroundColor Yellow

try {
    Resolve-DnsName "example.com" -ErrorAction Stop |
    Select-Object -First 1 Name, Type, IPAddress |
    Format-Table -AutoSize

    Write-Host "DNS resolution successful." -ForegroundColor Green
}
catch {
    Write-Host "DNS resolution failed." -ForegroundColor Red
}

# 6. COMPLETION

Write-Host "`n==========================================" -ForegroundColor Cyan
Write-Host "       NETWORK DIAGNOSTICS COMPLETE" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
