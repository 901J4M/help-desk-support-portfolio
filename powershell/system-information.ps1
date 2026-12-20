# System Information Collector
# Purpose: Collect basic Windows system and network information.

Write-Host "==================================" -ForegroundColor Cyan
Write-Host "       SYSTEM INFORMATION" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan

# Computer name
Write-Host "`nCOMPUTER NAME" -ForegroundColor Yellow
$env:COMPUTERNAME

# Windows operating system
Write-Host "`nOPERATING SYSTEM" -ForegroundColor Yellow
$os = Get-CimInstance Win32_OperatingSystem
Write-Host "Name: $($os.Caption)"
Write-Host "Version: $($os.Version)"
Write-Host "Architecture: $($os.OSArchitecture)"

# Processor information
Write-Host "`nPROCESSOR" -ForegroundColor Yellow

$cpu = Get-CimInstance Win32_Processor

Write-Host "Name: $($cpu.Name)"
Write-Host "Physical Cores: $($cpu.NumberOfCores)"
Write-Host "Logical Processors: $($cpu.NumberOfLogicalProcessors)"

# Installed memory
Write-Host "`nINSTALLED MEMORY" -ForegroundColor Yellow
$memory = Get-CimInstance Win32_ComputerSystem
"{0:N2} GB RAM" -f ($memory.TotalPhysicalMemory / 1GB)

# Network configuration
Write-Host "`nNETWORK CONFIGURATION" -ForegroundColor Yellow

$network = Get-NetIPConfiguration |
Where-Object { $_.IPv4Address -and $_.IPv4DefaultGateway } |
Select-Object -First 1

if ($network) {
    Write-Host "Adapter: $($network.InterfaceAlias)"
    Write-Host "IPv4 Address: $($network.IPv4Address.IPAddress)"
    Write-Host "Default Gateway: $($network.IPv4DefaultGateway.NextHop)"
    Write-Host "DNS Servers: $($network.DNSServer.ServerAddresses -join ', ')"
}
else {
    Write-Host "No active IPv4 network configuration found." -ForegroundColor Red
}