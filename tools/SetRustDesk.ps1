function SetRustDesk {
    [CmdletBinding()]
    param(
        [int]$CountdownSeconds = 30,
        [switch]$SuppressIndividualReboot
    )

    Start-ToolkitSession -ToolName "SetRustDesk" -SubTitle "Set RustDesk"

    $ErrorActionPreference = 'Stop'
    $ToolkitVersion = "2.0.0"

    $UserPath = "$env:APPDATA\RustDesk\config"
    $SystemPath = "C:\Windows\ServiceProfiles\LocalService\AppData\Roaming\RustDesk\config"
    $RustDeskInstaller = "$env:LOCALAPPDATA\WinToolkit\rustdesk\rustdesk-installer.msi"
    $RustDeskReleaseAPI = "https://api.github.com/repos/rustdesk/rustdesk/releases/latest"
    $RustDeskConfigBase = "https://raw.githubusercontent.com/Magnetarman/WinToolkit/refs/heads/main/assets/RustDesk"

    function Test-RustDeskInstalled {
        $exePath = "$env:ProgramFiles\RustDesk\rustdesk.exe"
        $serviceExists = (Get-Service -Name "RustDesk" -ErrorAction SilentlyContinue) -ne $null
        $exeExists = Test-Path $exePath
        return ($serviceExists -or $exeExists)
    }

    function Stop-RustDeskComponents {
        Write-StyledMessage -Type 'Info' -Text "🛑 Arresto componenti RustDesk..."
        try {
            Stop-Service -Name "RustDesk" -Force -ErrorAction SilentlyContinue
            $null = taskkill /f /im rustdesk.exe 2>$null
            Write-StyledMessage -Type 'Success' -Text "Servizi e processi RustDesk terminati"
        } catch {
            Write-StyledMessage -Type 'Warning' -Text "Alcuni componenti erano già inattivi"
        }
        Start-Sleep 2
    }

    function Get-LatestRustDeskRelease {
        try {
            $response = Invoke-RestMethod -Uri $RustDeskReleaseAPI -Method Get -ErrorAction Stop
            $msiAsset = $response.assets | Where-Object { $_.name -like "rustdesk-*-x86_64.msi" } | Select-Object -First 1
            if ($msiAsset) { return @{ Version = $response.tag_name; DownloadUrl = $msiAsset.browser_download_url; FileName = $msiAsset.name } }
            Write-StyledMessage -Type 'Error' -Text "Nessun installer .msi trovato nella release"
            return $null
        } catch {
            Write-StyledMessage -Type 'Error' -Text "Errore connessione GitHub API: $($_.Exception.Message)"
            return $null
        }
    }

    function Download-RustDeskInstaller {
        param([string]$DownloadPath)
        Write-StyledMessage -Type 'Info' -Text "Download installer RustDesk in corso..."
        $releaseInfo = Get-LatestRustDeskRelease
        if (-not $releaseInfo) { return $false }
        Write-StyledMessage -Type 'Info' -Text "📥 Versione rilevata: $($releaseInfo.Version)"
        $parentDir = Split-Path $DownloadPath -Parent
        try {
            if (-not (Test-Path $parentDir)) { New-Item -ItemType Directory -Path $parentDir -Force | Out-Null }
            if (Test-Path $DownloadPath) { Remove-Item $DownloadPath -Force -ErrorAction Stop }
            Invoke-WebRequest -Uri $releaseInfo.DownloadUrl -OutFile $DownloadPath -UseBasicParsing -ErrorAction Stop
            if (Test-Path $DownloadPath) {
                Write-StyledMessage -Type 'Success' -Text "Installer $($releaseInfo.FileName) scaricato con successo"
                return $true
            }
        } catch { Write-StyledMessage -Type 'Error' -Text "Errore download: $($_.Exception.Message)" }
        return $false
    }

    function Install-RustDesk {
        param([string]$InstallerPath)
        Write-StyledMessage -Type 'Info' -Text "Installazione RustDesk"
        try {
            $installArgs = "/i", "`"$InstallerPath`"", "REINSTALLMODE=amus", "/quiet", "/norestart"
            $process = Start-Process "msiexec.exe" -ArgumentList $installArgs -Wait -PassThru -WindowStyle Hidden -ErrorAction Stop
            Start-Sleep 10
            if ($process.ExitCode -eq 0) {
                Write-StyledMessage -Type 'Success' -Text "RustDesk installato"
                return $true
            } else { Write-StyledMessage -Type 'Error' -Text "Errore installazione (Exit Code: $($process.ExitCode))" }
        } catch { Write-StyledMessage -Type 'Error' -Text "Errore durante installazione: $($_.Exception.Message)" }
        return $false
    }

    function Inject-Configs {
        Write-StyledMessage -Type 'Info' -Text "📥 Iniezione file di configurazione..."
        $ConfigMapping = @(
            @{ Path = $UserPath; Files = @{
                "RustDesk2.toml" = "$RustDeskConfigBase/Roaming/RustDesk2.toml"
                "RustDesk_default.toml" = "$RustDeskConfigBase/Roaming/RustDesk_default.toml"
                "RustDesk_local.toml" = "$RustDeskConfigBase/Roaming/RustDesk_local.toml"
            } },
            @{ Path = $SystemPath; Files = @{
                "RustDesk2.toml" = "$RustDeskConfigBase/GeneralConfig/RustDesk2.toml"
                "RustDesk_hwcodec.toml" = "$RustDeskConfigBase/GeneralConfig/RustDesk_hwcodec.toml"
                "RustDesk_local.toml" = "$RustDeskConfigBase/Roaming/RustDesk_local.toml"
            } }
        )
        foreach ($map in $ConfigMapping) {
            $targetDir = $map.Path
            try {
                if (-not (Test-Path $targetDir)) { New-Item -ItemType Directory -Path $targetDir -Force | Out-Null }
                foreach ($fileName in $map.Files.Keys) {
                    $url = $map.Files[$fileName]
                    $filePath = Join-Path $targetDir $fileName
                    Write-StyledMessage -Type 'Progress' -Text "Download $fileName"
                    Invoke-WebRequest -Uri $url -OutFile $filePath -UseBasicParsing -ErrorAction Stop
                }
            } catch { Write-StyledMessage -Type 'Error' -Text "Errore durante l'iniezione in $targetDir : $($_.Exception.Message)" }
        }
        Write-StyledMessage -Type 'Success' -Text "Iniezione configurazioni completata"
    }

    function Apply-ACL {
        try {
            if (Test-Path $SystemPath) {
                $acl = Get-Acl $SystemPath
                $sid = New-Object System.Security.Principal.SecurityIdentifier("S-1-5-19")
                $permission = $sid, "FullControl", "ContainerInherit,ObjectInherit", "None", "Allow"
                $accessRule = New-Object System.Security.AccessControl.FileSystemAccessRule($permission)
                $acl.SetAccessRule($accessRule)
                Set-Acl -Path $SystemPath -AclObject $acl -ErrorAction Stop
                Write-StyledMessage -Type 'Success' -Text "Permessi LOCAL SERVICE applicati"
            }
        } catch { Write-StyledMessage -Type 'Warning' -Text "Impossibile applicare ACL: $($_.Exception.Message)" }
    }

    function Start-RustDeskService {
        try {
            $service = Get-Service -Name "RustDesk" -ErrorAction SilentlyContinue
            if ($service) {
                Set-Service -Name "RustDesk" -StartupType Automatic
                Start-Service -Name "RustDesk" -ErrorAction SilentlyContinue
                Write-StyledMessage -Type 'Success' -Text "Servizio RustDesk avviato su Automatico"
            }
        } catch { Write-StyledMessage -Type 'Warning' -Text "Errore avvio servizio: $($_.Exception.Message)" }
    }

    function Set-RustDeskAutoStart {
        try {
            $rustDeskExe = "$env:ProgramFiles\RustDesk\rustdesk.exe"
            if (Test-Path $rustDeskExe) {
                $regPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run"
                Set-ItemProperty -Path $regPath -Name "RustDesk" -Value "`"$rustDeskExe`"" -Type String -Force -ErrorAction Stop
                Write-StyledMessage -Type 'Success' -Text "Avvio automatico RustDesk configurato"
            }
        } catch { Write-StyledMessage -Type 'Warning' -Text "Errore configurazione avvio automatico: $($_.Exception.Message)" }
    }

    try {
        $rustDeskAlreadyInstalled = Test-RustDeskInstalled
        Stop-RustDeskComponents

        if (-not $rustDeskAlreadyInstalled) {
            if (-not (Download-RustDeskInstaller -DownloadPath $RustDeskInstaller)) { throw "Impossibile procedere senza l'installer" }
            if (-not (Install-RustDesk -InstallerPath $RustDeskInstaller)) { throw "Errore durante l'installazione" }
            $rustDeskExe = "$env:ProgramFiles\RustDesk\rustdesk.exe"
            if (Test-Path $rustDeskExe) { Start-Process -FilePath $rustDeskExe -WindowStyle Hidden -ErrorAction SilentlyContinue; Start-Sleep -Seconds 10 }
            Stop-RustDeskComponents
        }

        Inject-Configs
        Apply-ACL
        Start-RustDeskService
        Set-RustDeskAutoStart

        Write-StyledMessage -Type 'Success' -Text "🎉 CONFIGURAZIONE RUSTDESK COMPLETATA"

        if ($SuppressIndividualReboot) {
            $Global:NeedsFinalReboot = $true
            Write-StyledMessage -Type 'Info' -Text "Riavvio individuale soppresso."
        } else {
            $shouldReboot = Start-InterruptibleCountdown -Seconds $CountdownSeconds -Message "Per applicare le modifiche è necessario riavviare il sistema"
            if ($shouldReboot) { Restart-Computer -Force }
        }
    } catch {
        Write-StyledMessage -Type 'Error' -Text "ERRORE CRITICO: $($_.Exception.Message)"
    } finally {
        Write-ToolkitLog -Level INFO -Message "SetRustDesk terminato"
    }
}
