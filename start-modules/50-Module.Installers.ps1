# ============================================================================
# INSTALLERS: Visual C++ Redistributable, Git, PowerShell 7, Windows Terminal
# ============================================================================

function Test-VCRedistRuntime {
    <#
    .SYNOPSIS
    Returns $true when one VC++ runtime is registered with major version 14 and its DLL exists.
    #>
    param(
        [Parameter(Mandatory = $true)][string]$RuntimeName,
        [Parameter(Mandatory = $true)][string]$DllPath
    )

    $registryPath = "Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\$RuntimeName"
    if (-not (Test-Path -Path $registryPath)) { return $false }

    $major = (Get-ItemProperty -Path $registryPath -Name 'Major' -ErrorAction SilentlyContinue).Major
    return [bool]($major -eq 14 -and [System.IO.File]::Exists($DllPath))
}


function Test-VCRedistInstalled {
    <#
    .SYNOPSIS
    Checks if Visual C++ Redistributable is installed and verifies the major version is 14.

    .DESCRIPTION
    The 32-bit runtime is enough on 32-bit systems; on x64/ARM64 systems BOTH the
    32-bit and the native runtime must be present. The requirement list is built
    first and then checked as a whole, instead of incrementing a counter that had
    to be compared against a separately computed total.
    #>
    $architecture = Get-SystemArchitecture

    $required = @(
        @{ Runtime = 'x86'; DllPath = "$env:windir\syswow64\concrt140.dll" }
    )
    if ($architecture -ne 'X86') {
        $nativeRuntime = Get-ArchitectureSpecificValue -X64 'x64' -ARM64 'arm64'
        $required += @{ Runtime = $nativeRuntime; DllPath = "$env:windir\system32\concrt140.dll" }
    }

    $results = foreach ($item in $required) {
        Test-VCRedistRuntime -RuntimeName $item.Runtime -DllPath $item.DllPath
    }
    # -notcontains $false reads as "none of the required runtimes is missing".
    return -not ($results -contains $false)
}


function Install-GitPackage {
    <#
    .SYNOPSIS
    Verifies and installs Git with direct download fallback.
    #>
    Write-StyledMessage -Type Info -Text (Get-SourceTextLoc 'uiText.verifyGitInstallation')

    Update-EnvironmentPath

    if (Get-Command git -ErrorAction SilentlyContinue) {
        Write-StyledMessage -Type Success -Text (Get-SourceTextLoc 'uiText.gitAlreadyInstalled')
        return New-StepResult -Success $true -Message 'Git is already installed.'
    }

    Write-StyledMessage -Type Info -Text (Get-SourceTextLoc 'uiText.gitInstallation')

    # 1. Preferred path: WinGet.
    if (Get-Command winget -ErrorAction SilentlyContinue) {
        $result = Invoke-WingetInstall -Id 'Git.Git'

        if ($result.Accepted) {
            Update-EnvironmentPath

            if (Wait-Until -Condition { Test-CommandExists -Name git } -TimeoutSeconds 15 -IntervalMs 1000) {
                Write-StyledMessage -Type Success -Text (Get-SourceTextLoc 'uiText.gitInstalledViaWinget')
                return New-StepResult -Success $true -Changed $true -Message 'Git installed via WinGet.'
            }
        }
    }

    # 2. Fallback: direct download from GitHub
    try {
        Write-StyledMessage -Type Info -Text (Get-SourceTextLoc 'uiText.fallbackDownloadGitFromGitHub')
        Write-StyledMessage -Type Info -Text (Get-SourceTextLoc 'uiText.runningGitInstaller')
        $assetPattern = Get-ArchitectureSpecificValue -X64 '64-bit\.exe$' -X86 '32-bit\.exe$' -ARM64 'arm64\.exe$'
        $installResult = Install-FromGitHubRelease -ReleaseApiUrl $script:AppConfig.URLs.GitRelease `
            -AssetPattern $assetPattern -ExecutablePath '{INSTALLER}' `
            -InstallerArguments @('/SILENT', '/NORESTART', '/CLOSEAPPLICATIONS')
        if ($installResult.Success) {
            Update-EnvironmentPath
            Write-StyledMessage -Type Success -Text (Get-SourceTextLoc 'uiText.gitInstalledSuccessfully')
            return New-StepResult -Success $true -Changed $true -Message 'Git installed from the official GitHub release.'
        }

        Write-StyledMessage -Type Error -Text (Get-SourceTextLoc 'uiText.installationFailedCode0' -Args @($installResult.ExitCode))
        # -1 means "the helper never even reached the installer": without this the log
        # only showed the code and the real reason (rate limit, DNS, 404) was lost.
        if ($installResult.PSObject.Properties.Name -contains 'Error' -and $installResult.Error) {
            Write-ToolkitLog -Level 'ERROR' -Message "Git installer fallback error: $($installResult.Error)"
        }
        return New-StepResult -Success $false -Message "The Git installer returned exit code $($installResult.ExitCode)."
    }
    catch {
        Write-StyledMessage -Type Error -Text (Get-SourceTextLoc 'uiText.gitInstallationError0' -Args @($_.Exception.Message))
        return New-StepResult -Success $false -Message $_.Exception.Message
    }
}


function Install-PowerShellCore {
    <#
    .SYNOPSIS
    Verifies that the PowerShell 7 host running this script is usable.

    .DESCRIPTION
    Reduced to a verification. The previous version also carried a WinGet install
    and a direct MSI download from the GitHub releases API: both were dead code,
    because this script only ever runs under PowerShell 7 (start.ps1 installs it
    and relaunches elevated, and the orchestrator refuses to run otherwise), so
    the "install" branch could never be entered. $PSHOME is the authoritative
    location of the running host, which is a stronger check than probing a few
    hardcoded Program Files paths.
    #>
    Write-StyledMessage -Type Info -Text (Get-SourceTextLoc 'uiText.checkingPowershell7')

    $pwshExe = Join-Path $PSHOME 'pwsh.exe'
    if (($PSVersionTable.PSVersion.Major -ge 7) -and (Test-Path -LiteralPath $pwshExe)) {
        Write-StyledMessage -Type Success -Text (Get-SourceTextLoc 'uiText.powershell7AlreadyInstalled')
        return $true
    }

    Write-StyledMessage -Type Error -Text (Get-SourceTextLoc 'uiText.powershellInstallationError0' -Args @("pwsh.exe not found in '$PSHOME'."))
    return $false
}


function Test-WindowsTerminalInstalled {
    $command = Get-Command 'wt.exe' -ErrorAction SilentlyContinue
    return [bool]($command -and $command.Source -and (Test-Path -LiteralPath $command.Source))
}


function Test-WindowsTerminalDefaultSupported {
    <#
    .SYNOPSIS
    Windows Terminal can only be set as the default terminal application on
    Windows 11, or Windows 10 22H2 with KB5026435 (build 19045.3031) or newer.
    #>
    $version = [Environment]::OSVersion.Version
    if ($version.Build -ge 22000) { return $true }
    if ($version.Build -eq 19045 -and $version.Revision -ge 3031) { return $true }
    return $false
}


function Install-WindowsTerminalApp {
    <#
    .SYNOPSIS
    Verifies and installs Windows Terminal with multiple fallback methods.
    #>
    Write-StyledMessage -Type Info -Text (Get-SourceTextLoc 'uiText.windowsTerminalConfiguration')

    if (Test-WindowsTerminalInstalled) {
        Write-StyledMessage -Type Success -Text (Get-SourceTextLoc 'uiText.windowsTerminalIsAlreadyInstalled')
        return New-StepResult -Success $true -Message 'Windows Terminal is already installed.'
    }

    Write-StyledMessage -Type Info -Text (Get-SourceTextLoc 'uiText.windowsTerminalInstallationInProgress')
    $tempFile = $null
    try {
        if (Get-Command winget -ErrorAction SilentlyContinue) {
            Write-StyledMessage -Type Info -Text (Get-SourceTextLoc 'uiText.attemptingToInstallWindowsTerminalViaWinget')
            # Use the unambiguous package identifier, not the Store product id.
            $result = Invoke-WingetInstall -Id 'Microsoft.WindowsTerminal'
            if ($result.Accepted -and (Wait-Until -Condition { Test-WindowsTerminalInstalled })) {
                Write-StyledMessage -Type Success -Text (Get-SourceTextLoc 'uiText.windowsTerminalInstalledViaWinget')
                return New-StepResult -Success $true -Changed $true -Message 'Windows Terminal installed via WinGet.'
            }
            Write-StyledMessage -Type Warning -Text (Get-SourceTextLoc 'uiText.wingetInstallationForWindowsTerminalFailed')
        }
    }
    catch {
        Write-StyledMessage -Type Warning -Text (Get-SourceTextLoc 'uiText.wingetInstallationForWindowsTerminalFailed' -Args @($_.Exception.Message))
    }

    try {
        Write-StyledMessage -Type Info -Text (Get-SourceTextLoc 'uiText.retrieveUrlLatestReleaseOfWindowsTerminal')
        $latestRel = Invoke-RestMethod -Uri $script:AppConfig.URLs.TerminalRelease -UseBasicParsing
        $asset = $latestRel.assets |
        Where-Object { $_.name -match '^Microsoft\.WindowsTerminal_.*\.msixbundle$' } |
        Select-Object -First 1

        if (-not $asset) {
            throw (Get-SourceTextLoc 'uiText.windowsTerminalAssetMsixbundleNotFound')
        }
        $downloadUrl = $asset.browser_download_url

        Write-StyledMessage -Type Info -Text (Get-SourceTextLoc 'uiText.attemptingNativeAppxInstallFromBundle')
        $tempFile = Join-Path $env:TEMP "WinTerminal.msixbundle"
        if (-not (Invoke-DownloadFile -Uri $downloadUrl -OutFile $tempFile `
                    -ContentValidator (New-SignatureValidator -ProfileKey 'terminalMsix'))) {
            throw (Get-SourceTextLoc 'uiText.windowsTerminalAppxInstallationFailed')
        }

        if (Start-AppxSilentProcess -AppxPath $tempFile -Flags '-ForceApplicationShutdown' -ExpectedPackageName 'Microsoft.WindowsTerminal') {
            Write-StyledMessage -Type Success -Text (Get-SourceTextLoc 'uiText.windowsTerminalAppxInstallationSuccessful')
        }
        else {
            throw (Get-SourceTextLoc 'uiText.windowsTerminalAppxInstallationFailed')
        }
        if (-not (Wait-Until -Condition { Test-WindowsTerminalInstalled } -TimeoutSeconds 30 -IntervalMs 1000)) {
            throw 'Windows Terminal package installed but wt.exe was not detected.'
        }
        return New-StepResult -Success $true -Changed $true -Message 'Windows Terminal installed from the signed MSIX bundle.'
    }
    catch {
        Write-StyledMessage -Type Warning -Text (Get-SourceTextLoc 'uiText.standardWindowsTerminalInstallationFailed0FallbackToTheMicrosoftStore' -Args @($_.Exception.Message))
    }
    finally {
        if ($tempFile -and (Test-Path -LiteralPath $tempFile)) {
            Remove-Item -LiteralPath $tempFile -Force -ErrorAction SilentlyContinue
        }
    }

    if (Test-WindowsTerminalInstalled) {
        return New-StepResult -Success $true -Changed $true -Message 'Windows Terminal installed by a fallback method.'
    }

    # Last resort: open the Store page. This is not an automatic installation,
    # so the caller must treat it as a failure, not as a completed step.
    Write-StyledMessage -Type Info -Text (Get-SourceTextLoc 'uiText.fallbackAperturaMicrosoftStorePerWindowsTerminal')
    Start-Process "ms-windows-store://pdp/?ProductId=9N0DX20HK701"
    Write-StyledMessage -Type Error -Text (Get-SourceTextLoc 'uiText.unableToInstallWindowsTerminalViaAnyAutomaticMethod')
    return New-StepResult -Success $false -Message 'Windows Terminal could not be installed automatically; the Microsoft Store page was opened instead.'
}

function Install-RequiredApps {
    <#
    .SYNOPSIS
    Installa le applicazioni richieste: Everything, PowerToys, Nilesoft Shell, WingetUI, EverythingPowerToys Plugin.
    #>
    Write-StyledMessage -Type Info -Text "🚀 Avvio installazione applicazioni richieste..."
    $apps = @(
        @{ Id = 'voidtools.Everything'; Name = 'voidtools Everything' },
        @{ Id = 'Microsoft.PowerToys'; Name = 'Microsoft PowerToys' },
        @{ Id = '9N2DRHJ970D9'; Name = 'EverythingPowerToys Plugin' },
        @{ Id = 'nilesoft.shell'; Name = 'Nilesoft Shell' },
        @{ Id = 'MartiCliment.UniGetUI'; Name = 'Winget UI (UniGetUI)' }
    )
    $wingetAvailable = [bool](Get-WinGetExecutable)
    $allOk = $true
    foreach ($app in $apps) {
        if (-not $wingetAvailable) {
            Write-StyledMessage -Type Warning -Text "⚠️ WinGet non disponibile, salto $($app.Name)."
            $allOk = $false
            continue
        }
        Write-StyledMessage -Type Info -Text "📦 Installazione $($app.Name)..."
        $result = Invoke-WingetInstall -Id $app.Id
        if ($result.Accepted) {
            Write-StyledMessage -Type Success -Text "✅ $($app.Name) installato."
        } else {
            Write-StyledMessage -Type Warning -Text "⚠️ $($app.Name) non installato (exit $($result.ExitCode))."
            $allOk = $false
        }
    }
    return New-StepResult -Success $allOk -Changed $allOk -Message 'Installazione applicazioni completata.'
}

function Deploy-CustomAssets {
    <#
    .SYNOPSIS
    Deploya asset di configurazione personalizzati: PowerToys, Nilesoft Shell, profilo PowerShell,
    tema Oh My Posh e impostazioni Windows Terminal.
    #>
    Write-StyledMessage -Type Info -Text "📦 Deploy asset di configurazione personalizzati..."
    $tempDir = $script:AppConfig.Paths.Temp
    if (-not (Test-Path $tempDir)) { $null = New-Item -Path $tempDir -ItemType Directory -Force }
    $allOk = $true

    $ptUrl = $script:AppConfig.URLs.PowerToysConfig
    if ($ptUrl) {
        try {
            $ptZip = Join-Path $tempDir "PowerToys.zip"
            $ptExtract = Join-Path $tempDir "PowerToys_Extracted"
            if (Invoke-DownloadFile -Uri $ptUrl -OutFile $ptZip -MinimumBytes 1024) {
                Expand-Archive -Path $ptZip -DestinationPath $ptExtract -Force
                $ptDest = "$env:LOCALAPPDATA\Microsoft\PowerToys"
                if (-not (Test-Path $ptDest)) { $null = New-Item -Path $ptDest -ItemType Directory -Force }
                Copy-Item -Path "$ptExtract\*" -Destination $ptDest -Recurse -Force
                Write-StyledMessage -Type Success -Text "✅ Configurazioni PowerToys deployate."
            }
        } catch {
            Write-StyledMessage -Type Warning -Text "⚠️ Errore deploy configurazioni PowerToys: $($_.Exception.Message)"
            $allOk = $false
        }
    }

    $nsUrl = $script:AppConfig.URLs.NilesoftConfig
    if ($nsUrl) {
        try {
            $nsZip = Join-Path $tempDir "NilesoftShell.zip"
            $nsExtract = Join-Path $tempDir "NilesoftShell_Extracted"
            if (Invoke-DownloadFile -Uri $nsUrl -OutFile $nsZip -MinimumBytes 1024) {
                Expand-Archive -Path $nsZip -DestinationPath $nsExtract -Force
                $nsDest = "$env:ProgramFiles\Nilesoft Shell"
                if (-not (Test-Path $nsDest)) { $null = New-Item -Path $nsDest -ItemType Directory -Force }
                Copy-Item -Path "$nsExtract\*" -Destination $nsDest -Recurse -Force
                Write-StyledMessage -Type Success -Text "✅ Configurazione Nilesoft Shell deployata."
            }
        } catch {
            Write-StyledMessage -Type Warning -Text "⚠️ Errore deploy configurazione Nilesoft Shell: $($_.Exception.Message)"
            $allOk = $false
        }
    }

    $psProfileUrl = $script:AppConfig.URLs.PowerShellProfile
    if ($psProfileUrl) {
        try {
            $profileDir = Join-Path $env:USERPROFILE "Documents\PowerShell"
            if (-not (Test-Path $profileDir)) { $null = New-Item -Path $profileDir -ItemType Directory -Force }
            $targetProfile = Join-Path $profileDir "Microsoft.PowerShell_profile.ps1"
            if (Install-RemoteFile -Url $psProfileUrl -Destination $targetProfile -MinimumBytes $script:AppConfig.MinProfileBytes -Backup) {
                Write-StyledMessage -Type Success -Text "✅ Profilo PowerShell deployato."
            }
        } catch {
            Write-StyledMessage -Type Warning -Text "⚠️ Errore deploy profilo PowerShell: $($_.Exception.Message)"
            $allOk = $false
        }
    }

    $themeUrl = if ($script:AppConfig.URLs.OhMyPoshThemeUrls.Count -gt 0) { $script:AppConfig.URLs.OhMyPoshThemeUrls[0] } else { $null }
    if ($themeUrl) {
        try {
            $themesDir = Join-Path $env:USERPROFILE "Documents\PowerShell\Themes"
            if (-not (Test-Path $themesDir)) { $null = New-Item -Path $themesDir -ItemType Directory -Force }
            $themePath = Join-Path $themesDir "atomic.omp.json"
            if (Invoke-DownloadFile -Uri $themeUrl -OutFile $themePath -MinimumBytes 512 -ContentValidator { param($candidatePath) $null = Get-Content -LiteralPath $candidatePath -Raw -Encoding UTF8 | ConvertFrom-Json -ErrorAction Stop }) {
                Write-StyledMessage -Type Success -Text "✅ Tema Oh My Posh deployato."
            }
        } catch {
            Write-StyledMessage -Type Warning -Text "⚠️ Errore deploy tema Oh My Posh: $($_.Exception.Message)"
            $allOk = $false
        }
    }

    $wtSettingsUrl = $script:AppConfig.URLs.WindowsTerminalSettings
    if ($wtSettingsUrl) {
        try {
            $wtPackages = Get-ChildItem -Path "$env:LOCALAPPDATA\Packages" -Directory -Filter 'Microsoft.WindowsTerminal*' -ErrorAction SilentlyContinue
            foreach ($wtPkg in $wtPackages) {
                $settingsPath = Join-Path $wtPkg.FullName 'LocalState\settings.json'
                if (Test-Path (Join-Path $wtPkg.FullName 'LocalState')) {
                    if (Install-RemoteFile -Url $wtSettingsUrl -Destination $settingsPath -MinimumBytes 64 -Backup) {
                        Write-StyledMessage -Type Success -Text "✅ Impostazioni Terminal deployate per $($wtPkg.Name)."
                    }
                }
            }
        } catch {
            Write-StyledMessage -Type Warning -Text "⚠️ Errore deploy impostazioni Terminal: $($_.Exception.Message)"
            $allOk = $false
        }
    }

    Remove-Item $tempDir -Recurse -Force -ErrorAction SilentlyContinue
    return New-StepResult -Success $allOk -Changed $allOk -Message 'Deploy asset personalizzati completato.'
}

function Set-ExplorerPersonalization {
    <#
    .SYNOPSIS
    Personalizza File Explorer: mostra estensioni, dark mode, nasconde pubblicità Bing, etc.
    #>
    Write-StyledMessage -Type Info -Text "⚙️ Applicazione personalizzazioni File Explorer..."
    try {
        Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 1
        $explorerAdv = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
        if (-not (Test-Path $explorerAdv)) { $null = New-Item -Path $explorerAdv -Force }
        Set-ItemProperty -Path $explorerAdv -Name "Hidden" -Value 1 -Type DWord -Force
        Set-ItemProperty -Path $explorerAdv -Name "HideFileExt" -Value 0 -Type DWord -Force
        Set-ItemProperty -Path $explorerAdv -Name "UseCompactMode" -Value 1 -Type DWord -Force
        Set-ItemProperty -Path $explorerAdv -Name "AutoCheckSelect" -Value 0 -Type DWord -Force
        Set-ItemProperty -Path $explorerAdv -Name "ShowInfoTip" -Value 1 -Type DWord -Force
        Set-ItemProperty -Path $explorerAdv -Name "ShowTaskViewButton" -Value 1 -Type DWord -Force
        Set-ItemProperty -Path $explorerAdv -Name "ShowSyncProviderNotifications" -Value 0 -Type DWord -Force
        Set-ItemProperty -Path $explorerAdv -Name "ShowCompColor" -Value 1 -Type DWord -Force
        $explorerBase = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer"
        Set-ItemProperty -Path $explorerBase -Name "ShowRecent" -Value 0 -Type DWord -Force
        Set-ItemProperty -Path $explorerBase -Name "ShowFrequent" -Value 0 -Type DWord -Force
        $bingSearch = "HKCU:\Software\Policies\Microsoft\Windows\Explorer"
        if (-not (Test-Path $bingSearch)) { $null = New-Item -Path $bingSearch -Force }
        Set-ItemProperty -Path $bingSearch -Name "DisableSearchBoxSuggestions" -Value 1 -Type DWord -Force
        $personalize = "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize"
        Set-ItemProperty -Path $personalize -Name "AppsUseLightTheme" -Value 0 -Type DWord -Force
        Set-ItemProperty -Path $personalize -Name "SystemUsesLightTheme" -Value 0 -Type DWord -Force
        $crashControl = "HKLM:\System\CurrentControlSet\Control\CrashControl"
        Set-ItemProperty -Path $crashControl -Name "DisplayParameters" -Value 1 -Type DWord -Force
        $searchBox = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Search"
        Set-ItemProperty -Path $searchBox -Name "SearchboxTaskbarMode" -Value 0 -Type DWord -Force
        $systemPol = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System"
        Set-ItemProperty -Path $systemPol -Name "VerboseStatus" -Value 1 -Type DWord -Force
        $desktopIcons = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel"
        if (-not (Test-Path $desktopIcons)) { $null = New-Item -Path $desktopIcons -Force }
        Set-ItemProperty -Path $desktopIcons -Name "{20D04FE0-3AEA-1069-A2D8-08002B30309D}" -Value 0 -Type DWord -Force
        Set-ItemProperty -Path $desktopIcons -Name "{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}" -Value 0 -Type DWord -Force
        Set-ItemProperty -Path $desktopIcons -Name "{645FF040-5081-101B-9F08-00AA002F954E}" -Value 0 -Type DWord -Force
        Set-ItemProperty -Path $desktopIcons -Name "{5399E694-6CE5-4D6C-8FCE-1D8870FDCBA0}" -Value 0 -Type DWord -Force
        Write-StyledMessage -Type Success -Text "✅ Personalizzazioni File Explorer applicate."
        return New-StepResult -Success $true -Changed $true -Message 'Personalizzazioni File Explorer applicate.'
    } catch {
        Write-StyledMessage -Type Warning -Text "⚠️ Errore durante l'applicazione delle chiavi di registro (Explorer): $($_.Exception.Message)"
        return New-StepResult -Success $false -Message $_.Exception.Message
    }
}

function Invoke-AdvancedTweaks {
    <#
    .SYNOPSIS
    Tweak avanzati: blocca telemetria, OneDrive, Edge, Copilot, menu classico, IPv4, etc.
    #>
    Write-StyledMessage -Type Info -Text "🛠️ Esecuzione tweak avanzati di sistema (Copilot, IPv4, Menu Classico)..."
    try {
        $cloudContent = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\CloudContent"
        if (-not (Test-Path $cloudContent)) { $null = New-Item -Path $cloudContent -Force }
        Set-ItemProperty -Path $cloudContent -Name "DisableWindowsConsumerFeatures" -Value 1 -Type DWord -Force
        $taskbarDev = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings"
        if (-not (Test-Path $taskbarDev)) { $null = New-Item -Path $taskbarDev -Force }
        Set-ItemProperty -Path $taskbarDev -Name "TaskbarEndTask" -Value 1 -Type DWord -Force
        New-Item -Path "HKCU:\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" -Force -Value "" | Out-Null
        $tcpip6 = "HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters"
        Set-ItemProperty -Path $tcpip6 -Name "DisabledComponents" -Value 32 -Type DWord -Force
        $edgeUpdate = "HKLM:\SOFTWARE\Policies\Microsoft\EdgeUpdate"
        if (-not (Test-Path $edgeUpdate)) { $null = New-Item -Path $edgeUpdate -Force }
        Set-ItemProperty -Path $edgeUpdate -Name "CreateDesktopShortcutDefault" -Value 0 -Type DWord -Force
        $edgePol = "HKLM:\SOFTWARE\Policies\Microsoft\Edge"
        if (-not (Test-Path $edgePol)) { $null = New-Item -Path $edgePol -Force }
        Set-ItemProperty -Path $edgePol -Name "PersonalizationReportingEnabled" -Value 0 -Type DWord -Force
        Set-ItemProperty -Path $edgePol -Name "ShowRecommendationsEnabled" -Value 0 -Type DWord -Force
        Set-ItemProperty -Path $edgePol -Name "HideFirstRunExperience" -Value 1 -Type DWord -Force
        Set-ItemProperty -Path $edgePol -Name "UserFeedbackAllowed" -Value 0 -Type DWord -Force
        Set-ItemProperty -Path $edgePol -Name "ConfigureDoNotTrack" -Value 1 -Type DWord -Force
        $winCopilot = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot"
        if (-not (Test-Path $winCopilot)) { $null = New-Item -Path $winCopilot -Force }
        Set-ItemProperty -Path $winCopilot -Name "TurnOffWindowsCopilot" -Value 1 -Type DWord -Force
        $winCopilotCU = "HKCU:\Software\Policies\Microsoft\Windows\WindowsCopilot"
        if (-not (Test-Path $winCopilotCU)) { $null = New-Item -Path $winCopilotCU -Force }
        Set-ItemProperty -Path $winCopilotCU -Name "TurnOffWindowsCopilot" -Value 1 -Type DWord -Force
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "ShowCopilotButton" -Value 0 -Type DWord -Force
        try {
            $svc = Get-Service -Name 'WSearch' -ErrorAction SilentlyContinue
            if ($svc) {
                try { Stop-Service -Name 'WSearch' -Force -ErrorAction SilentlyContinue } catch { }
                try { Set-Service -Name 'WSearch' -StartupType Disabled -ErrorAction SilentlyContinue } catch { }
                Write-StyledMessage -Type Success -Text "✅ Windows Search disabilitato."
            }
        } catch {
            Write-StyledMessage -Type Warning -Text "⚠️ Impossibile disabilitare WSearch: $($_.Exception.Message)"
        }
        try {
            $teamsNames = @('Microsoft.Teams.Free', 'MicrosoftTeams')
            foreach ($n in $teamsNames) {
                Get-AppxPackage -Name $n -AllUsers -ErrorAction SilentlyContinue | ForEach-Object {
                    Remove-AppxPackage -Package $_.PackageFullName -ErrorAction SilentlyContinue *>$null
                }
                Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -eq $n } | ForEach-Object {
                    Remove-AppxProvisionedPackage -Online -PackageName $_.PackageName -ErrorAction SilentlyContinue *>$null
                }
            }
            Write-StyledMessage -Type Success -Text "✅ Microsoft Teams (Free) rimosso."
        } catch {
            Write-StyledMessage -Type Warning -Text "⚠️ Errore rimozione Teams Free: $($_.Exception.Message)"
        }
        try {
            $copilotNamePatterns = @('Microsoft.Copilot', '*Copilot*')
            foreach ($pat in $copilotNamePatterns) {
                Get-AppxPackage -AllUsers -Name $pat -ErrorAction SilentlyContinue | ForEach-Object {
                    Remove-AppxPackage -Package $_.PackageFullName -ErrorAction SilentlyContinue *>$null
                }
            }
            Get-AppxProvisionedPackage -Online | Where-Object { $_.DisplayName -like '*Copilot*' } | ForEach-Object {
                Remove-AppxProvisionedPackage -Online -PackageName $_.PackageName -ErrorAction SilentlyContinue *>$null
            }
            Write-StyledMessage -Type Success -Text "✅ Componenti Copilot rimossi."
        } catch {
            Write-StyledMessage -Type Warning -Text "⚠️ Errore disabilitazione Copilot: $($_.Exception.Message)"
        }
        try {
            Remove-ShortcutsByNamePattern -NamePatterns @('*Copilot*') -AlsoRemoveFromTaskbarPins
            Write-StyledMessage -Type Success -Text "✅ Collegamenti Copilot rimossi."
        } catch {
            Write-StyledMessage -Type Warning -Text "⚠️ Errore rimozione collegamenti Copilot: $($_.Exception.Message)"
        }
        try {
            icacls $Env:OneDrive /deny "Administrators:(D,DC)" | Out-Null
            Start-Process 'C:\Windows\System32\OneDriveSetup.exe' -ArgumentList '/uninstall' -Wait -ErrorAction SilentlyContinue
            Stop-Process -Name FileCoAuth, Explorer -Force -ErrorAction SilentlyContinue
            Remove-Item "$Env:LocalAppData\Microsoft\OneDrive" -Recurse -Force -ErrorAction SilentlyContinue
            Remove-Item "C:\ProgramData\Microsoft OneDrive" -Recurse -Force -ErrorAction SilentlyContinue
            icacls $Env:OneDrive /grant "Administrators:(D,DC)" | Out-Null
            Set-Service -Name OneSyncSvc -StartupType Disabled -ErrorAction SilentlyContinue
        } catch { }
        Write-StyledMessage -Type Success -Text "✅ Tweak avanzati di sistema applicati."
        return New-StepResult -Success $true -Changed $true -Message 'Tweak avanzati applicati.'
    } catch {
        Write-StyledMessage -Type Warning -Text "⚠️ Errore durante i tweak avanzati: $($_.Exception.Message)"
        return New-StepResult -Success $false -Message $_.Exception.Message
    }
}

function Restart-ExplorerSafe {
    <#
    .SYNOPSIS
    Riavvia Explorer.exe in modo sicuro.
    #>
    Write-StyledMessage -Type Info -Text "🔄 Riavvio affidabile di Explorer.exe..."
    try {
        Get-Process -Name explorer -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 1
        $started = $false
        try {
            Start-Process -FilePath "explorer.exe" -ErrorAction Stop | Out-Null
            $started = $true
        } catch { }
        if (-not $started) {
            try { Start-Process -FilePath "cmd.exe" -ArgumentList "/c", "start", "explorer.exe" -WindowStyle Hidden -ErrorAction SilentlyContinue | Out-Null } catch { }
        }
        $deadline = (Get-Date).AddSeconds(8)
        while ((Get-Date) -lt $deadline) {
            if (Get-Process -Name explorer -ErrorAction SilentlyContinue) {
                Write-StyledMessage -Type Success -Text "✅ Explorer.exe riavviato correttamente."
                return New-StepResult -Success $true -Changed $true -Message 'Explorer.exe riavviato.'
            }
            Start-Sleep -Milliseconds 400
        }
        Write-StyledMessage -Type Warning -Text "⚠️ Explorer.exe non risulta attivo dopo il riavvio."
        return New-StepResult -Success $true -Changed $false -Message 'Explorer.exe riavvio tentato, stato incerto.'
    } catch {
        Write-StyledMessage -Type Warning -Text "⚠️ Errore riavvio Explorer.exe: $($_.Exception.Message)"
        return New-StepResult -Success $false -Message $_.Exception.Message
    }
}


function Set-WindowsTerminalAsDefault {
    <#
    .SYNOPSIS
    Registers Windows Terminal as the default terminal application, when the
    running Windows build actually supports the delegation registry keys.
    #>
    [CmdletBinding(SupportsShouldProcess)]
    param()

    if (-not (Test-WindowsTerminalDefaultSupported)) {
        Write-StyledMessage -Type Warning -Text (Get-SourceTextLoc 'uiText.defaultTerminalNotSupportedOnThisBuild')
        return New-StepResult -Success $true -Skipped -Message 'Default terminal not supported on this build.'
    }

    if (-not $PSCmdlet.ShouldProcess('Windows Terminal', 'Set as default terminal application')) {
        return New-StepResult -Success $true -Skipped -Message 'WhatIf: default terminal not changed.'
    }

    Write-StyledMessage -Type Info -Text ("⚙️ " + (Get-SourceTextLoc 'uiText.settingWindowsTerminalAsDefaultViaRegistry'))
    try {
        $registryPath = $script:AppConfig.Registry.TerminalStartup
        if (-not (Test-Path $registryPath)) { $null = New-Item -Path $registryPath -Force }

        Set-ItemProperty -Path $registryPath -Name 'DelegationTerminal' -Value $script:AppConfig.WindowsTerminal.DelegationTerminalClsid -Force
        Set-ItemProperty -Path $registryPath -Name 'DelegationConsole' -Value $script:AppConfig.WindowsTerminal.DelegationConsoleClsid -Force
        Write-StyledMessage -Type Success -Text (Get-SourceTextLoc 'uiText.windowsTerminalSetAsDefault')
        return New-StepResult -Success $true -Changed $true -Message 'Windows Terminal set as default.'
    }
    catch {
        Write-StyledMessage -Type Warning -Text (Get-SourceTextLoc 'uiText.failedToSetDefaultTerminal0' -Args @($_.Exception.Message))
        return New-StepResult -Success $false -Message $_.Exception.Message
    }
}
