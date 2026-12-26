function SetRustDesk {
    [CmdletBinding()]
    param(
        [int]$CountdownSeconds = 30,
        [switch]$SuppressIndividualReboot
    )

    Start-ToolkitSession -ToolName "SetRustDesk" -SubTitle "Set RustDesk"

    $ErrorActionPreference = 'Stop'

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
            $service = Get-Service -Name "RustDesk" -ErrorAction SilentlyContinue
            if ($service -and $service.Status -ne 'Stopped') {
                Stop-Service -Name "RustDesk" -Force -ErrorAction SilentlyContinue
            }
            if (Get-Process -Name "rustdesk" -ErrorAction SilentlyContinue) {
                Stop-ToolkitProcesses -ProcessNames @("rustdesk", "rustdesk.exe")
            }
            else {
                Start-Sleep -Seconds 2
            }
            Write-StyledMessage -Type 'Success' -Text "Servizi e processi RustDesk terminati"
        }
        catch {
            Write-StyledMessage -Type 'Warning' -Text "Alcuni componenti RustDesk erano già inattivi"
        }
    }

    function Get-LatestRustDeskRelease {
        try {
            $response = Invoke-RestMethod -Uri $RustDeskReleaseAPI -Method Get -ErrorAction Stop
            $msiAsset = $response.assets | Where-Object { $_.name -like "rustdesk-*-x86_64.msi" } | Select-Object -First 1
            if ($msiAsset) {
                return @{
                    Version     = $response.tag_name
                    DownloadUrl = $msiAsset.browser_download_url
                    FileName    = $msiAsset.name
                }
            }
            Write-StyledMessage -Type 'Error' -Text "Nessun installer .msi trovato nella release"
            return $null
        }
        catch {
            Write-StyledMessage -Type 'Error' -Text "Errore connessione GitHub API: $($_.Exception.Message)"
            return $null
        }
    }

    function Download-RustDeskInstaller {
        param([string]$DownloadPath)

        $releaseInfo = Get-LatestRustDeskRelease
        if (-not $releaseInfo) { return $false }

        Write-StyledMessage -Type 'Info' -Text "📥 Versione rilevata: $($releaseInfo.Version)"
        $parentDir = Split-Path $DownloadPath -Parent
        if (-not (Test-Path $parentDir)) { New-Item -ItemType Directory -Path $parentDir -Force | Out-Null }

        # Riutilizzo della funzione globale di download con retry e progress bar
        if (-not (Invoke-ToolkitDownload -Uri $releaseInfo.DownloadUrl -OutputPath $DownloadPath -Description "installer RustDesk $($releaseInfo.Version)")) {
            Write-StyledMessage -Type 'Error' -Text "Impossibile scaricare l'installer RustDesk"
            return $false
        }

        return $true
    }

    function Install-RustDesk {
        param([string]$InstallerPath)

        Write-StyledMessage -Type 'Info' -Text "⚙️ Installazione RustDesk..."

        try {
            $installArgs = @('/i', "`"$InstallerPath`"", 'REINSTALLMODE=amus', '/quiet', '/norestart')
            $result = Invoke-ExternalCommandWithLog -Command 'msiexec.exe' -Arguments $installArgs -TimeoutSeconds 600 -LogContextKey 'RustDesk-Install' -Activity 'Installazione RustDesk'

            $successCodes = @(0, 3010, 1638, -1978335189)
            if ($result.ExitCode -in $successCodes) {
                Write-StyledMessage -Type 'Success' -Text "RustDesk installato"
                return $true
            }

            Write-StyledMessage -Type 'Error' -Text "Errore installazione (Exit Code: $($result.ExitCode))"
        }
        catch {
            Write-StyledMessage -Type 'Error' -Text "Errore durante installazione: $($_.Exception.Message)"
        }
        return $false
    }

    function Inject-Configs {
        Write-StyledMessage -Type 'Info' -Text "📥 Iniezione file di configurazione..."
        $ConfigMapping = @(
            @{ Path = $UserPath; Files = @{
                'RustDesk2.toml'         = "$RustDeskConfigBase/Roaming/RustDesk2.toml"
                'RustDesk_default.toml'  = "$RustDeskConfigBase/Roaming/RustDesk_default.toml"
                'RustDesk_local.toml'    = "$RustDeskConfigBase/Roaming/RustDesk_local.toml"
            } },
            @{ Path = $SystemPath; Files = @{
                'RustDesk2.toml'         = "$RustDeskConfigBase/GeneralConfig/RustDesk2.toml"
                'RustDesk_hwcodec.toml'  = "$RustDeskConfigBase/GeneralConfig/RustDesk_hwcodec.toml"
                'RustDesk_local.toml'    = "$RustDeskConfigBase/Roaming/RustDesk_local.toml"
            } }
        )

        foreach ($map in $ConfigMapping) {
            $targetDir = $map.Path
            if (-not (Test-Path $targetDir)) { New-Item -ItemType Directory -Path $targetDir -Force | Out-Null }

            foreach ($fileName in $map.Files.Keys) {
                $url = $map.Files[$fileName]
                $filePath = Join-Path $targetDir $fileName
                # Riutilizzo della funzione globale di download con retry e progress bar
                if (-not (Invoke-ToolkitDownload -Uri $url -OutputPath $filePath -Description $fileName)) {
                    throw "Errore durante l'iniezione della configurazione RustDesk in $targetDir : $fileName"
                }
            }
        }

        Write-StyledMessage -Type 'Success' -Text "Iniezione configurazioni completata"
    }

    function Apply-ACL {
        try {
            if (-not (Test-Path $SystemPath)) { return }
            $acl = Get-Acl $SystemPath
            $sid = New-Object System.Security.Principal.SecurityIdentifier('S-1-5-19')
            $permission = $sid, 'FullControl', 'ContainerInherit,ObjectInherit', 'None', 'Allow'
            $accessRule = New-Object System.Security.AccessControl.FileSystemAccessRule($permission)
            $acl.SetAccessRule($accessRule)
            Set-Acl -Path $SystemPath -AclObject $acl -ErrorAction Stop
            Write-StyledMessage -Type 'Success' -Text "Permessi LOCAL SERVICE applicati"
        }
        catch {
            Write-StyledMessage -Type 'Warning' -Text "Impossibile applicare ACL: $($_.Exception.Message)"
        }
    }

    function Start-RustDeskService {
        try {
            $service = Get-Service -Name 'RustDesk' -ErrorAction SilentlyContinue
            if (-not $service) {
                Write-StyledMessage -Type 'Warning' -Text "Servizio RustDesk non trovato"
                return
            }

            Set-Service -Name 'RustDesk' -StartupType Automatic -ErrorAction Stop
            Start-Service -Name 'RustDesk' -ErrorAction Stop
            Write-StyledMessage -Type 'Success' -Text "Servizio RustDesk avviato e impostato su Automatico"
        }
        catch {
            Write-StyledMessage -Type 'Warning' -Text "Errore avvio servizio RustDesk: $($_.Exception.Message)"
        }
    }

    function Set-RustDeskAutoStart {
        try {
            $rustDeskExe = "$env:ProgramFiles\RustDesk\rustdesk.exe"
            if (-not (Test-Path $rustDeskExe)) { return }

            $regPath = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'
            # Riutilizzo della funzione globale Set-RegistryValue da 50-Module.Environment.ps1
            Set-RegistryValue -Path $regPath -Name 'RustDesk' -Value "`"$rustDeskExe`"" -Type String
            Write-StyledMessage -Type 'Success' -Text "Avvio automatico RustDesk configurato"
        }
        catch {
            Write-StyledMessage -Type 'Warning' -Text "Errore configurazione avvio automatico: $($_.Exception.Message)"
        }
    }

    try {
        $rustDeskAlreadyInstalled = Test-RustDeskInstalled
        Stop-RustDeskComponents

        if (-not $rustDeskAlreadyInstalled) {
            if (-not (Download-RustDeskInstaller -DownloadPath $RustDeskInstaller)) {
                throw "Impossibile procedere senza l'installer RustDesk"
            }
            if (-not (Install-RustDesk -InstallerPath $RustDeskInstaller)) {
                throw "Errore durante l'installazione di RustDesk"
            }

            $rustDeskExe = "$env:ProgramFiles\RustDesk\rustdesk.exe"
            if (Test-Path $rustDeskExe) {
                Start-Process -FilePath $rustDeskExe -WindowStyle Hidden -ErrorAction SilentlyContinue
                Start-Sleep -Seconds 10
                Stop-RustDeskComponents
            }
        }

        Inject-Configs
        Apply-ACL
        Start-RustDeskService
        Set-RustDeskAutoStart

        Write-StyledMessage -Type 'Success' -Text "🎉 CONFIGURAZIONE RUSTDESK COMPLETATA"

        Invoke-ToolkitReboot -Message "Per applicare le modifiche è necessario riavviare il sistema" -Seconds $CountdownSeconds -SuppressIndividualReboot:$SuppressIndividualReboot
    }
    catch {
        Write-ToolkitError -Record $_ -ToolName 'SetRustDesk' -Message "ERRORE CRITICO: $($_.Exception.Message)"
    }
    finally {
        Write-ToolkitLog -Level INFO -Message "SetRustDesk terminato"
    }
}
