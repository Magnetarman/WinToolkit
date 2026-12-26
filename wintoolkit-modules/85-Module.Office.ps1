

# SECTION 11 · OFFICE — SHARED HELPERS
# Functions shared by Install-Office, Repair-Office, Uninstall-Office and OutlookRepair.
# Defined at script scope to be accessible from all compiled tools.
# ==============================================================================

function Invoke-OfficeSilentRemoval {
    param([Parameter(Mandatory = $true)][string]$Path, [switch]$Recurse)
    return Remove-ItemSafely -Path $Path -Recurse:$Recurse
}


function Stop-OfficeProcesses {
    $processes = @('winword', 'excel', 'powerpnt', 'outlook', 'onenote', 'msaccess', 'visio', 'lync')
    $closed = 0
    Write-StyledMessage -Type 'Info' -Text ("📋 " + (Get-SourceTextLoc 'uiText.closingOfficeProcesses'))
    foreach ($processName in $processes) {
        $running = Get-Process -Name $processName -ErrorAction SilentlyContinue
        if ($running) {
            try { $running | Stop-Process -Force -ErrorAction Stop; $closed++ }
            catch { Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'uiText.unableToClose0' -Args @($processName)) }
        }
    }
    if ($closed -gt 0) { Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'uiText.0OfficeProcessesClosed' -Args @($closed)) }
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
        if (-not (Test-Path $reg.Path)) { $null = New-Item -Path $reg.Path -Force }
        Set-ItemProperty -Path $reg.Path -Name $reg.Name -Value $reg.Value -Type 'DWord' -Force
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