# WinToolkit Components

WinToolkit is organised as a set of **tools**: independent modules that run one maintenance
operation each. Every tool lives in a single file under `tools/`, is compiled into
`WinToolkit.ps1`, and is offered as a menu entry in both the console script and the GUI.

> **How to read this page**
>
> Each entry lists the function that implements the tool, what it does step by step, and the
> parameters that change its behaviour. Operations that modify the system, remove data or
> change security settings are flagged with a warning.

## Quick reference

| # | Tool | Function | What it does |
|---|------|----------|--------------|
| 1 | Windows Repair | `WinRepairToolkit` | SFC / DISM / CHKDSK repair sequence |
| 2 | Windows Update Reset | `WinUpdateReset` | Rebuilds the update stack (services, cache, policies) |
| 3 | Store Repair | `WinReinstallStore` | Reinstalls Microsoft Store, WinGet, UniGet UI |
| 4 | Driver Backup | `WinBackupDriver` | Exports third-party drivers to a ZIP on the Desktop |
| 5 | Delete User Profiles | `WinDeleteUserProfiles` | Removes unused local accounts, profiles, and residual folders |
| 6 | Cleaner | `WinCleaner` | Deep cleanup through a rule engine (40+ rules) |
| 7 | System Debloat & Optimization | `WinDebloat` | Debloats and optimizes Windows (services placeholder, apps, assets, Explorer, tweaks) |
| 8 | Video Driver Install | `AutoVideoDriverInstall` | Detects the GPU vendor and launches its installer |
| 9 | Video Driver Reinstall | `VideoDriverReinstall` | Reinstalls drivers via DDU in Safe Mode |
| 10 | Office Install | `Install-Office` | Installs Office Basic through the ODT |
| 11 | Office Repair | `Repair-Office` | Click-to-Run quick repair, with online fallback |
| 12 | Outlook Repair | `OutlookRepair` | Repairs Outlook Classic profiles (cloud accounts: empties "Deleted Items"; local PST archives: runs SCANPST); limits IMAP cached mail to the last 6 months |
| 13 | Office Uninstall | `Uninstall-Office` | Removes Office via GetHelpCMD, or directly on earlier builds |
| 14 | Gaming | `GamingToolkit` | Installs runtimes, game clients, and tunes the system |
| 15 | BitLocker | `DisableBitlocker` | Decrypts the system drive and blocks re-encryption |
| 16 | Diagnostic Logs | `WinExportLog` | Bundles session logs into a ZIP on the Desktop |

> [!TIP]
>
> The names above are the internal function names. The user-facing entry points are the
> menu options in the script and in the GUI.
>
> One planned tool is not listed here because it is not functional yet: see
> [In development](#in-development).


---

## Windows section

### Windows Repair Toolkit

`WinRepairToolkit` · `tools/WinRepairToolkit.ps1`

Runs an ordered sequence of Microsoft maintenance commands, each one executed and checked
before moving to the next:

| Step | Command | Purpose |
|------|---------|---------|
| 1 | `chkdsk /scan /perf` | Online, non-invasive disk check |
| 2 | `sfc /scannow` | System File Checker (first pass) |
| 3 | `DISM /Online /Cleanup-Image /RestoreHealth` | Repairs the Windows component store |
| 4 | `DISM /Online /Cleanup-Image /StartComponentCleanup /ResetBase` | Drops superseded update versions |
| 5 | `sfc /scannow` | Re-verify after the image was repaired |
| 6 | `chkdsk /f /r /x` | Thorough, offline disk repair (non-critical step) |

`/ResetBase` is the significant one: it permanently discards every superseded Windows update,
which frees space but means previously installed updates can no longer be uninstalled.

The `Scannow` logs are saved in the toolkit folder for later inspection, and failed steps are
retried up to `-MaxRetryAttempts` before giving up.

> [!NOTE]
>
> Run the script. After the computer restarts, the system will automatically enter in **Safe Mode**.
>
> Once you have finished your work, such as removing obsolete drivers with DDU, you will find a file named "Switch To Normal Mode.bat" on your desktop. To return to the standard Windows boot mode, double-click this file and restart the computer normally.

| Parameter | Default | Effect |
|-----------|---------|--------|
| `-MaxRetryAttempts` | `3` | How many times a failing step is retried |
| `-CountdownSeconds` | `30` | Seconds before the suggested restart |
| `-SuppressIndividualReboot` | off | Lets the caller own the reboot |

### Windows Update Reset

`WinUpdateReset` · `tools/WinUpdateReset.ps1`

Rebuilds the Windows Update stack from the bottom up, which is the standard fix when updates
stop showing or fail to install. It touches more than the services: caches, policies and
the update registry keys are reset as well.

- **Services**: stops and reconfigures `wuauserv`, `BITS`, `UsoSvc`, `WaaSMedicSvc` and
  `gpsvc`, then restores the correct startup types (`wuauserv` and `BITS` automatic,
  `UsoSvc` and `WaaSMedicSvc` manual).
- **Caches**: clears the SoftwareDistribution download cache and the Group Policy cache
  (`...\WindowsUpdate\UpdatePolicy\GPCache`).
- **Policies**: removes the whole `...\Policies\Microsoft\Windows\WindowsUpdate` key, then
  rewrites the automatic-update policy (`NoAutoUpdate = 0`, `AUOptions = 3`).
- **Side effects**: also clears device-metadata and driver-searching policy values that can
  block legitimate driver installation.

> [!WARNING]
>
> This tool deletes update-related registry keys and caches. Custom update policies
> (WSUS, deferral windows, metered restrictions) are removed and must be reconfigured.

### Windows Store Repair

`WinReinstallStore` · `tools/WinReinstallStore.ps1`

Reinstalls the graphical app-management layer from the Microsoft Store package and from WinGet.
Useful when the Store is broken, when WinGet is missing, or after an update left them in a
non-functional state. UniGet UI is reinstalled as a graphical front-end over WinGet.

> [!NOTE]
>
> On Windows 11 22H2 or earlier versions, WinToolkit will recommend running the WinGet repair function first. This step is necessary because versions of Windows 11 prior to build 22H2 often have incomplete or non-functional versions of winget.

---

## Office section

### Install Office

`Install-Office` · `tools/Install-Office.ps1`

Installs the **Basic** Office experience through the official **Office Deployment Tool**
(ODT): the ODT is downloaded, a configuration file selects the Basic product and the
architecture, and the deployment is executed headlessly. The post-install configuration
(`Set-OfficePostConfig`, shared helper in `wintoolkit-modules/85-Module.Office.ps1`,
default/minimal variant) is applied afterwards.

### Repair Office

`Repair-Office` · `tools/Repair-Office.ps1`

Repairs an existing installation through the **Click-to-Run** stack. The **Quick Repair**
(offline) path is attempted first because it is fast and works without a network; if it does
not resolve the problem, the tool falls back to **Online Repair**, which re-downloads the
whole product. Office processes are closed with `Stop-OfficeProcesses`, regenerable caches
are cleaned with `Clear-OfficeCache`, and `OfficeClickToRun.exe` is located with
`Get-OfficeExecutablePath` (all shared helpers in `wintoolkit-modules/85-Module.Office.ps1`);
the post-repair configuration is applied through the same `Set-OfficePostConfig` helper.

### Outlook Repair

`OutlookRepair` · `tools/OutlookRepair.ps1`

Repairs Microsoft Outlook Classic profiles. It attaches to the current profile through COM
(`Connect-Outlook`, shared helper in `wintoolkit-modules/85-Module.Office.ps1`),
distinguishes cloud accounts (Exchange/IMAP) from local archives (POP3/PST) and applies a
differentiated strategy:

- **Cloud accounts (Exchange/IMAP)**: safely empties the **per-store** "Deleted Items"
  folder (`$Store.GetDefaultFolder`), so multi-account profiles are cleaned correctly.
- **Local PST archives**: the `.pst` paths are collected first, Outlook is then closed via
  COM (`Quit()`), and only afterwards `SCANPST.EXE` is launched (GUI, requires manual
  interaction) against each file. Unless `-NoWaitForScanPst` is used, the tool waits for
  SCANPST to close before continuing. If `SCANPST.EXE` is not found (located through the
  shared `Get-OfficeExecutablePath` helper), an error is reported, since Outlook Classic
  may not be installed.
- **IMAP cache optimization**: when an IMAP account is present, the cached-mode sync window
  is limited to the last 6 months (`SyncWindowSetting = 6`, applied through the shared
  `Set-RegistryValue` helper), so older messages are downloaded on demand and the local
  database does not grow unbounded.
- **Cache cleanup** is non-destructive: only regenerable Office caches are removed
  (`Clear-OfficeCache`); the Outlook local folder that holds the `.ost` files is left
  untouched, avoiding a full resync of every account.

Shared helpers from `wintoolkit-modules/` are used throughout (`Write-StyledMessage`,
`Start-ToolkitSession`, `Stop-ToolkitProcesses`/`Stop-OfficeProcesses`, `Remove-ItemSafely`,
`Invoke-ToolkitReboot`, `Release-ComObject`/`Release-ComObjects` from
`60-Module.Processes.ps1`, and the Office helpers in `85-Module.Office.ps1`:
`Get-OfficeExecutablePath`, `Clear-OfficeCache`, `Connect-Outlook`, `Set-OfficePostConfig`).

| Parameter | Default | Effect |
|-----------|---------|--------|
| `-NoWaitForScanPst` | off | Launches SCANPST without waiting for the GUI to close |
| `-CountdownSeconds` | `30` | Seconds before the suggested restart |
| `-SuppressIndividualReboot` | off | Lets the caller own the reboot |

#### Shared Office helpers (`wintoolkit-modules/85-Module.Office.ps1`)

Single source of truth for the Office tools (`Install-Office`, `Repair-Office`,
`Uninstall-Office`, `OutlookRepair`). The tools no longer define local copies:

| Helper | Purpose |
|--------|---------|
| `Stop-OfficeProcesses` | Closes all known Office processes (delegates to `Stop-ToolkitProcesses`) |
| `Get-OfficeExecutablePath -RelativePath` | Resolves an Office/Click-to-Run executable in the standard 64-bit/32-bit paths (e.g. `SCANPST.EXE`, `OfficeClickToRun.exe`) |
| `Clear-OfficeCache [-Paths]` | Removes regenerable Office caches only — never `.ost`/`.pst` user data; returns the cleaned count |
| `Set-OfficePostConfig [-Deep]` | Post-install/repair privacy & telemetry configuration. Default = minimal set formerly duplicated in Install/Repair (`sendtelemetry`, privacy keys, `ShownOptIn`); `-Deep` = extended set (feedback, graphics, UI, telemetry scheduled tasks) formerly defined globally in this module |
| `Connect-Outlook` | Attaches to a running Outlook instance via COM or creates a new one |
| `Release-ComObject` / `Release-ComObjects` (`60-Module.Processes.ps1`) | Releases COM objects cleanly; the plural form runs a single GC pass at the end (no per-item GC) |

### Uninstall Office

`Uninstall-Office` · `tools/Uninstall-Office.ps1`

Removes the whole suite. The strategy depends on the Windows build:

- **Windows 11 23H2 and later**: the official **GetHelpCMD** utility is downloaded and used.
  It is Microsoft's supported removal path and correctly cleans the shared Click-to-Run
  components.
- **Earlier builds**: falls back to `Remove-OfficeDirectly`, which stops the Office services,
  removes the Click-to-Run configuration and deletes the residual product keys and folders
  left behind by a manual uninstall.

> [!WARNING]
>
> Removes all Office products and their data. Export anything you need from Outlook and
> OneDrive before running it.


---

## System Maintenance

### Win Backup Driver

`WinBackupDriver` · `tools/WinBackupDriver.ps1`

Backs up the third-party drivers currently installed on the machine:

1. `dism /Online /Export-Driver` exports the filtered driver set to a staging folder. The
   export runs under a monitored timeout, and a non-zero exit code aborts the backup.
2. A portable 7-Zip is installed if needed and used to compress the folder.
3. The resulting archive is moved to the Desktop with a timestamped name.

Useful before a major driver change, or when reinstalling Windows on a machine whose OEM
drivers are no longer available.

### Delete User Profiles

`WinDeleteUserProfiles` · `tools/WinDeleteUserProfiles.ps1`

Removes local user accounts and profiles that are no longer in use, reclaiming the disk space
they hold in `C:\Users`. It is a three-phase cleanup:

1. **Registered profiles** are queried through `Win32_UserProfile`, and every profile that is
   unloaded and eligible is removed together with its `ProfileList` registry key. Each profile
   is processed completely before the next profile starts.
2. **Residual folders** left in `C:\Users` — directories no longer associated with any
   profile in the registry or in CIM — are deleted.
3. **Local accounts** whose profile data is gone are removed by SID with `Remove-LocalUser`,
   and account absence is verified. This also removes accounts left behind by earlier
   profile-only cleanup, so they no longer appear in `net user` or the sign-in account list.
   Domain accounts are never deleted. Profile-less accounts are considered only when
   `-UsersRoot` matches the Windows profiles directory; custom roots only affect accounts
   whose profiles were successfully removed during that run.

**Safety rules built into the tool:**

- the **current user** and their profile are always excluded;
- these names are always protected: `Public`, `Pubblica`, `Default`, `Default User`,
  `All Users`, `defaultuser0`, `DefaultAccount`, `WDAGUtilityAccount`, `WSIAccount`, `Administrator`, `Guest`, plus the
  current user and profile folder (the English and Italian names are both covered);
- built-in account SIDs are protected even when account and folder names differ;
- a profile that is currently **loaded** is never touched;
- local accounts with active logons or configured services are preserved, even without a profile;
- failed profile removal or remaining CIM/registry profile entries prevent account deletion;
- account cleanup stops if profile, logon, or service discovery fails.

**Output and logging**

- Every permanent message goes through `Write-ProfileCleanupMessage`, which clears any active
  progress line and then delegates to `Write-StyledMessage` (console + structured log). Do not add
  a parallel `Write-ToolkitLog` call for the same event: it would duplicate the log entry.
- Target tables are rendered with `Write-ProfileCleanupTable`, so the console and the log always
  contain the same complete rows.
- `Write-Host ''` is used only for blank spacing between sections.

| Parameter | Default | Effect |
|-----------|---------|--------|
| `-MinimumProfileAgeDays` | `0` | Only remove profiles unused for at least N days; profile-less accounts require a known logon older than N days |
| `-UsersRoot` | `C:\Users` | Root path to scan |
| `-SkipResidualFolderCleanup` | off | Skips residual folder cleanup; eligible accounts with no remaining folder are still removed |

> [!WARNING]
>
> **This permanently deletes local accounts and profile data.** Documents, saved games, browser profiles and any
> software storing data under the user folder are lost with it. Accounts without profiles are
> included, even if they have never signed in, unless an age limit excludes them. It is also the one tool
> guarded by an extra confirmation at menu level (`Confirm-UserProfileDeletion`).
>
> Use `-MinimumProfileAgeDays` to protect profiles that were used recently.

### Cleaner Toolkit

`WinCleaner` · `tools/WinCleaner.ps1`

The largest tool in the project: a **rule engine** that applies 40+ cleanup rules, grouped by
the type of action they perform.

| Rule type | Count | What it drives |
|-----------|-------|----------------|
| `File` | 18 | Path-based cleanup (caches, temp folders, leftovers) |
| `Custom` | 10 | Multi-step operations, written as script blocks |
| `Command` | 7 | Calls external tools such as `cleanmgr` and `DISM` |
| `Registry` / `RegSet` / `DWORD` | 6 | Registry value and key removal |
| `Service` | 2 | Print spooler and other service handling |
| `ScriptBlock` | 3 | Free-form PowerShell cleanup |

The rules cover, among others: Chromium browser caches (Chrome, Edge, Brave, Vivaldi), Firefox
cache, Opera and Java caches, Explorer thumbnail cache, Windows Prefetch, the Windows Update
cache, SRUM data, system and component logs, error reports, temporary internet files and
cookies, the Credential Manager, **system restore points**, the print spooler queue, and
Google Chrome's on-device AI model.

Every action is recorded, and the session ends with a summary grouped by outcome, listing any
rule that produced a warning or an error.

> [!WARNING]
>
> **Destructive.** The rules delete caches, logs and traces, clear the Credential Manager,
> remove restore points and empty the Recycle Bin. They are not individually reversible.
> System restore points and browser data included.

---

## Video Drivers

### Video Driver Install

`AutoVideoDriverInstall` · `tools/AutoVideoDriverInstall.ps1`

Detects the GPU vendor and fetches the matching official installer to the Desktop, so the user
can run it interactively:

- **AMD**: downloads the *AMD Auto-Detect Tool* (`AMD-Autodetect.exe`), which identifies the
  exact GPU model and fetches the matching driver.
- **NVIDIA**: downloads the corresponding NVIDIA setup package.
- **Intel**: handled on the same path.

Rather than forcing a driver change, the tool prepares the correct installer and hands over:
a wrong or mismatched driver is one of the most common causes of instability, so the decision
to install is left to the user.

> [!NOTE]
>
> On Windows 11 22H2 or earlier versions, WinToolkit will recommend running the WinGet repair function first. This step is necessary because versions of Windows 11 prior to build 22H2 often have incomplete or non-functional versions of winget.

### Video Driver Reinstall

`VideoDriverReinstall` · `tools/VideoDriverReinstall.ps1`

A clean-slate reinstall, intended for a corrupted or unstable driver:

1. **DDU (Display Driver Uninstaller)** is downloaded as a ZIP and extracted to the Desktop.
2. The detected vendor installer is downloaded to the Desktop as well.
3. The system is restarted into **Safe Mode**, where DDU can unload the driver cleanly — the
   only context where a complete removal is actually possible.
4. A "Switch To Normal Mode.bat" file is placed on the Desktop to leave Safe Mode afterwards.

Because the workflow continues **outside** the script, it is the longest manual step in
WinToolkit: run DDU, restart, install the new driver, then run the .bat.

> [!WARNING]
>
> Reboots into Safe Mode and requires manual steps to complete. Do not interrupt the process
> between the Safe Mode restart and the driver installation.

---

## Gaming

### Gaming Toolkit

`GamingToolkit` · `tools/GamingToolkit.ps1`

Prepares a Windows machine for gaming in four steps:

1. **Runtimes**: installs DirectX, .NET and the Visual C++ Redistributables that most games
   require, via `winget`.
2. **Game clients**: installs the common launchers — `Valve.Steam`, `EpicGames.EpicGamesLauncher`,
   `GOG.Galaxy`, `Amazon.Games`, `ElectronicArts.EADesktop` and `Playnite.Playnite`.
3. **Xbox layer**: reinstalls the Xbox Game Bar and the Xbox App from their Store package IDs
   (`9NZKPSTSNW4P`, `9MV0B5HZVK9Z`).
4. **System tuning**:
   - enables the **Ultimate Performance** power plan, duplicating the built-in scheme by GUID
     (`e9a42b02-d5df-448d-aa00-03f14749eb61`) when it is not already present;
   - disables **Do Not Disturb**;
   - removes leftover desktop shortcuts for Steam, Battle.net and GOG Galaxy, and stops their
     background processes so nothing interferes with a full-screen game.

| Parameter | Default | Effect |
|-----------|---------|--------|
| `-CountdownSeconds` | `30` | Seconds before the suggested restart (0–300) |

---

## Security

### BitLocker Toolkit

`DisableBitlocker` · `tools/DisableBitlocker.ps1`

Decrypts the system drive and reduces the chance of it silently coming back:

1. Reads the current BitLocker state with `manage-bde.exe -status C:`. If the volume is not
   protected, the tool reports it and stops without changing anything.
2. If it is active, runs `manage-bde.exe -off C:`, which starts **controlled decryption** —
   the volume stays usable while the data is decrypted in the background.
3. Writes a registry value under `HKLM:\SYSTEM\CurrentControlSet\Control\BitLocker` and the
   policy key `HKLM:\SOFTWARE\Policies\Microsoft\FVE` to help counter a hidden reactivation
   by Windows.

The exit code of `manage-bde` is checked; a non-zero value is reported rather than treated as
success, since it also covers the already-disabled and error cases.

> [!WARNING]
>
> **Reduces the protection of the system drive.** Device encryption and data-at-rest
> protection are lost, and any recovery key held for the volume should be destroyed once
> decryption has completed.

---

## Diagnostics

### Export Diagnostic Logs

`WinExportLog` · `tools/WinExportLog.ps1`

Collects the log files produced during the sessions and bundles them into a timestamped
`WinToolkit_Logs_<yyyyMMdd_HHmmss>.zip` archive, then places it on the Desktop. This is the
recommended artifact to attach when reporting an issue: it contains the session transcripts
needed to diagnose it.

---

## In development

The following tools are part of the project but are **not fully functional yet**. They are listed
here so their existence and purpose stay documented.

| Tool | Function | State |
|------|----------|-------|
| Driver Install | `WinDriverInstall` | Placeholder: empty function body, no change performed |

### WinDebloat

`WinDebloat` · `tools/WinDebloat.ps1`

Optimizes and debloats the Windows system by disabling unnecessary services,
installing required applications, deploying configuration assets, personalizing File
Explorer, applying advanced system tweaks, and safely restarting Explorer.

**Current state:** the tool is partially functional. Service optimization is still a
placeholder (the `$DebloatServices` array is empty, so no services are stopped or disabled),
but all other branches are operational:

- **Required app installation** — installs Everything, PowerToys, EverythingPowerToys Plugin,
  and Nilesoft Shell via WinGet.
- **Deploy configuration assets** — deploys PowerToys and Nilesoft Shell configuration
  from `$script:AppConfig.URLs`.
- **File Explorer personalization** — applies registry tweaks for hidden files, extensions,
  dark theme, compact mode, and disables Bing search suggestions.
- **Advanced system tweaks** — disables telemetry, OneDrive, Copilot, Windows Search,
  Microsoft Teams, and consumer features via registry keys.
- **Explorer restart** — safely restarts `explorer.exe` after changes are applied.

The service optimization branch uses a declarative list structure:

```powershell
@{ Name = 'DiagTrack'; Description = 'Telemetry'; Action = 'Stop' }
```

Populating the `$DebloatServices` array is all that is needed to enable the service
optimization branch.

### WinDriverInstall

`WinDriverInstall` · declared in `wintoolkit-modules/87-Placeholder.Compiler.ps1`

Intended to install video drivers.

**Current state:** the function body is empty — `function WinDriverInstall {}` — so calling it
is a no-op. It is declared in the placeholder compiler module and is **not offered in the
menu**, unlike `WinDebloat`.

---

## Repository layout

The tools are compiled together with the framework modules into a single distributable file.

| Path | Role |
|------|------|
| `tools/` | The 15 functional tools documented above, one function per file |
| `start-modules/` | Setup modules for `start.ps1` (bootstrapping, winget, environment, localisation) |
| `wintoolkit-modules/` | Runtime modules for the toolkit (UI, logging, processes, menu, office, winget) |
| `start.ps1` | Installer / first-run entry point |
| `start-core.ps1` | Shared core compiled into the main script |
| `WinToolkit.ps1` | **Generated artefact** — the compiled distribution, do not edit by hand |
| `WinToolkit_GUI.ps1` | The graphical front-end |

`WinToolkit.ps1` is produced by the build pipeline from `tools/` and `wintoolkit-modules/`:
changes belong in the sources, never in the generated file.

## Notes

> [!NOTE]
>
> Every tool that changes system state offers an interactive confirmation and, where
> relevant, a reboot countdown. The countdown can be tuned with `-CountdownSeconds`, and
> automatic reboots can be suppressed with `-SuppressIndividualReboot`.
>
> The script also performs an OS compatibility check on startup: Windows 11 and Windows 10
> are fully supported, Windows 8.1 has partial compatibility, and older releases are
> rejected unless the user explicitly chooses to continue at their own risk.
>
> Tool output goes through a localisation layer (`Get-SourceTextLoc`), so user-facing text is
> available in multiple languages and extracted from the source at build time.

> [!TIP]
>
> Run `WinExportLog` after a problem occurs and attach the resulting archive when opening an
> issue.

---

← Back to [README.md](../../README.md)


