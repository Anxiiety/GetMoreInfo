# PC_Report.ps1 — Report unico hardware/OS (Win10/11)
# Esegui da CMD con:  powershell -NoProfile -ExecutionPolicy Bypass -File "...\PC_Report.ps1"

$ts = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$out = Join-Path $env:USERPROFILE "Desktop\PC_REPORT_$ts.txt"

function Add-Title($title) {
    "============================================================" | Out-File -FilePath $out -Append -Encoding utf8
    $title.ToUpper() | Out-File -FilePath $out -Append -Encoding utf8
    "============================================================" | Out-File -FilePath $out -Append -Encoding utf8
}

# Header
"============================================================" | Out-File $out -Encoding utf8
"  PC INVENTORY REPORT - $ts" | Out-File $out -Append -Encoding utf8
"============================================================" | Out-File $out -Append -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 01 - SYSTEMINFO (usa l’utility di Windows per la parte OS)
Add-Title "SYSTEMINFO"
try { (systeminfo) | Out-File $out -Append -Encoding utf8 } catch { $_ | Out-File $out -Append -Encoding utf8 }
"" | Out-File $out -Append -Encoding utf8

# 02 - CPU
Add-Title "CPU_INFO"
Get-CimInstance Win32_Processor |
  Select-Object Name,NumberOfCores,NumberOfLogicalProcessors,ProcessorId,MaxClockSpeed |
  Format-List | Out-File $out -Append -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 03 - Motherboard
Add-Title "MOTHERBOARD_INFO"
Get-CimInstance Win32_BaseBoard |
  Select-Object Manufacturer,Product,SerialNumber,Version |
  Format-List | Out-File $out -Append -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 04 - BIOS
Add-Title "BIOS_INFO"
Get-CimInstance Win32_BIOS |
  Select-Object Manufacturer,Name,SMBIOSBIOSVersion,SerialNumber,ReleaseDate |
  Format-List | Out-File $out -Append -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 05 - System UUID / Model
Add-Title "SYSTEM_UUID"
Get-CimInstance Win32_ComputerSystemProduct |
  Select-Object Name,IdentifyingNumber,UUID,Vendor |
  Format-List | Out-File $out -Append -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

Add-Title "SYSTEM_MODEL"
Get-CimInstance Win32_ComputerSystem |
  Select-Object Manufacturer,Model,SystemType,TotalPhysicalMemory |
  Format-List | Out-File $out -Append -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 06 - Chassis
Add-Title "CHASSIS_INFO"
Get-CimInstance Win32_SystemEnclosure |
  Select-Object ChassisTypes,SerialNumber,SMBIOSAssetTag |
  Format-List | Out-File $out -Append -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 07 - RAM (moduli)
Add-Title "MEMORY_MODULES"
Get-CimInstance Win32_PhysicalMemory |
  Select-Object BankLabel,Capacity,Manufacturer,PartNumber,SerialNumber,Speed,ConfiguredClockSpeed |
  Format-Table -AutoSize | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 08 - GPU
Add-Title "GPU_INFO"
Get-CimInstance Win32_VideoController |
  Select-Object Name,AdapterRAM,DriverVersion,DriverDate |
  Format-Table -AutoSize | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 09 - Monitors
Add-Title "MONITORS"
Get-CimInstance Win32_DesktopMonitor |
  Select-Object Name,PNPDeviceID,MonitorManufacturer |
  Format-Table -AutoSize | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 10 - Disks / Partitions / Volumes
Add-Title "DISKDRIVE"
Get-CimInstance Win32_DiskDrive |
  Select-Object Model,SerialNumber,Size,InterfaceType,PNPDeviceID,Partitions |
  Format-Table -AutoSize | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

Add-Title "PARTITIONS"
Get-CimInstance Win32_DiskPartition |
  Select-Object Name,Type,Size |
  Format-Table -AutoSize | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

Add-Title "VOLUMES"
Get-CimInstance Win32_LogicalDisk |
  Select-Object Name,FileSystem,Size,FreeSpace,VolumeName |
  Format-Table -AutoSize | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 11 - Network
Add-Title "NETWORK_ADAPTERS"
Get-CimInstance Win32_NetworkAdapter |
  Where-Object { $_.NetEnabled -eq $true } |
  Select-Object Name,MACAddress,Speed,PNPDeviceID |
  Format-Table -AutoSize | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

Add-Title "IPCONFIG"
ipconfig /all | Out-File $out -Append -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

Add-Title "ROUTE_TABLE"
route print | Out-File $out -Append -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

Add-Title "ARP_CACHE"
arp -a | Out-File $out -Append -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 12 - Devices
Add-Title "PNP_ENTITIES"
Get-PnpDevice |
  Select-Object Class,Status,Present,InstanceId,FriendlyName |
  Format-Table -AutoSize | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

Add-Title "AUDIO_DEVICES"
Get-CimInstance Win32_SoundDevice |
  Select-Object Name,Manufacturer,Status |
  Format-Table -AutoSize | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

Add-Title "PRINTERS"
Get-CimInstance Win32_Printer |
  Select-Object Name,DriverName,PortName,Default |
  Format-Table -AutoSize | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

Add-Title "USB_TREE"
Get-CimInstance Win32_USBControllerDevice |
  Select-Object Dependent |
  Format-Table -AutoSize | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 13 - Drivers
Add-Title "DRIVERS"
driverquery /v /fo table | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 14 - Hotfix
Add-Title "HOTFIXES"
Get-CimInstance Win32_QuickFixEngineering |
  Sort-Object InstalledOn -Descending |
  Format-Table -AutoSize | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 15 - Services / Tasks
Add-Title "SERVICES"
sc.exe query type= service state= all | Out-File $out -Append -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

Add-Title "TASKLIST"
tasklist /v /fo table | Out-File $out -Append -Width 4096 -Encoding utf8
"" | Out-File $out -Append -Encoding utf8

# 16 - Power (solo admin)
Add-Title "POWER_REPORTS"
$admin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if ($admin) {
    try { powercfg /energy /duration 30 | Out-File $out -Append -Encoding utf8 } catch { $_ | Out-File $out -Append -Encoding utf8 }
    try { powercfg /batteryreport | Out-File $out -Append -Encoding utf8 } catch { $_ | Out-File $out -Append -Encoding utf8 }
} else {
    "[SKIPPED: eseguire come Amministratore per generare energy/battery report]" | Out-File $out -Append -Encoding utf8
}
"" | Out-File $out -Append -Encoding utf8

# Footer
"============================================================" | Out-File $out -Append -Encoding utf8
"  REPORT COMPLETATO - FILE SALVATO IN: $out" | Out-File $out -Append -Encoding utf8
"============================================================" | Out-File $out -Append -Encoding utf8
Write-Host "`nFatto! Report unico: $out`n"
