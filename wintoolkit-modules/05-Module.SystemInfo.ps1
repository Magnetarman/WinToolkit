# SECTION 4.5 · SYSTEM INFO HELPERS
# Minimal OS helpers required by the logging module before 40-Module.System is loaded.
# ==============================================================================

function Get-WindowsDisplayVersion {
    <#
    .SYNOPSIS
        Restituisce l'etichetta della release di Windows (es. 24H2, 25H2, 26H1, 26H2).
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
