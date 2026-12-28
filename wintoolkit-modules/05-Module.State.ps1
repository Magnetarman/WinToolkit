
# SECTION 0 · STATE — single source of truth for shared runtime state.
# Replaces scattered $Global: variables with one hashtable + accessors.

function Get-DefaultCulture {
    return 'en-US'
}

# The compiler replaces this placeholder with the language catalogues embedded at build time.
$Global:SourceTextEmbeddedLanguageData = @{}

if (-not $Global:WinToolkitState) {
    $Global:WinToolkitState = @{
        Culture                      = (Get-DefaultCulture)
        Spinners                     = '⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏'.ToCharArray()
        MsgStyles                    = @{
            Success  = @{ Icon = '✅'; Color = 'Green' }
            Warning  = @{ Icon = '⚠️'; Color = 'Yellow' }
            Error    = @{ Icon = '❌'; Color = 'Red' }
            Info     = @{ Icon = '💎'; Color = 'Cyan' }
            Progress = @{ Icon = '🔄'; Color = 'Magenta' }
            Question = @{ Icon = '❓'; Color = 'Cyan' }
        }
        ExecutionLog                 = @()
        NeedsFinalReboot             = $false
        SourceTextLanguage           = (Get-DefaultCulture)
        SourceTextLanguageData       = $null
        SourceTextDefaultLanguageData= $null
        SourceTextEmbeddedLanguageData = $Global:SourceTextEmbeddedLanguageData
        SourceTextPreparedLanguagesDir = $null
        SourceTextKeyAliases         = @{}
        CurrentToolName              = $null
        CurrentLogFile               = $null
        CurrentCorrelationId         = $null
        ProgressLineStart            = $null
        ProgressLineRows             = 0
        SystemInfoCache              = $null
        VcardAnalysisResult          = $null
        GuiSessionActive             = $false
        ToolkitVersion               = $ToolkitVersion
    }
}

function Get-WtState {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string]$Key,
        [object]$Default = $null
    )
    if ($Global:WinToolkitState -and $Global:WinToolkitState.Contains($Key)) {
        $val = $Global:WinToolkitState[$Key]
        if ($null -ne $val) { return $val }
    }
    $gvar = Get-Variable -Name $Key -ValueOnly -ErrorAction SilentlyContinue
    if ($null -ne $gvar) { return $gvar }
    return $Default
}

function Set-WtState {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)][string]$Key,
        [Parameter(Mandatory = $true)]$Value
    )
    if (-not $Global:WinToolkitState) { $Global:WinToolkitState = @{} }
    $Global:WinToolkitState[$Key] = $Value
}

function Get-ExecutionLog { return @(Get-WtState -Key 'ExecutionLog' -Default @()) }
function Add-ExecutionLogEntry {
    param([string]$Name, [bool]$Success = $true, [string]$Error = '')
    $entry = @{ Name = $Name; Success = $Success; Error = $Error }
    $log = @(Get-WtState -Key 'ExecutionLog' -Default @())
    $log += $entry
    Set-WtState -Key 'ExecutionLog' -Value $log
}
function Reset-ExecutionLog { Set-WtState -Key 'ExecutionLog' -Value @() }

function Get-NeedsFinalReboot { return [bool](Get-WtState -Key 'NeedsFinalReboot' -Default $false) }
function Set-NeedsFinalReboot { param([bool]$Value = $true) Set-WtState -Key 'NeedsFinalReboot' -Value $Value }

function Get-SourceTextLanguage { return [string](Get-WtState -Key 'SourceTextLanguage' -Default (Get-DefaultCulture)) }
function Set-SourceTextLanguage { param([string]$Value) Set-WtState -Key 'SourceTextLanguage' -Value $Value }

function Get-SourceTextLanguageData { return Get-WtState -Key 'SourceTextLanguageData' -Default $null }
function Set-SourceTextLanguageData { param($Value) Set-WtState -Key 'SourceTextLanguageData' -Value $Value }

function Get-SourceTextDefaultLanguageData { return Get-WtState -Key 'SourceTextDefaultLanguageData' -Default $null }
function Set-SourceTextDefaultLanguageData { param($Value) Set-WtState -Key 'SourceTextDefaultLanguageData' -Value $Value }

function Get-SourceTextEmbeddedLanguageData { return Get-WtState -Key 'SourceTextEmbeddedLanguageData' -Default @{} }
function Set-SourceTextEmbeddedLanguageData { param($Value) Set-WtState -Key 'SourceTextEmbeddedLanguageData' -Value $Value }

function Get-SourceTextPreparedLanguagesDir { return Get-WtState -Key 'SourceTextPreparedLanguagesDir' -Default $null }
function Set-SourceTextPreparedLanguagesDir { param($Value) Set-WtState -Key 'SourceTextPreparedLanguagesDir' -Value $Value }

function Get-SourceTextKeyAliases { return Get-WtState -Key 'SourceTextKeyAliases' -Default @{} }
function Set-SourceTextKeyAliases { param($Value) Set-WtState -Key 'SourceTextKeyAliases' -Value $Value }

function Get-MsgStyles {
    if ($Global:MsgStyles -is [hashtable]) { return $Global:MsgStyles }
    return Get-WtState -Key 'MsgStyles' -Default @{}
}
function Get-Spinners {
    if ($Global:Spinners) { return $Global:Spinners }
    return Get-WtState -Key 'Spinners' -Default @()
}

function Get-CurrentToolName { return [string](Get-WtState -Key 'CurrentToolName' -Default '') }
function Set-CurrentToolName { param([string]$Value) Set-WtState -Key 'CurrentToolName' -Value $Value }
function Get-CurrentLogFile { return Get-WtState -Key 'CurrentLogFile' -Default $null }
function Set-CurrentLogFile { param($Value) Set-WtState -Key 'CurrentLogFile' -Value $Value }
function Get-CurrentCorrelationId { return [string](Get-WtState -Key 'CurrentCorrelationId' -Default '') }
function Set-CurrentCorrelationId { param([string]$Value) Set-WtState -Key 'CurrentCorrelationId' -Value $Value }

function Get-ProgressLineStart { return Get-WtState -Key 'ProgressLineStart' -Default $null }
function Set-ProgressLineStart { param($Value) Set-WtState -Key 'ProgressLineStart' -Value $Value }
function Get-ProgressLineRows { return [int](Get-WtState -Key 'ProgressLineRows' -Default 0) }
function Set-ProgressLineRows { param([int]$Value) Set-WtState -Key 'ProgressLineRows' -Value $Value }

function Get-SystemInfoCache { return Get-WtState -Key 'SystemInfoCache' -Default $null }
function Set-SystemInfoCache { param($Value) Set-WtState -Key 'SystemInfoCache' -Value $Value }
function Get-VcardAnalysisResult { return Get-WtState -Key 'VcardAnalysisResult' -Default $null }
function Set-VcardAnalysisResult { param($Value) Set-WtState -Key 'VcardAnalysisResult' -Value $Value }

function Get-GuiSessionActive { return [bool](Get-WtState -Key 'GuiSessionActive' -Default $false) }
function Set-GuiSessionActive { param([bool]$Value) Set-WtState -Key 'GuiSessionActive' -Value $Value }

function Get-ToolkitVersion { return [string](Get-WtState -Key 'ToolkitVersion' -Default $ToolkitVersion) }
