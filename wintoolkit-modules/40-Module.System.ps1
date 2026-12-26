

# SECTION 5 · SYSTEM — INFORMATION AND STATUS
# Data collection on the operating system, hardware and security services.
# ==============================================================================

# Get-WindowsDisplayVersion is defined in 05-Module.SystemInfo.ps1 (loaded earlier).


function Get-WindowsCompatibility {
    <#
    .SYNOPSIS
        Classifica la compatibilità del sistema operativo a partire dal build number.
    .DESCRIPTION
        Mappa il build number in una categoria logica usata da GUI, banner e messaggi
        di verifica: Windows 11 (build >= 22000), Windows 10 (17763-21999),
        Windows 8.1 (9600), altrimenti Unsupported. Centralizzata qui così la GUI non
        deve interpretare il build number e basta un punto di update per nuove release.
    #>
    param([int]$Build)

    if ($Build -ge 22000) { return 'Windows11' }
    if ($Build -ge 17763) { return 'Windows10' }
    if ($Build -eq 9600)   { return 'Windows81' }
    return 'Unsupported'
}


function Get-SystemInfo {
    if ($Global:SystemInfoCache) { return $Global:SystemInfoCache }
    try {
        $osInfo = Get-CimInstance Win32_OperatingSystem
        $computerInfo = Get-CimInstance Win32_ComputerSystem
        $diskInfo = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
        $build = [int]$osInfo.BuildNumber
        $ver = Get-WindowsDisplayVersion -Build $build

        $Global:SystemInfoCache = @{
            ProductName    = $osInfo.Caption -replace 'Microsoft ', ''
            BuildNumber    = $build
            DisplayVersion = $ver
            Compatibility  = Get-WindowsCompatibility -Build $build
            Architecture   = $osInfo.OSArchitecture
            ComputerName   = $computerInfo.Name
            TotalRAM       = [Math]::Round($computerInfo.TotalPhysicalMemory / 1GB, 2)
            TotalDisk      = [Math]::Round($diskInfo.Size / 1GB, 0)
            FreeDisk       = [Math]::Round($diskInfo.FreeSpace / 1GB, 0)
            FreePercentage = [Math]::Round(($diskInfo.FreeSpace / $diskInfo.Size) * 100, 0)
        }
        return $Global:SystemInfoCache
    }
    catch { return $null }
}


function Convert-BitlockerStatusToKey {
    param([string]$StatusText)

    if ([string]::IsNullOrWhiteSpace($StatusText)) { return 'bitlocker.status.notConfigured' }

    $normalized = $StatusText.Trim().ToLowerInvariant()
    if ($normalized -match 'decritt|decrypt') { return 'bitlocker.status.decrypting' }
    if ($normalized -match 'crittografia in corso|encrypt') { return 'bitlocker.status.encrypting' }
    if ($normalized -match 'sospes|suspend') { return 'bitlocker.status.suspended' }
    if ($normalized -match 'non configur|not configured') { return 'bitlocker.status.notConfigured' }
    if ($normalized -match 'disattiv|protection off|off|disabled') { return 'bitlocker.status.off' }
    if ($normalized -match 'attiv|protection on|on|enabled') { return 'bitlocker.status.on' }

    return 'bitlocker.status.unknown'
}


function Get-BitlockerStatus {
    param([switch]$Key)

    try {
        $out = & manage-bde -status C: 2>&1
        $statusText = $null
        if ($out -match "(?im)^\s*(Stato protezione|Protection Status):\s*(.*)$") {
            $statusText = $matches[2].Trim()
        }

        $statusKey = Convert-BitlockerStatusToKey -StatusText $statusText
        if ($Key) { return $statusKey }
        return (Get-SourceTextLoc $statusKey)
    }
    catch {
        if ($Key) { return 'bitlocker.status.off' }
        return (Get-SourceTextLoc 'bitlocker.status.off')
    }
}


function Get-LocalUserProfiles {
    <#
    .SYNOPSIS
        Returns actual user directories, excluding system profiles.
    #>
    return Get-ChildItem "C:\Users" -Directory -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -notmatch '^(Public|Default|Default User|All Users)$' }
}
