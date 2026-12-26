

# SECTION 5 · SYSTEM — INFORMATION AND STATUS
# Data collection on the operating system, hardware and security services.
# ==============================================================================

function Get-WindowsDisplayVersion {
    <#
    .SYNOPSIS
        Restituisce l'etichetta della release di Windows (es. 24H2, 25H2, 26H1, 26H2).
    .DESCRIPTION
        Il valore DisplayVersion del registro è la fonte autorevole e resta corretto
        anche quando una release non segue l'ordine del build number: 26H1 gira su
        build 28000 mentre 26H2 gira su build 26300. Senza DisplayVersion
        (Windows 10) si usa ReleaseId, quindi una mappa build-to-version come ultimo
        fallback, in modo che le versioni future siano riconosciute senza patch.
    #>
    param([int]$Build = 0)

    if ($Build -le 0) {
        try { $Build = [int](Get-CimInstance Win32_OperatingSystem -ErrorAction SilentlyContinue).BuildNumber } catch { $Build = 0 }
    }

    $ntKey = $null
    try { $ntKey = Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion' -ErrorAction SilentlyContinue } catch { $ntKey = $null }

    if ($ntKey) {
        if ($ntKey.DisplayVersion) {
            $displayVersion = ([string]$ntKey.DisplayVersion).Trim()
            if ($displayVersion) { return $displayVersion }
        }
        if ($ntKey.ReleaseId -and $Build -lt 22000) {
            $releaseId = ([string]$ntKey.ReleaseId).Trim()
            if ($releaseId) { return $releaseId }
        }
    }

    $versionMap = @{
        28000 = "26H1"; 26300 = "26H2"; 26200 = "25H2"; 26100 = "24H2"
        22631 = "23H2"; 22621 = "22H2"; 22000 = "21H2"
        19045 = "22H2"; 19044 = "21H2"; 19043 = "21H1"; 19042 = "20H2"
        19041 = "2004"; 18363 = "1909"; 18362 = "1903"; 17763 = "1809"
        17134 = "1803"; 16299 = "1709"; 15063 = "1703"; 14393 = "1607"
        10586 = "1511"; 10240 = "1507"
    }
    foreach ($key in ($versionMap.Keys | Sort-Object -Descending)) {
        if ($Build -ge $key) { return $versionMap[$key] }
    }
    return "N/A"
}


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
        Restituisce le directory utente reali, escludendo i profili di sistema.
    #>
    return Get-ChildItem "C:\Users" -Directory -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -notmatch '^(Public|Default|Default User|All Users)$' }
}

function VcardAnalizer {
    <#
    .SYNOPSIS
        Analyzes present GPUs and tries to associate stable drivers from DriverOverrides.json.
    .DESCRIPTION
        Detects cards even without complete drivers using Win32_VideoController (Name/Caption/PNPDeviceID),
        compares data with an override JSON file and saves the result in
        $Global:VcardAnalysisResult for reuse in tools.
    #>
    [CmdletBinding()]
    param(
        [string]$OverridesPath
    )

    $assetCacheDir = Join-Path $AppConfig.Paths.Root 'assets'
    if (-not (Test-Path $assetCacheDir)) {
        $null = New-Item -Path $assetCacheDir -ItemType Directory -Force
    }
    $defaultLocalOverrides = Join-Path $assetCacheDir 'DriverOverrides.json'
    $resolvedOverridesPath = if ($OverridesPath) { $OverridesPath } else { $defaultLocalOverrides }

    $analysis = [pscustomobject]@{
        Cards               = @()
        Matches             = @()
        PrimaryManufacturer = 'Unknown'
        OverridesLoaded     = $false
        OverridesSource     = $resolvedOverridesPath
    }

    try {
        $cards = Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue
        foreach ($card in $cards) {
            $name = [string]$card.Name
            $caption = [string]$card.Caption
            $pnpId = [string]$card.PNPDeviceID
            $manufacturer = 'Unknown'

            if ($name -match 'NVIDIA|GeForce|Quadro|Tesla' -or $caption -match 'NVIDIA') { $manufacturer = 'NVIDIA' }
            elseif ($name -match 'AMD|Radeon|ATI' -or $caption -match 'AMD|ATI') { $manufacturer = 'AMD' }
            elseif ($name -match 'Intel|Iris|UHD|HD Graphics' -or $caption -match 'Intel') { $manufacturer = 'Intel' }

            $analysis.Cards += [pscustomobject]@{
                Name         = $name
                Caption      = $caption
                PnpDeviceID  = $pnpId
                Manufacturer = $manufacturer
            }
        }
    }
    catch {
        Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'uiText.gpuAnalysisErrorReadingWin32Videocontroller0' -Args @($($_.Exception.Message)))
    }

    if ($analysis.Cards.Count -gt 0) {
        $analysis.PrimaryManufacturer = ($analysis.Cards | Select-Object -First 1).Manufacturer
    }

    $overrides = @()
    $remoteUrl = $AppConfig.URLs.DriverOverridesJson

    try {
        if (Invoke-ToolkitDownload -Uri $remoteUrl -OutputPath $defaultLocalOverrides -Description 'Driver Overrides JSON') {
            $resolvedOverridesPath = $defaultLocalOverrides
            $analysis.OverridesSource = $resolvedOverridesPath
        }
    }
    catch {
        Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'uiText.driveroverridesJsonDownloadFailedUseLocalCacheIfAvailable')
    }

    if (Test-Path $resolvedOverridesPath) {
        try {
            $jsonRaw = Get-Content -Path $resolvedOverridesPath -Raw -Encoding UTF8
            $parsed = $jsonRaw | ConvertFrom-Json -ErrorAction Stop
            if ($parsed -is [System.Array]) { $overrides = $parsed }
            elseif ($parsed) { $overrides = @($parsed) }
            $analysis.OverridesLoaded = $true
        }
        catch {
            Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'uiText.invalidDriveroverridesJson0' -Args @($($_.Exception.Message)))
        }
    }
    else {
        Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'uiText.driveroverridesJsonNotFoundIn0' -Args @($resolvedOverridesPath))
    }

    foreach ($gpu in $analysis.Cards) {
        foreach ($ovr in $overrides) {
            $namePattern = [string]$ovr.NamePattern
            $pnpPattern = [string]$ovr.PnpIdPattern
            $manufacturer = [string]$ovr.Manufacturer

            $nameMatches = $false
            $pnpMatches = $false
            $mfrMatches = $false

            if (-not [string]::IsNullOrWhiteSpace($namePattern) -and -not [string]::IsNullOrWhiteSpace($gpu.Name)) {
                $nameMatches = $gpu.Name -match $namePattern
            }
            if (-not [string]::IsNullOrWhiteSpace($pnpPattern) -and -not [string]::IsNullOrWhiteSpace($gpu.PnpDeviceID)) {
                $pnpMatches = $gpu.PnpDeviceID -like $pnpPattern
            }
            if (-not [string]::IsNullOrWhiteSpace($manufacturer) -and $gpu.Manufacturer -ne 'Unknown') {
                $mfrMatches = $gpu.Manufacturer -eq $manufacturer
            }

            if (($nameMatches -or $pnpMatches) -and ($mfrMatches -or [string]::IsNullOrWhiteSpace($manufacturer))) {
                $analysis.Matches += [pscustomobject]@{
                    Key          = [string]$ovr.Key
                    Manufacturer = [string]$ovr.Manufacturer
                    NamePattern  = [string]$ovr.NamePattern
                    PnpIdPattern = [string]$ovr.PnpIdPattern
                    DownloadUrl  = [string]$ovr.DownloadUrl
                    FileName     = [string]$ovr.FileName
                    DisplayName  = [string]$ovr.DisplayName
                    MatchedGpu   = [string]$gpu.Name
                    MatchedPnpId = [string]$gpu.PnpDeviceID
                }
            }
        }
    }

    if ($analysis.Matches.Count -gt 0) {
        $analysis.Matches = @($analysis.Matches | Group-Object Key | ForEach-Object { $_.Group | Select-Object -First 1 })
        Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'uiText.detected0StableDriverMatchesFromDriveroverridesJson' -Args @($($analysis.Matches.Count)))
    }
    else {
        Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'uiText.noKnownStableDriversFoundForTheDetectedGpus')
    }

    $Global:VcardAnalysisResult = $analysis
    return $analysis
}
