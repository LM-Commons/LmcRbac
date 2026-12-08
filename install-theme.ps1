#Requires -Version 5.1
[CmdletBinding()]
param(
# Branch to download (defaults to master)
    [Parameter(Position = 0)]
    [string]$Branch = 'master',

    [switch]$Install,   # skip the prompt: delete DEST and extract fresh
    [switch]$Update,    # skip the prompt: overwrite everything except PRESERVE items

    [switch]$Force,     # skip the confirmation before "install" overwrites a non-empty DEST

    # answer the CHECK_FILES question (e.g. docusaurus.config.js) without asking
    [ValidateSet('Keep', 'Replace')]
    [string]$Config,

    [switch]$NoSelfUpdate   # keep this script as it is instead of updating it from the source repo
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

if ($Install -and $Update) {
    throw "Use either -Install or -Update, not both."
}

$Owner = 'lm-commons'
$Repo  = 'documentation-theme'
$Src   = 'theme'
$Dest  = 'docs'

# File written inside DEST recording which branch and commit the theme came from
$VersionFile = '.theme-version'

# Files and folders inside DEST that "update" mode never touches
$Preserve = @('docs', 'projectConfig.js', 'blog', 'introduction.md')

# Theme files a project may have customised: when the project's copy differs from the
# theme's, ask whether to keep it, replace it or show the differences first
$CheckFiles = @('docusaurus.config.js')

# Resolve the branch to its current commit, then download that exact commit so the
# recorded hash always matches the files, even if the branch moves meanwhile
# A restart after a self-update reuses the commit the first run resolved
if ($env:THEME_INSTALLER_COMMIT) {
    $Commit = $env:THEME_INSTALLER_COMMIT
}
else {
    try {
        $Commit = [string](Invoke-RestMethod -Uri "https://api.github.com/repos/$Owner/$Repo/commits/$Branch" `
                -Headers @{ Accept = 'application/vnd.github.sha' } -UseBasicParsing)
        $Commit = $Commit.Trim()
    }
    catch {
        throw "Could not resolve branch '$Branch' of $Owner/${Repo}: $($_.Exception.Message)"
    }
}
if ($Commit -notmatch '^[0-9a-f]{40}$') {
    throw "Unexpected commit id for branch '$Branch': $Commit"
}

# Update this script to the version at COMMIT, so it always matches the theme it installs.
# Skipped when the script is not run from a file (e.g. piped into Invoke-Expression) and after one restart.
$Self = $PSCommandPath
if (-not $NoSelfUpdate -and -not $env:THEME_INSTALLER_RESTARTED -and $Self -and (Test-Path -LiteralPath $Self -PathType Leaf)) {
    $NewSelf = "$Self.new.$PID"
    try {
        Invoke-WebRequest -Uri "https://raw.githubusercontent.com/$Owner/$Repo/$Commit/install-theme.ps1" `
                -OutFile $NewSelf -UseBasicParsing
        $newBytes = [System.IO.File]::ReadAllBytes($NewSelf)
        $oldBytes = [System.IO.File]::ReadAllBytes($Self)
        $same = ($newBytes.Length -eq $oldBytes.Length) -and
                -not (Compare-Object $newBytes $oldBytes -SyncWindow 0 | Select-Object -First 1)
    }
    catch {
        Write-Warning "Could not download the latest $(Split-Path -Leaf $Self); continuing with this version. $($_.Exception.Message)"
        $same = $true
    }

    if ($same -or $newBytes.Length -eq 0) {
        if (Test-Path -LiteralPath $NewSelf) { Remove-Item -LiteralPath $NewSelf -Force }
    }
    else {
        # PowerShell has parsed this whole script already, so replacing the file is safe
        Move-Item -LiteralPath $NewSelf -Destination $Self -Force
        Write-Host "Updated $(Split-Path -Leaf $Self) to $Commit, restarting..."
        $env:THEME_INSTALLER_RESTARTED = '1'
        $env:THEME_INSTALLER_COMMIT    = $Commit
        try {
            $global:LASTEXITCODE = 0
            & $Self @PSBoundParameters
            exit $LASTEXITCODE
        }
        finally {
            # Environment variables outlive the script in this session: clear them
            Remove-Item Env:\THEME_INSTALLER_RESTARTED, Env:\THEME_INSTALLER_COMMIT -ErrorAction SilentlyContinue
        }
    }
}

$DestPath = [System.IO.Path]::GetFullPath([System.IO.Path]::Combine($PWD.Path, $Dest))

$destHasContent = (Test-Path -LiteralPath $DestPath -PathType Container) -and
        [bool](Get-ChildItem -LiteralPath $DestPath -Force | Select-Object -First 1)

$mode = if ($Install) { 'install' } elseif ($Update) { 'update' } else { '' }

if ($destHasContent -and -not $mode) {
    $kept    = ($Preserve | ForEach-Object { "$Dest\$_" }) -join ', '
    $choices = @(
        [System.Management.Automation.Host.ChoiceDescription]::new('&Install', 'Delete the folder and extract a fresh copy'),
        [System.Management.Automation.Host.ChoiceDescription]::new('&Update',  "Overwrite everything except: $kept"),
        [System.Management.Automation.Host.ChoiceDescription]::new('&Cancel',  'Do nothing')
    )
    $answer = $Host.UI.PromptForChoice("'$DestPath' already exists.", 'What would you like to do?', $choices, 2)
    switch ($answer) {
        0 { $mode = 'install' }
        1 { $mode = 'update' }
        default {
            Write-Host "Aborted. '$DestPath' was left untouched."
            exit 1
        }
    }
}

# Nothing to overwrite: just a fresh install
if (-not $mode) { $mode = 'install' }

# "install" deletes DEST: confirm first when it has content, unless -Force was given
if ($mode -eq 'install' -and $destHasContent -and -not $Force) {
    $kept    = ($Preserve | ForEach-Object { "$Dest\$_" }) -join ', '
    $choices = @(
        [System.Management.Automation.Host.ChoiceDescription]::new('&Yes', "Delete '$DestPath' and extract a fresh copy"),
        [System.Management.Automation.Host.ChoiceDescription]::new('&No',  'Do nothing')
    )
    try {
        $answer = $Host.UI.PromptForChoice("'$DestPath' is not empty.",
                "Install deletes everything in it, including: $kept. Overwrite it?", $choices, 1)
    }
    catch {
        # No way to ask, e.g. powershell -NonInteractive
        throw "'$DestPath' is not empty and there is no way to confirm overwriting it. Re-run with -Force to overwrite it, or with -Update."
    }
    if ($answer -ne 0) {
        Write-Host "Aborted. '$DestPath' was left untouched."
        exit 1
    }
}

# Show how the project's copy of a file differs from the theme's
function Show-FileDiff {
    param([string]$Yours, [string]$Theme, [string]$YoursText, [string]$ThemeText)

    if (Get-Command git -ErrorAction SilentlyContinue) {
        # Unified diff; forward slashes keep git from quoting the paths, so the temporary
        # staging path can be shown as theme/<file>. The autocrlf settings silence line-ending warnings.
        $yoursPath = $Yours -replace '\\', '/'
        $themePath = $Theme -replace '\\', '/'
        $themeName = "$Src/$(Split-Path -Leaf $Theme)"
        git -c core.autocrlf=false -c core.safecrlf=false --no-pager diff --no-index --no-prefix --ignore-cr-at-eol -- $yoursPath $themePath |
                ForEach-Object { $_.Replace($themePath, $themeName) } |
                Write-Host
        # git exits with 1 when the files differ, which is expected here
        $global:LASTEXITCODE = 0
    }
    else {
        # Without git: list the lines found only in one of the two files
        Compare-Object ($YoursText -split "`n") ($ThemeText -split "`n") |
                ForEach-Object {
                    if ($_.SideIndicator -eq '<=') { "- (yours) $($_.InputObject)" }
                    else                           { "+ (theme) $($_.InputObject)" }
                } |
                Write-Host
    }
}

# GitHub names the archive's top-level folder "<repo>-<commit>"
$Top     = "$Repo-$Commit"
$Url     = "https://github.com/$Owner/$Repo/archive/$Commit.tar.gz"
$TmpFile = Join-Path ([System.IO.Path]::GetTempPath()) "$Repo-$([guid]::NewGuid()).tar.gz"
$Stage   = Join-Path ([System.IO.Path]::GetTempPath()) "$Repo-$([guid]::NewGuid())"

try {
    New-Item -ItemType Directory -Path $Stage -Force | Out-Null

    Invoke-WebRequest -Uri $Url -OutFile $TmpFile -UseBasicParsing

    # Extract only the SRC subfolder into the staging folder
    tar.exe -xzf $TmpFile --strip-components=2 -C $Stage "$Top/$Src"
    if ($LASTEXITCODE -ne 0) {
        throw "tar failed with exit code $LASTEXITCODE (does '$Src/' exist on branch '$Branch'?)"
    }

    # Before anything in DEST is deleted or overwritten, decide about each customisable file.
    # "Keep" puts the project's copy in the staging folder, so the copy below writes it back.
    foreach ($f in $CheckFiles) {
        $yours = Join-Path $DestPath $f
        $theme = Join-Path $Stage $f
        if (-not ((Test-Path -LiteralPath $yours -PathType Leaf) -and (Test-Path -LiteralPath $theme -PathType Leaf))) {
            continue
        }

        # Line endings are ignored, so a CRLF checkout does not count as a change
        $yoursText = [System.IO.File]::ReadAllText($yours) -replace "`r", ''
        $themeText = [System.IO.File]::ReadAllText($theme) -replace "`r", ''
        if ($yoursText -ceq $themeText) { continue }

        $choice = $Config
        if (-not $choice) {
            $choices = @(
                [System.Management.Automation.Host.ChoiceDescription]::new('&Keep',    'Keep your version'),
                [System.Management.Automation.Host.ChoiceDescription]::new('&Replace', "Use the theme's version"),
                [System.Management.Automation.Host.ChoiceDescription]::new('&Diff',    'Show the differences')
            )
            while (-not $choice) {
                try {
                    $answer = $Host.UI.PromptForChoice("'$yours' is different from the theme's version.",
                            'What would you like to do?', $choices, 0)
                }
                catch {
                    # No way to ask, e.g. powershell -NonInteractive
                    Write-Warning "'$yours' is different from the theme's version and there is no way to ask: keeping yours. Re-run with -Config Replace to use the theme's version."
                    $choice = 'Keep'
                    break
                }
                switch ($answer) {
                    0 { $choice = 'Keep' }
                    1 { $choice = 'Replace' }
                    2 { Show-FileDiff -Yours "$Dest/$f" -Theme $theme -YoursText $yoursText -ThemeText $themeText }
                }
            }
        }

        if ($choice -eq 'Keep') {
            Copy-Item -LiteralPath $yours -Destination $theme -Force
            Write-Host "Kept your '$yours'."
        }
        else {
            Write-Host "Replacing '$yours' with the theme's version."
        }
    }

    if ($mode -eq 'install') {
        if (Test-Path -LiteralPath $DestPath) {
            Remove-Item -LiteralPath $DestPath -Recurse -Force
        }
    }
    else {
        # Drop the protected items from the staged copy so they can't overwrite yours
        foreach ($p in $Preserve) {
            $staged = Join-Path $Stage $p
            if (Test-Path -LiteralPath $staged) {
                Remove-Item -LiteralPath $staged -Recurse -Force
            }
        }
    }

    New-Item -ItemType Directory -Path $DestPath -Force | Out-Null

    # Copy everything (including hidden files) into DEST, overwriting existing files
    Get-ChildItem -LiteralPath $Stage -Force |
            Copy-Item -Destination $DestPath -Recurse -Force

    # Record where the files came from (UTF-8 without BOM, LF line endings)
    $stamp = (Get-Date).ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ssZ')
    $info  = @(
        "repository=$Owner/$Repo"
        "branch=$Branch"
        "commit=$Commit"
        "mode=$mode"
        "date=$stamp"
    ) -join "`n"
    [System.IO.File]::WriteAllText((Join-Path $DestPath $VersionFile), "$info`n", [System.Text.UTF8Encoding]::new($false))
}
finally {
    if (Test-Path -LiteralPath $TmpFile) { Remove-Item -LiteralPath $TmpFile -Force }
    if (Test-Path -LiteralPath $Stage)   { Remove-Item -LiteralPath $Stage -Recurse -Force }
}

Write-Host "Done ($mode): $Owner/$Repo@$Branch ($Commit):$Src/ -> $DestPath"