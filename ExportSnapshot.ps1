param (
    [string]$ExportPath = "C:\SystemSnapshot_$env:COMPUTERNAME"
)

New-Item -ItemType Directory -Path $ExportPath -Force

# System info
Get-ComputerInfo | Out-File "$ExportPath\SystemInfo.txt"

# Hardware and OS details
Get-CimInstance Win32_OperatingSystem | Out-File "$ExportPath\OS.txt"
Get-CimInstance Win32_Processor | Out-File "$ExportPath\CPU.txt"
Get-CimInstance Win32_PhysicalMemory | Out-File "$ExportPath\RAM.txt"
Get-CimInstance Win32_NetworkAdapterConfiguration | Out-File "$ExportPath\Network.txt"
Get-CimInstance Win32_LogicalDisk | Out-File "$ExportPath\Disks.txt"

# Installed applications
Get-CimInstance Win32_Product | Select-Object Name, Version | Out-File "$ExportPath\InstalledApps.txt"

# Services, hotfixes, drivers, processes
Get-Service | Out-File "$ExportPath\Services.txt"
Get-HotFix | Out-File "$ExportPath\Hotfixes.txt"
Get-CimInstance Win32_PnPSignedDriver | Out-File "$ExportPath\Drivers.txt"
Get-Process | Out-File "$ExportPath\Processes.txt"

# Registry snapshot
reg export HKLM "$ExportPath\Registry_HKLM.reg" /y

# Firewall rules
netsh advfirewall firewall show rule name=all > "$ExportPath\FirewallRules.txt"

# GPO report (requires RSAT GroupPolicy module)
$gpoReport = "$ExportPath\GPOReport.html"
Get-GPOReport -All -ReportType Html | Out-File $gpoReport
