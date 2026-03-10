
# modules/system.ps1

if (-not (Get-Command "Show-ProgressBar" -ErrorAction SilentlyContinue)) {
    . "$PSScriptRoot/../utils/render.ps1"
}

function Show-SystemInfo {
    # CPU
    $cpu = Get-CimInstance Win32_Processor | Measure-Object -Property LoadPercentage -Average | Select-Object -ExpandProperty Average
    
    # RAM
    $os = Get-CimInstance Win32_OperatingSystem
    $totalRam = $os.TotalVisibleMemorySize / 1MB
    $freeRam = $os.FreePhysicalMemory / 1MB
    $usedRam = $totalRam - $freeRam
    $ramPercent = ($usedRam / $totalRam) * 100

    # Disk (C:)
    $disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
    $totalDisk = $disk.Size / 1GB
    $freeDisk = $disk.FreeSpace / 1GB
    $usedDisk = $totalDisk - $freeDisk
    $diskPercent = ($usedDisk / $totalDisk) * 100

    # Network
    $ip = (Get-NetIPAddress -AddressFamily IPv4 -InterfaceAlias "Wi-Fi", "Ethernet" -ErrorAction SilentlyContinue).IPAddress | Select-Object -First 1
    if (-not $ip) {
        $ip = (Get-NetIPAddress -AddressFamily IPv4 -Type Unicast | Where-Object { $_.InterfaceAlias -notmatch "Loopback" }).IPAddress | Select-Object -First 1
    }

    Write-Host "🖥️ 系统状态" -ForegroundColor Magenta
    
    # Render Bars
    $width = 20
    
    # CPU
    $cpuFill = [math]::Round(($cpu / 100) * $width)
    $cpuEmpty = $width - $cpuFill
    $cpuBar = ("█" * $cpuFill) + ("░" * $cpuEmpty)
    Write-Host "CPU:  [$cpuBar] $("{0:N1}" -f $cpu)%" -ForegroundColor Cyan

    # RAM
    $ramFill = [math]::Round(($ramPercent / 100) * $width)
    $ramEmpty = $width - $ramFill
    $ramBar = ("█" * $ramFill) + ("░" * $ramEmpty)
    Write-Host "RAM:  [$ramBar] $("{0:N1}" -f $usedRam)GB / $("{0:N1}" -f $totalRam)GB" -ForegroundColor Green

    # Disk
    $diskFill = [math]::Round(($diskPercent / 100) * $width)
    $diskEmpty = $width - $diskFill
    $diskBar = ("█" * $diskFill) + ("░" * $diskEmpty)
    Write-Host "Disk: [$diskBar] $("{0:N1}" -f $usedDisk)GB / $("{0:N1}" -f $totalDisk)GB" -ForegroundColor Yellow

    if ($ip) {
        Write-Host "IP:   $ip" -ForegroundColor White
    }
    Write-Host ""
}
