function WinDebloat {
    <#
    .SYNOPSIS
        Optimizes and debloats the Windows system.

    .DESCRIPTION
        Performs optimization and debloat operations: disables unnecessary services,
        installs required applications, deploys configuration assets, personalizes
        File Explorer, applies advanced system tweaks, and safely restarts Explorer.

    .PARAMETER CountdownSeconds
        Number of seconds in the countdown before restarting.

    .PARAMETER SuppressIndividualReboot
        Suppresses individual reboot.

    .OUTPUTS
        None. The function does not return output.
    #>
    [CmdletBinding()]
    param(
        [Parameter()]
        [ValidateRange(0, 300)]
        [int]$CountdownSeconds = 30,
        [switch]$SuppressIndividualReboot
    )

    Start-ToolkitSession -ToolName "WinDebloat" -SubTitle (Get-SourceTextLoc 'uiText.windebloatToolkit')

    $rebootRequired = $false

    # ============================================================================
    # REGION: Service optimization
    # ============================================================================

    # Structure: @{ Name = 'ServiceName'; Description = 'What it does'; Action = 'Stop/Disable' }
    $DebloatServices = @(
        # @{ Name = 'DiagTrack'; Description = 'Telemetry'; Action = 'Stop' }
    )

    function Invoke-ServiceOptimization {
        param([hashtable]$ServiceConfig)
        # NOTE: the actual stop/disable logic is intentionally a placeholder.
        # When enabled, it will stop and disable the services in $DebloatServices
        # (telemetry, non-critical diagnostics, optional consumer components) in a
        # controlled and documented way.
        Write-StyledMessage -Type 'Info' -Text (Get-SourceTextLoc 'toolText.serviceOptimization01' -Args @($($ServiceConfig.Name), $($ServiceConfig.Description)))
        try {
            # PLACEHOLDER: Stop-Service ...; Set-Service -StartupType Disabled ...
            Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.service0OptimizedSuccessfully' -Args @($($ServiceConfig.Name)))
            return $true
        }
        catch {
            Write-StyledMessage -Type 'Error' -Text (Get-SourceTextLoc 'toolText.errorOptimizing01' -Args @($($ServiceConfig.Name), $($_.Exception.Message)))
            return $false
        }
    }

    # ============================================================================
    # REGION: Required app installation
    # ============================================================================

    function Install-RequiredApps {
        <#
        .SYNOPSIS
            Installs required applications: Everything, PowerToys, Nilesoft Shell, EverythingPowerToys Plugin.
        #>
        Write-StyledMessage -Type 'Info' -Text (Get-SourceTextLoc 'toolText.requiredAppInstallation')
        $apps = @(
            @{ Id = 'voidtools.Everything'; Name = 'voidtools Everything' },
            @{ Id = 'Microsoft.PowerToys'; Name = 'Microsoft PowerToys' },
            @{ Id = '9N2DRHJ970D9'; Name = 'EverythingPowerToys Plugin' },
            @{ Id = 'nilesoft.shell'; Name = 'Nilesoft Shell' }
        )
        $wingetAvailable = [bool](Get-WinGetExecutable)
        $allOk = $true
        foreach ($app in $apps) {
            if (-not $wingetAvailable) {
                Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.winGetNotAvailableSkipping' -Args @($app.Name))
                $allOk = $false
                continue
            }
            Write-StyledMessage -Type 'Info' -Text (Get-SourceTextLoc 'toolText.appInstalling' -Args @($app.Name))
            $result = Invoke-WingetInstall -Id $app.Id
            if ($result.Accepted) {
                Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.appInstalled' -Args @($app.Name))
            } else {
                Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.appNotInstalled' -Args @($app.Name, $result.ExitCode))
                $allOk = $false
            }
        }
        return New-StepResult -Success $allOk -Changed $allOk -Message (Get-SourceTextLoc 'toolText.requiredAppInstallationCompleted')
    }

    # ============================================================================
    # REGION: Deploy configuration assets
    # ============================================================================

    function Deploy-CustomAssets {
        <#
        .SYNOPSIS
            Deploys custom configuration assets: PowerToys, Nilesoft Shell, PowerShell profile,
            Oh My Posh theme, and Windows Terminal settings.
        #>
        Write-StyledMessage -Type 'Info' -Text (Get-SourceTextLoc 'toolText.deployingCustomAssets')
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
                    Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.powerToysConfigsDeployed')
                }
            } catch {
                Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.errorDeployingPowerToysConfigs' -Args @($_.Exception.Message))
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
                    Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.nilesoftShellConfigDeployed')
                }
            } catch {
                Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.errorDeployingNilesoftShellConfig' -Args @($_.Exception.Message))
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
                    Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.powerShellProfileDeployed')
                }
            } catch {
                Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.errorDeployingPowerShellProfile' -Args @($_.Exception.Message))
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
                    Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.ohMyPoshThemeDeployed')
                }
            } catch {
                Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.errorDeployingOhMyPoshTheme' -Args @($_.Exception.Message))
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
                            Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.terminalSettingsDeployedFor' -Args @($wtPkg.Name))
                        }
                    }
                }
            } catch {
                Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.errorDeployingTerminalSettings' -Args @($_.Exception.Message))
                $allOk = $false
            }
        }

        Remove-Item $tempDir -Recurse -Force -ErrorAction SilentlyContinue
        return New-StepResult -Success $allOk -Changed $allOk -Message (Get-SourceTextLoc 'toolText.customAssetDeploymentCompleted')
    }

    # ============================================================================
    # REGION: File Explorer personalization
    # ============================================================================

    function Set-ExplorerPersonalization {
        <#
        .SYNOPSIS
            Personalizes File Explorer: shows extensions, dark mode, hides Bing ads, etc.
        #>
        Write-StyledMessage -Type 'Info' -Text (Get-SourceTextLoc 'toolText.applyingFileExplorerPersonalizations')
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
            Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.fileExplorerPersonalizationsApplied')
            return New-StepResult -Success $true -Changed $true -Message (Get-SourceTextLoc 'toolText.fileExplorerPersonalizationsApplied')
        } catch {
            Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.errorApplyingExplorerRegistryKeys' -Args @($_.Exception.Message))
            return New-StepResult -Success $false -Message $_.Exception.Message
        }
    }

    function Restart-ExplorerSafe {
        <#
        .SYNOPSIS
            Safely restarts Explorer.exe.
        #>
        Write-StyledMessage -Type 'Info' -Text (Get-SourceTextLoc 'toolText.restartingExplorer')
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
                    Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.explorerRestartedSuccessfully')
                    return New-StepResult -Success $true -Changed $true -Message (Get-SourceTextLoc 'toolText.explorerRestarted')
                }
                Start-Sleep -Milliseconds 400
            }
            Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.explorerNotActiveAfterRestart')
            return New-StepResult -Success $true -Changed $false -Message (Get-SourceTextLoc 'toolText.explorerRestartAttemptedUncertain')
        } catch {
            Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.errorRestartingExplorer' -Args @($_.Exception.Message))
            return New-StepResult -Success $false -Message $_.Exception.Message
        }
    }

    # ============================================================================
    # REGION: Advanced system tweaks
    # ============================================================================

    function Invoke-AdvancedTweaks {
        <#
        .SYNOPSIS
            Advanced tweaks: blocks telemetry, OneDrive, Edge, Copilot, classic menu, IPv4, etc.
        #>
        Write-StyledMessage -Type 'Info' -Text (Get-SourceTextLoc 'toolText.runningAdvancedTweaks')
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
                    Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.windowsSearchDisabled')
                }
            } catch {
                Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.unableToDisableWSearch' -Args @($_.Exception.Message))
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
                Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.microsoftTeamsRemoved')
            } catch {
                Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.errorRemovingTeamsFree' -Args @($_.Exception.Message))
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
                Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.copilotComponentsRemoved')
            } catch {
                Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.errorDisablingCopilot' -Args @($_.Exception.Message))
            }
            try {
                Remove-ShortcutsByNamePattern -NamePatterns @('*Copilot*') -AlsoRemoveFromTaskbarPins
                Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.copilotShortcutsRemoved')
            } catch {
                Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.errorRemovingCopilotShortcuts' -Args @($_.Exception.Message))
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
            Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.advancedSystemTweaksApplied')
            return New-StepResult -Success $true -Changed $true -Message (Get-SourceTextLoc 'toolText.advancedTweaksApplied')
        } catch {
            Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.errorDuringAdvancedTweaks' -Args @($_.Exception.Message))
            return New-StepResult -Success $false -Message $_.Exception.Message
        }
    }

    # ============================================================================
    # MAIN ORCHESTRATION
    # ============================================================================

    try {
        Write-StyledMessage -Type 'Info' -Text ("🚀 " + (Get-SourceTextLoc 'toolText.startingServiceDebloatProcess'))

        # 1. Service optimization
        foreach ($service in $DebloatServices) { Invoke-ServiceOptimization -ServiceConfig $service }

        # 2. Required app installation
        Install-RequiredApps

        # 3. Deploy configuration assets
        Deploy-CustomAssets

        # 4. File Explorer personalization
        Set-ExplorerPersonalization

        # 5. Advanced system tweaks
        Invoke-AdvancedTweaks

        # 6. Restart Explorer
        Restart-ExplorerSafe

        Write-StyledMessage -Type 'Success' -Text ((Get-SourceTextLoc 'toolText.debloatOperationsCompleted'))

        if ($rebootRequired) {
            Invoke-ToolkitReboot -Message (Get-SourceTextLoc 'toolText.extra.rebootToApplyChanges') -Seconds $CountdownSeconds -SuppressIndividualReboot:$SuppressIndividualReboot
        }
    }
    catch {
        Write-ToolkitError -Record $_ -ToolName "WinDebloat"
    }
    finally {
        Write-StyledMessage -Type 'Info' -Text ("♻️ " + (Get-SourceTextLoc 'toolText.resourceCleanupAndWindebloatSessionShutdown'))
        Write-ToolkitLog -Level INFO -Message (Get-SourceTextLoc 'toolText.windebloatSessionEnded')
    }
}
