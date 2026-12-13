

# SECTION 11 · OFFICE — SHARED HELPERS
# Functions shared by Install-Office, Repair-Office, Uninstall-Office and OutlookRepair.
# Defined at script scope to be accessible from all compiled tools.
# ==============================================================================

function Invoke-OfficeSilentRemoval {
    param([Parameter(Mandatory = $true)][string]$Path, [switch]$Recurse)
    return Remove-ItemSafely -Path $Path -Recurse:$Recurse
}


function Stop-OfficeProcesses {
    <#
    .SYNOPSIS
        Chiude tutti i processi Office noti. Delega a Stop-ToolkitProcesses.
    #>
    Stop-ToolkitProcesses -ProcessNames @('winword', 'excel', 'powerpnt', 'outlook', 'onenote', 'msaccess', 'visio', 'lync')
}


function Get-OfficeExecutablePath {
    <#
    .SYNOPSIS
        Cerca un eseguibile Office/Click-to-Run nei percorsi standard (64-bit, poi 32-bit).
    .DESCRIPTION
        Risolve Join-Path $env:ProgramFiles '<RelativePath>' e il corrispettivo in
        ${env:ProgramFiles(x86)}, restituendo il primo path esistente (file) o $null.
        Esempi: 'Microsoft Office\root\Office16\SCANPST.EXE',
                'Common Files\microsoft shared\ClickToRun\OfficeClickToRun.exe'.
    #>
    param(
        [Parameter(Mandatory = $true)][string]$RelativePath
    )
    foreach ($base in @($env:ProgramFiles, ${env:ProgramFiles(x86)})) {
        if ([string]::IsNullOrWhiteSpace($base)) { continue }
        $candidatePath = Join-Path $base $RelativePath
        try {
            if (Test-Path -LiteralPath $candidatePath -PathType Leaf -ErrorAction Stop) {
                return $candidatePath
            }
        }
        catch { }
    }
    return $null
}


function Clear-OfficeCache {
    <#
    .SYNOPSIS
        Pulisce in sicurezza le cache Office rigenerabili (mai i dati utente/.ost/.pst).
    .DESCRIPTION
        Rimuove i path in -Paths (o il set condiviso di default) tramite
        Remove-ItemSafely e restituisce il conteggio delle voci effettivamente
        eliminate. Il set di default evita volutamente la cartella Outlook
        (%LOCALAPPDATA%\Microsoft\Outlook): contiene gli .ost e cancellarla
        forzerebbe un resync completo di ogni account.
    #>
    param(
        [string[]]$Paths = @(
            "$env:LOCALAPPDATA\Microsoft\Office\16.0\Lync\Lync.cache",
            "$env:LOCALAPPDATA\Microsoft\Office\16.0\OfficeFileCache"
        )
    )
    $cleanedCount = 0
    foreach ($cachePath in $Paths) {
        if (Remove-ItemSafely -Path $cachePath -Recurse) { $cleanedCount++ }
    }
    return $cleanedCount
}


function Invoke-OfficeDownloadFile([string]$Url, [string]$OutputPath, [string]$Description) {
    return Invoke-ToolkitDownload -Uri $Url -OutputPath $OutputPath -Description $Description
}


function Set-OfficePostConfig {
    <#
        Post-configurazione privacy/telemetria applicata dopo installazione e riparazione.
        Senza -Deep (default, usato da Install-Office e Repair-Office): subset minimo
                     (sendtelemetry + privacy + ShownOptIn), identico alle vecchie copie
                     nidificate nei tool.
        -Deep: set completo (privacy, telemetria, feedback, grafica, UI) e
                     disabilitazione delle scheduled task di telemetria Office.
                     Preserva la vecchia funzione globale del modulo 85.
        NOTA: le chiavi i18n usate sono quelle gia presenti nei file di lingua
        (uiText.* per la variante Deep, toolText.* per la variante base).
    #>
    param([switch]$Deep)
    if ($Deep) {
        Write-StyledMessage -Type 'Info' -Text ("⚙️ " + (Get-SourceTextLoc 'uiText.deepOptimizationOfMicrosoftOffice'))

        $registrySettings = @(
            # Privacy & Telemetria
            @{ Path = "HKCU:\SOFTWARE\Policies\Microsoft\office\16.0\common"; Name = "sendtelemetry"; Value = 0 },
            @{ Path = "HKLM:\SOFTWARE\Policies\Microsoft\office\16.0\common"; Name = "sendtelemetry"; Value = 0 },
            @{ Path = "HKCU:\SOFTWARE\Policies\Microsoft\office\16.0\common\privacy"; Name = "disconnectedstate"; Value = 1 },
            @{ Path = "HKCU:\SOFTWARE\Policies\Microsoft\office\16.0\common\privacy"; Name = "usercontentdisabled"; Value = 1 },
            @{ Path = "HKCU:\SOFTWARE\Policies\Microsoft\office\16.0\common\privacy"; Name = "downloadcontentdisabled"; Value = 1 },
            @{ Path = "HKCU:\SOFTWARE\Microsoft\Office\16.0\Common\General"; Name = "ShownOptIn"; Value = 1 },
            @{ Path = "HKCU:\SOFTWARE\Microsoft\Office\16.0\Common\Feedback"; Name = "Enabled"; Value = 0 },
            # Performance & UI
            @{ Path = "HKCU:\SOFTWARE\Microsoft\Office\16.0\Common\Graphics"; Name = "DisableAnimations"; Value = 1 },
            @{ Path = "HKCU:\SOFTWARE\Microsoft\Office\16.0\Common\Graphics"; Name = "DisableHardwareAcceleration"; Value = 1 },
            @{ Path = "HKCU:\SOFTWARE\Microsoft\Office\16.0\Common\General"; Name = "DisableBootToStartScreen"; Value = 1 },
            @{ Path = "HKCU:\SOFTWARE\Microsoft\Office\16.0\Common\LinkedIn"; Name = "ShowLinkedInIntegration"; Value = 0 }
        )

        foreach ($reg in $registrySettings) {
            Set-RegistryValue -Path $reg.Path -Name $reg.Name -Value $reg.Value
        }

        $tasksToDisable = @(
            "OfficeTelemetryAgentLogon", "OfficeTelemetryAgentFallback",
            "OfficeBackgroundTaskHandlerRegistration", "OfficeBackgroundTaskHandlerLogon",
            "OfficeFeatureUpdates", "OfficeFeatureUpdatesLogon"
        )
        foreach ($tName in $tasksToDisable) {
            Get-ScheduledTask | Where-Object { $_.TaskName -eq $tName } | Disable-ScheduledTask -ErrorAction SilentlyContinue
        }

        Write-StyledMessage -Type 'Success' -Text ((Get-SourceTextLoc 'uiText.officeOptimizedTelemetryPrivacyAndScheduledTasksRemoved'))
    }
    else {
        Write-StyledMessage -Type 'Info' -Text ("⚙️ " + (Get-SourceTextLoc 'toolText.officePostRepairSetup'))
        foreach ($reg in @(
            @{ Path = "HKCU:\SOFTWARE\Policies\Microsoft\office\16.0\common";          Name = "sendtelemetry";           Value = 0 },
            @{ Path = "HKCU:\SOFTWARE\Policies\Microsoft\office\16.0\common\privacy";  Name = "disconnectedstate";       Value = 1 },
            @{ Path = "HKCU:\SOFTWARE\Policies\Microsoft\office\16.0\common\privacy";  Name = "usercontentdisabled";     Value = 1 },
            @{ Path = "HKCU:\SOFTWARE\Policies\Microsoft\office\16.0\common\privacy";  Name = "downloadcontentdisabled"; Value = 1 },
            @{ Path = "HKLM:\SOFTWARE\Policies\Microsoft\office\16.0\common";          Name = "sendtelemetry";           Value = 0 }
        )) { Set-RegistryValue -Path $reg.Path -Name $reg.Name -Value $reg.Value }
        Set-RegistryValue -Path "HKCU:\SOFTWARE\Microsoft\Office\16.0\Common\General" -Name "ShownOptIn" -Value 1
        Write-StyledMessage -Type 'Success' -Text ((Get-SourceTextLoc 'toolText.telemetryAndPrivacyOfficeDisabled'))
    }
}


function Connect-Outlook {
    <#
    .SYNOPSIS
        Si collega a Outlook Classic via COM: istanza gia attiva, altrimenti ne crea una.
    .DESCRIPTION
        Restituisce l'oggetto Outlook.Application (con namespace MAPI inizializzato)
        oppure $null in caso di fallimento. Il chiamante e responsabile del rilascio
        con Release-ComObject(s).
    #>
    try {
        $outlook = [Runtime.InteropServices.Marshal]::GetActiveObject('Outlook.Application')
        Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.outlookAlreadyRunningAttached')
        return $outlook
    }
    catch {
        Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.outlookNotRunningStartingCom')
    }
    try {
        $outlook = New-Object -ComObject Outlook.Application
        $null = $outlook.GetNamespace('MAPI')
        Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.outlookComInstanceCreated')
        return $outlook
    }
    catch {
        Write-StyledMessage -Type 'Error' -Text (Get-SourceTextLoc 'toolText.cannotCreateOutlookCom0' -Args @($($_.Exception.Message)))
        return $null
    }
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
