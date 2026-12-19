# ============================================================================
# MAIN ORCHESTRATOR
# ============================================================================
#
# This is always the last concatenated fragment of start-core.ps1.
# Elevation and the PowerShell 7 requirement are handled once, upstream, by the
# ASCII-safe start.ps1 stub; this file only verifies those invariants and stops
# with a clear error if start-core.ps1 was launched some other way.
#
# It contains no repair logic of its own: every step is a function owned by a
# module, and the orchestrator only decides the order, what is required
# (Blocking) and what does not apply to this system (When).


function Invoke-WinToolkitSetup {
    <#
    .SYNOPSIS
    Main function that orchestrates the entire WinToolkit installation and configuration process.
    #>
    param([string]$Language = 'Auto')

    # The process exit code is a RETURN VALUE (see the last line of the file), so
    # there is no $script:SetupExitCode to keep in sync with the results.
    $script:State.Results.Clear()
    $previousErrorActionPreference = $ErrorActionPreference

    try {
        # Preconditions come FIRST. A check that stops the run must not come after
        # a log file was created, a language file was downloaded and the Windows
        # Update services had already been restarted.
        if ($PSVersionTable.PSVersion.Major -lt 7) {
            throw 'start-core.ps1 requires PowerShell 7 or later. Run start.ps1 instead.'
        }
        if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
            throw 'start-core.ps1 must be started by the elevated start.ps1 stub.'
        }

        $ErrorActionPreference = 'Stop'
        $Host.UI.RawUI.WindowTitle = 'Toolkit Starter by MagnetarMan'
        Start-ToolkitLog 'WinToolkitStarter'

        # Localization must be resolved before any path that emits translated
        # messages. In particular, Initialize-UpdateServicesState can trigger an
        # early Windows Update service restore (when a previous run left a
        # RestoreFailed state) and that restore prints translation keys such as
        # uiText.resettingWindowsUpdateServices. Resolving first prevents
        # "[MISSING TRANSLATION]" warnings during that startup recovery.
        $null = Resolve-SourceTextLanguage -RequestedLanguage $Language

        Initialize-UpdateServicesState
        Show-Header -Title $script:AppConfig.Header.Title -Version $script:AppConfig.Header.Version
        Write-StyledMessage -Type Info -Text (Get-SourceTextLoc 'uiText.powershell0' -Args @($PSVersionTable.PSVersion))
        Write-StyledMessage -Type Info -Text (Get-SourceTextLoc 'uiText.startingWinToolkitSetup')

        # The identity context is logged explicitly and FIRST. Every user-scoped
        # artifact (profile, theme, terminal settings, shortcut) is written under
        # the account running the process, so a log full of successes can still
        # describe a machine that looks untouched after the reboot. This line is
        # what makes the difference visible instead of silent.
        $identityContext = Get-ToolkitOriginalUserContext
        Write-ToolkitLog -Level 'INFO' -Message "Identity: signed-in '$($identityContext.OriginalUser)' | running as '$($identityContext.CurrentUser)' | account switched: $($identityContext.AccountSwitched)."

        # Non-blocking: real-time protection interferes with AppX installs, but the
        # setup must continue if the user keeps Defender enabled.
        $null = Request-DefenderPause

        # One table, one loop: every step returns a StepResult, the orchestrator
        # only records it. `When` marks a step that does not apply to this system
        # (Skipped, not Failed), `Blocking` marks one the flow cannot continue
        # without.
        #
        # Entries are built with New-SetupStep, never as literal hashtables: the
        # literals had no `When` key on 7 of the 10 steps, and reading a member an
        # object does not expose is a terminating error under Set-StrictMode, so
        # the loop died on its FIRST iteration ("Cannot find property 'When' on
        # this object") before any step had run.
        $steps = @(
            New-SetupStep -Name 'System clock' -Run { Repair-SystemClock }
            New-SetupStep -Name 'SCHANNEL' -Run { Reset-SchannelSettings }
            New-SetupStep -Name 'Hosts file' -Run { Repair-HostsFileIfNeeded }
            New-SetupStep -Name 'App Installer' -Run { Repair-AppInstaller }
            New-SetupStep -Name 'WinGet' -Run { Initialize-Winget } -Blocking
            New-SetupStep -Name 'Blocco connessione a consumo' -Run { Set-NetworkMeteredBlock }
            New-SetupStep -Name 'Impostazioni Windows Update' -Run { Set-WindowsUpdateSettings }
            New-SetupStep -Name 'Riavvio servizio WU' -Run { Restart-WindowsUpdateService }
            New-SetupStep -Name 'Install-RequiredApps' -Run { Install-RequiredApps }
            New-SetupStep -Name 'Deploy-CustomAssets' -Run { Deploy-CustomAssets }
            New-SetupStep -Name 'Windows Terminal' -Run { Install-WindowsTerminalApp }
            New-SetupStep -Name 'Default terminal' -Run { Set-WindowsTerminalAsDefault } `
                -When { Test-WindowsTerminalInstalled }
            New-SetupStep -Name 'Set-ExplorerPersonalization' -Run { Set-ExplorerPersonalization }
            New-SetupStep -Name 'Invoke-AdvancedTweaks' -Run { Invoke-AdvancedTweaks }
            New-SetupStep -Name 'Restart-ExplorerSafe' -Run { Restart-ExplorerSafe }
            New-SetupStep -Name 'PowerShell environment' -Run { Install-PspEnvironment }
            New-SetupStep -Name 'User scope alignment' -Run { Sync-UserScopeWithInstalledTools } `
                -When { (Get-ToolkitOriginalUserContext).AccountSwitched }
            New-SetupStep -Name 'Desktop shortcut' -Run { New-ToolkitDesktopShortcut } `
                -When { (Test-WindowsTerminalInstalled) -and (Test-CommandExists -Name 'pwsh') }
            New-SetupStep -Name 'Ripristino connessione' -Run { Restore-NetworkConnection }
        )

        # Windows Update services are suspended for the installer phase and always
        # restored by the finally block below.
        Invoke-StopUpdateServices

        foreach ($step in $steps) {
            if ($step.When -and -not (& $step.When)) {
                Add-SetupResult -Name $step.Name -Success $true -Skipped -Message 'Step not applicable on this system.'
                continue
            }

            # ConvertTo-StepResult is the safety net: a step that returns a bare
            # boolean, nothing at all or a partial object is recorded as a failed
            # step instead of aborting the whole installation with an unreadable
            # PropertyNotFoundStrict error.
            $result = ConvertTo-StepResult -Result (& $step.Run) -Name $step.Name
            Add-SetupResult -Name $step.Name -Result $result -Blocking:([bool]$step.Blocking)

            if ($step.Blocking -and -not $result.Success) {
                throw "Required step '$($step.Name)' failed: $($result.Message)"
            }
        }

        Write-StyledMessage -Type Success -Text (Get-SourceTextLoc 'uiText.configurationComplete')
        Write-StyledMessage -Type Success -Text (Get-SourceTextLoc 'uiText.wintoolkitIsReadyOnTheDesktop')
        return (Write-SetupSummary)
    }
    catch {
        Set-UpdateServicesError -Message $_.Exception.Message
        Add-SetupResult -Name 'Setup flow' -Success $false -Message $_.Exception.Message -Blocking $true
        Write-StyledMessage -Type Error -Text (Get-SourceTextLoc 'uiText.criticalErrorDuringSetup0' -Args @($_.Exception.Message))
        Write-ToolkitLog -Level 'ERROR' -Message (Get-SourceTextLoc 'uiText.unhandledException01' -Args @($_.Exception.Message, $_.ScriptStackTrace))
        if (-not [Console]::IsInputRedirected) {
            Write-Host (Get-SourceTextLoc 'sourceText.pressAnyKeyToExit')
            $null = [Console]::ReadKey($true)
        }
        Write-SetupSummary | Out-Null
        return 1
    }
    finally {
        $null = Invoke-StartUpdateServices
        $transcriptMessage = Stop-ToolkitTranscript
        if ($transcriptMessage) {
            Write-StyledMessage -Type Info -Text $transcriptMessage
        }
        $ErrorActionPreference = $previousErrorActionPreference
    }
}

# Process exit contract: 0 = full success, 2 = partial success, 1 = blocking error.
exit (Invoke-WinToolkitSetup -Language $Language)
