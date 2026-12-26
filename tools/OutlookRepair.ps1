function OutlookRepair {
    <#
    .SYNOPSIS
        Repairs Microsoft Outlook Classic profiles.
    .DESCRIPTION
        Attaches to the current Outlook profile via COM, distinguishes cloud accounts
        (Exchange/IMAP) from local archives (POP3/PST) and applies a differentiated
        repair strategy:
          * Cloud accounts -> safely empties the per-store "Deleted Items" folder.
          * Local PST archives -> collects the .pst paths, closes Outlook via COM
            (Quit), then launches SCANPST.EXE (GUI, requires manual interaction)
            on each file, optionally waiting for it to close.
        Helper condivisi (module 85/60): Get-OfficeExecutablePath, Clear-OfficeCache,
        Connect-Outlook, Set-RegistryValue, Release-ComObject(s).
    .PARAMETER NoWaitForScanPst
        Launches SCANPST without waiting for the GUI to close.
    .PARAMETER SuppressIndividualReboot
        Suppresses the individual reboot (used in multi-script execution).
    .PARAMETER CountdownSeconds
        Seconds in the countdown before restarting.
    .NOTES
        Requires PowerShell 7 and Microsoft Outlook Classic installed.
    #>
    [CmdletBinding()]
    param(
        [switch]$NoWaitForScanPst,
        [switch]$SuppressIndividualReboot,
        [int]$CountdownSeconds = 30
    )

    # Standard tool session initialization (log file, header, window title).
    Start-ToolkitSession -ToolName "OutlookRepair" -SubTitle (Get-SourceTextLoc 'script.OutlookRepair')

    # Outlook Object Model constants.
    $olFolderDeletedItems = 3   # Deleted Items folder
    $olStoreExchange = 1        # Exchange store
    $olStoreImap = 2            # IMAP store
    $olStoreExchangeOther = 3   # Exchange store (variant)

    # ==========================================================================
    # HELPER: clean the per-store "Deleted Items" folder for cloud accounts.
    # $StoreName e calcolato UNA volta dal chiamante (niente fallback duplicati).
    # Il rilascio COM avviene solo nel finally: niente release anticipati duplicati
    # e niente GC per-item (la raccolta avviene una sola volta alla fine).
    # ==========================================================================
    function Repair-CloudAccount {
        param(
            [Parameter(Mandatory = $true)][object]$Store,
            [Parameter(Mandatory = $true)][string]$StoreName
        )
        $deletedFolder = $null
        $items = $null
        try {
            Write-StyledMessage -Type 'Info' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.cloudAccountCleaningDeletedItems')"
            try { $deletedFolder = $Store.GetDefaultFolder($olFolderDeletedItems) }
            catch {
                Write-StyledMessage -Type 'Warning' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.cannotAccessDeletedItems0' -Args @($($_.Exception.Message)))"
                return
            }
            if ($null -eq $deletedFolder) {
                Write-StyledMessage -Type 'Warning' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.deletedItemsFolderUnavailable')"
                return
            }
            $items = $deletedFolder.Items
            $itemCount = 0
            try { $itemCount = $items.Count } catch { $itemCount = 0 }
            if ($itemCount -eq 0) {
                Write-StyledMessage -Type 'Success' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.deletedItemsAlreadyEmpty')"
                return
            }
            Write-StyledMessage -Type 'Info' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.found0ItemsToRemove' -Args @($itemCount))"
            # Iterate backwards so item indices stay valid while deleting.
            for ($i = $itemCount; $i -ge 1; $i--) {
                $item = $null
                try {
                    $item = $items.Item($i)
                    $item.Delete()
                }
                catch {
                    Write-StyledMessage -Type 'Warning' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.cannotDeleteItem01' -Args @($i, $($_.Exception.Message)))"
                }
                finally {
                    if ($null -ne $item) { Release-ComObject -ComObject $item }
                }
            }
            Write-StyledMessage -Type 'Success' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.deletedItemsCleanupComplete')"
        }
        catch {
            Write-StyledMessage -Type 'Error' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.criticalErrorCloudCleanup0' -Args @($($_.Exception.Message)))"
        }
        finally {
            Release-ComObjects -ComObjects @($items, $deletedFolder) -SkipGC
        }
    }

    # ==========================================================================
    # HELPER: validate a local archive (POP3/PST) and collect its path.
    # NON lancia SCANPST: Outlook deve essere chiuso prima (il chiamante fa Quit).
    # Restituisce il path .pst valido, altrimenti $null.
    # ==========================================================================
    function Get-LocalPstPath {
        param(
            [Parameter(Mandatory = $true)][object]$Store,
            [Parameter(Mandatory = $true)][string]$StoreName
        )
        try {
            Write-StyledMessage -Type 'Warning' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.localArchiveConservativeApproach')"
            $pstPath = $null
            try { $pstPath = $Store.FilePath }
            catch {
                Write-StyledMessage -Type 'Warning' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.cannotGetPstPath')"
                return $null
            }
            if ([string]::IsNullOrWhiteSpace($pstPath)) {
                Write-StyledMessage -Type 'Warning' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.emptyPstPathSkipping')"
                return $null
            }
            if (-not (Test-Path -LiteralPath $pstPath -PathType Leaf -ErrorAction SilentlyContinue)) {
                Write-StyledMessage -Type 'Warning' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.pstFileNotFound0' -Args @($pstPath))"
                return $null
            }
            if (-not $pstPath.EndsWith('.pst', [System.StringComparison]::OrdinalIgnoreCase)) {
                Write-StyledMessage -Type 'Warning' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.nonPstExtensionSkipping0' -Args @($pstPath))"
                return $null
            }
            Write-StyledMessage -Type 'Info' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.pstFileFound0' -Args @($pstPath))"
            return $pstPath
        }
        catch {
            Write-StyledMessage -Type 'Error' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.errorManagingPst0' -Args @($($_.Exception.Message)))"
            return $null
        }
    }

    # ==========================================================================
    # HELPER: launch SCANPST.EXE for one .pst (effective -NoWaitForScanPst).
    # ==========================================================================
    function Invoke-ScanPstRepair {
        param(
            [Parameter(Mandatory = $true)][string]$StoreName,
            [Parameter(Mandatory = $true)][string]$PstPath,
            [Parameter(Mandatory = $true)][string]$ScanPstPath
        )
        Write-StyledMessage -Type 'Info' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.startingScanpstFor0' -Args @($PstPath))"
        Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.scanpstGuiManualStartRequired')
        try {
            $process = Start-Process -FilePath $ScanPstPath -ArgumentList "-file `"$PstPath`"" -PassThru -ErrorAction Stop
            Write-StyledMessage -Type 'Success' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.scanpstStarted0' -Args @($process.Id))"
            if (-not $NoWaitForScanPst) {
                Write-StyledMessage -Type 'Info' -Text (Get-SourceTextLoc 'toolText.waitForRepairToFinish')
                $process.WaitForExit()
            }
        }
        catch {
            Write-StyledMessage -Type 'Error' -Text "[$StoreName] $(Get-SourceTextLoc 'toolText.cannotStartScanpst0' -Args @($($_.Exception.Message)))"
        }
    }

    # ==========================================================================
    # HELPER: limit IMAP cached mode to the last 6 months (sync slider).
    # Sets SyncWindowSetting=6 / SyncWindowSettingDays=0 so Outlook keeps only the
    # last 6 months of mail in the local cache; older messages are downloaded on
    # demand when opened. Applies to HKCU and the Policies hive (admin override).
    # Usa Set-RegistryValue condiviso (niente Test-Path/New-Item/Set-ItemProperty a mano).
    # ==========================================================================
    function Set-ImapCachedModeWindow {
        try {
            foreach ($path in @(
                "HKCU:\Software\Microsoft\Office\16.0\Outlook\Cached Mode",
                "HKCU:\Software\Policies\Microsoft\Office\16.0\Outlook\Cached Mode"
            )) {
                Set-RegistryValue -Path $path -Name "SyncWindowSetting" -Value 6
                Set-RegistryValue -Path $path -Name "SyncWindowSettingDays" -Value 0
            }
            Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.imapCacheSetTo6Months')
            Write-StyledMessage -Type 'Info' -Text (Get-SourceTextLoc 'toolText.imapCacheRestartOutlook')
        }
        catch {
            Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.imapCacheRegistryFailed0' -Args @($($_.Exception.Message)))
        }
    }

    # ==========================================================================
    # MAIN FLOW
    # ==========================================================================
    $needsReboot = $false
    $outlook = $null
    $namespace = $null
    $stores = $null
    try {
        Write-StyledMessage -Type 'Info' -Text ("🔧 " + (Get-SourceTextLoc 'toolText.startingOutlookRepair'))
        # Close Outlook before touching its data files.
        Stop-ToolkitProcesses -ProcessNames @('outlook')

        Write-StyledMessage -Type 'Info' -Text ("🧹 " + (Get-SourceTextLoc 'toolText.outlookCacheCleanup'))
        # Pulizia NON distruttiva: solo cache rigenerabili. La cartella
        # %LOCALAPPDATA%\Microsoft\Outlook contiene gli .ost: cancellarla
        # forzerebbe un resync completo (in conflitto con la finestra IMAP 6 mesi).
        $cleanedCount = Clear-OfficeCache
        if ($cleanedCount -gt 0) { Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.0DeletedCaches' -Args @($cleanedCount)) }

        # 1. Locate SCANPST.EXE. If not found, Outlook Classic may not be installed.
        Write-StyledMessage -Type 'Info' -Text ("[1/5] " + (Get-SourceTextLoc 'toolText.searchingScanpst'))
        $scanPstPath = Get-OfficeExecutablePath -RelativePath 'Microsoft Office\root\Office16\SCANPST.EXE'
        if ($null -eq $scanPstPath) {
            Write-StyledMessage -Type 'Error' -Text (Get-SourceTextLoc 'toolText.scanpstNotFoundOutlookClassicMaybeNotInstalled')
        }
        else {
            Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.scanpstFound0' -Args @($scanPstPath))
        }

        # 2. Connect to Outlook via COM (istanza creata ex novo: Outlook e appena chiuso).
        Write-StyledMessage -Type 'Info' -Text ("[2/5] " + (Get-SourceTextLoc 'toolText.connectingToOutlookCom'))
        $outlook = Connect-Outlook
        if ($null -eq $outlook) {
            Write-StyledMessage -Type 'Error' -Text (Get-SourceTextLoc 'toolText.cannotProceedWithoutOutlookCom')
            return
        }

        # 3. Retrieve the MAPI namespace.
        Write-StyledMessage -Type 'Info' -Text ("[3/5] " + (Get-SourceTextLoc 'toolText.retrievingMapiNamespace'))
        try {
            $namespace = $outlook.GetNamespace('MAPI')
            Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.mapiNamespaceRetrieved')
        }
        catch {
            Write-StyledMessage -Type 'Error' -Text (Get-SourceTextLoc 'toolText.cannotRetrieveMapiNamespace0' -Args @($($_.Exception.Message)))
            return
        }

        # 4-5. Iterate configured stores: cloud -> pulizia immediata;
        #      locali -> raccolta path (SCANPST solo dopo la chiusura di Outlook).
        Write-StyledMessage -Type 'Info' -Text ("[4-5/5] " + (Get-SourceTextLoc 'toolText.scanningConfiguredStores'))
        try { $stores = $namespace.Stores }
        catch {
            Write-StyledMessage -Type 'Error' -Text (Get-SourceTextLoc 'toolText.cannotAccessStoresCollection0' -Args @($($_.Exception.Message)))
            return
        }
        $storeCount = 0
        try { $storeCount = $stores.Count } catch { $storeCount = 0 }
        Write-StyledMessage -Type 'Info' -Text (Get-SourceTextLoc 'toolText.configuredStoresInProfile0' -Args @($storeCount))

        # Track whether any IMAP account is present, to optimize its cached mode.
        $hasImap = $false
        $localPstArchives = @()

        for ($i = 1; $i -le $storeCount; $i++) {
            $store = $null
            try { $store = $stores.Item($i) }
            catch {
                Write-StyledMessage -Type 'Warning' -Text (Get-SourceTextLoc 'toolText.cannotAccessStore0Skipping' -Args @($i))
                continue
            }
            $storeName = 'Unknown'
            try { $storeName = $store.DisplayName } catch { }
            $storeType = -1
            try { $storeType = $store.ExchangeStoreType } catch { }
            Write-StyledMessage -Type 'Info' -Text (Get-SourceTextLoc 'toolText.store01ExchangeStoreType2' -Args @($i, $storeName, $storeType))

            if ($storeType -eq $olStoreImap) { $hasImap = $true }

            if ($storeType -in @($olStoreExchange, $olStoreImap, $olStoreExchangeOther)) {
                Repair-CloudAccount -Store $store -StoreName $storeName
            }
            else {
                $pstPath = Get-LocalPstPath -Store $store -StoreName $storeName
                if ($pstPath) { $localPstArchives += [pscustomobject]@{ StoreName = $storeName; PstPath = $pstPath } }
            }
            Release-ComObject -ComObject $store
        }

        # IMAP optimization: keep only the last 6 months in the local cache.
        if ($hasImap) {
            Write-StyledMessage -Type 'Info' -Text ("📦 " + (Get-SourceTextLoc 'toolText.imapCacheOptimization'))
            Set-ImapCachedModeWindow
        }

        # Chiudi Outlook PRIMA di toccare i .pst con SCANPST, poi rilascia i COM.
        Write-StyledMessage -Type 'Info' -Text ("[5/5] " + (Get-SourceTextLoc 'toolText.releasingComObjects'))
        try { $outlook.Quit() } catch { }
        Release-ComObjects -ComObjects @($stores, $namespace, $outlook)
        $stores = $null; $namespace = $null; $outlook = $null

        # SCANPST sui soli path raccolti, con Outlook definitivamente chiuso.
        if ($localPstArchives.Count -gt 0) {
            if (-not $scanPstPath) {
                # SCANPST.EXE not found: Outlook Classic may not be installed.
                Write-StyledMessage -Type 'Error' -Text (Get-SourceTextLoc 'toolText.scanpstNotFoundOutlookClassicMaybeNotInstalled')
            }
            else {
                foreach ($archive in $localPstArchives) {
                    Invoke-ScanPstRepair -StoreName $archive.StoreName -PstPath $archive.PstPath -ScanPstPath $scanPstPath
                }
            }
        }

        Write-StyledMessage -Type 'Success' -Text (Get-SourceTextLoc 'toolText.outlookRepairCompleted')
        $needsReboot = $true
    }
    catch {
        Write-ToolkitError -Record $_ -ToolName 'OutlookRepair' -Message (Get-SourceTextLoc 'toolText.criticalErrorRepairingOutlook')
    }
    finally {
        # Rilascio garantito anche sui percorsi di return anticipato/errore
        # (singola GC finale: Release-ComObjects raggruppa e non duplica).
        Release-ComObjects -ComObjects @($stores, $namespace, $outlook)
        Write-StyledMessage -Type 'Success' -Text ("🎯 " + (Get-SourceTextLoc 'toolText.outlookRepairFinished'))
        Write-ToolkitLog -Level INFO -Message (Get-SourceTextLoc 'toolText.outlookRepairSessionEnded')
    }

    if ($needsReboot) {
        Invoke-ToolkitReboot -Message (Get-SourceTextLoc 'toolText.outlookRepairCompleted') -Seconds $CountdownSeconds -SuppressIndividualReboot:$SuppressIndividualReboot
    }
}
