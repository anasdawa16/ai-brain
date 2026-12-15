<#
.SYNOPSIS
    Idempotently links the Obsidian AI Brain vault to Antigravity, Claude Code, and Codex on Windows.
#>
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

$VaultRoot = Split-Path -Parent $PSScriptRoot
$GlobalRules = Join-Path $VaultRoot '00-core\GLOBAL-RULES.md'
$MemoryIndex = Join-Path $VaultRoot '00-core\MEMORY-INDEX.md'
$SkillsRoot  = Join-Path $VaultRoot '04-skills'

foreach ($required in @($GlobalRules, $MemoryIndex, $SkillsRoot)) {
    if (-not (Test-Path -LiteralPath $required)) {
        throw "Required vault path not found: $required"
    }
}

$UserHome = $env:USERPROFILE

function Ensure-ParentDir {
    param([string]$Path)
    $parent = Split-Path -Parent $Path
    if ($parent -and -not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
}

function Link-File {
    param(
        [Parameter(Mandatory = $true)][string]$LinkPath,
        [Parameter(Mandatory = $true)][string]$TargetPath
    )

    Ensure-ParentDir -Path $LinkPath

    if (Test-Path -LiteralPath $LinkPath) {
        $item = Get-Item -LiteralPath $LinkPath -Force
        $isReparse = ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0
        $linkType = $item.LinkType

        if ($isReparse -or $linkType -in @('SymbolicLink', 'HardLink')) {
            Remove-Item -LiteralPath $LinkPath -Force
        }
        elseif (-not $item.PSIsContainer -and $item.Length -eq 0) {
            Remove-Item -LiteralPath $LinkPath -Force
        }
        elseif (-not $item.PSIsContainer) {
            $backupPath = "$LinkPath.bak"
            if (Test-Path -LiteralPath $backupPath) {
                $stamp = Get-Date -Format 'yyyyMMddHHmmss'
                $backupPath = "$LinkPath.$stamp.bak"
            }
            Move-Item -LiteralPath $LinkPath -Destination $backupPath -Force
            Write-Warning "Backed up existing file '$LinkPath' to '$backupPath'."
        }
        else {
            Write-Warning "Skipping '$LinkPath': path is a directory."
            return
        }
    }

    try {
        New-Item -ItemType SymbolicLink -Path $LinkPath -Target $TargetPath -ErrorAction Stop | Out-Null
        Write-Host "[SymbolicLink] $LinkPath -> $TargetPath" -ForegroundColor Green
    }
    catch {
        New-Item -ItemType HardLink -Path $LinkPath -Target $TargetPath -ErrorAction Stop | Out-Null
        Write-Host "[HardLink]     $LinkPath -> $TargetPath (Developer Mode off fallback)" -ForegroundColor Yellow
    }
}

function Link-Dir {
    param(
        [Parameter(Mandatory = $true)][string]$LinkPath,
        [Parameter(Mandatory = $true)][string]$TargetPath
    )

    Ensure-ParentDir -Path $LinkPath

    if (Test-Path -LiteralPath $LinkPath) {
        $item = Get-Item -LiteralPath $LinkPath -Force
        $isReparse = ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0
        if ($isReparse -or $item.LinkType -in @('Junction', 'SymbolicLink')) {
            # Use cmd rmdir on reparse points so Windows removes only the link, never target contents
            cmd /c "rmdir `"$LinkPath`"" | Out-Null
            if (Test-Path -LiteralPath $LinkPath) {
                Remove-Item -LiteralPath $LinkPath -Force
            }
        }
        elseif ($item.PSIsContainer) {
            $children = Get-ChildItem -LiteralPath $LinkPath -Force
            if ($children.Count -gt 0) {
                Write-Warning "Skipping non-empty real directory '$LinkPath'. Merge manually if needed."
                return
            }
            Remove-Item -LiteralPath $LinkPath -Force
        }
        else {
            Write-Warning "Skipping '$LinkPath': path exists as a file."
            return
        }
    }

    New-Item -ItemType Junction -Path $LinkPath -Target $TargetPath -ErrorAction Stop | Out-Null
    Write-Host "[Junction]     $LinkPath -> $TargetPath" -ForegroundColor Green
}

Write-Host "=== Linking Obsidian AI Brain ($VaultRoot) ===" -ForegroundColor Cyan

# 1. Antigravity (~/.gemini)
Link-File -LinkPath (Join-Path $UserHome '.gemini\GEMINI.md')                    -TargetPath $GlobalRules
Link-File -LinkPath (Join-Path $UserHome '.gemini\config\rules\GLOBAL-RULES.md') -TargetPath $GlobalRules
Link-File -LinkPath (Join-Path $UserHome '.gemini\config\rules\MEMORY-INDEX.md') -TargetPath $MemoryIndex
Link-Dir  -LinkPath (Join-Path $UserHome '.gemini\config\skills')                -TargetPath $SkillsRoot

# 2. Claude Code (~/.claude)
Link-File -LinkPath (Join-Path $UserHome '.claude\CLAUDE.md') -TargetPath $GlobalRules
Link-Dir  -LinkPath (Join-Path $UserHome '.claude\skills')    -TargetPath $SkillsRoot

# 3. Codex (~/.codex)
Link-File -LinkPath (Join-Path $UserHome '.codex\AGENTS.md') -TargetPath $GlobalRules

# Per-skill junctions for Codex so .system and existing skills stay intact
$codexSkillsDir = Join-Path $UserHome '.codex\skills'
if (-not (Test-Path -LiteralPath $codexSkillsDir)) {
    New-Item -ItemType Directory -Path $codexSkillsDir -Force | Out-Null
}
$vaultSkillDirs = Get-ChildItem -LiteralPath $SkillsRoot -Directory -Force | Where-Object { -not $_.Name.StartsWith('.') }
foreach ($skillDir in $vaultSkillDirs) {
    $destSkillLink = Join-Path $codexSkillsDir $skillDir.Name
    Link-Dir -LinkPath $destSkillLink -TargetPath $skillDir.FullName
}
if ($vaultSkillDirs.Count -eq 0) {
    Write-Host "[Info]         No custom skills in 04-skills yet; Codex .system & existing skills preserved." -ForegroundColor Gray
}

Write-Host ""
Write-Host "=== Verification Summary ===" -ForegroundColor Cyan
$checkPaths = @(
    (Join-Path $UserHome '.gemini\GEMINI.md'),
    (Join-Path $UserHome '.gemini\config\rules\GLOBAL-RULES.md'),
    (Join-Path $UserHome '.gemini\config\rules\MEMORY-INDEX.md'),
    (Join-Path $UserHome '.gemini\config\skills'),
    (Join-Path $UserHome '.claude\CLAUDE.md'),
    (Join-Path $UserHome '.claude\skills'),
    (Join-Path $UserHome '.codex\AGENTS.md')
)

foreach ($p in $checkPaths) {
    if (Test-Path -LiteralPath $p) {
        $it = Get-Item -LiteralPath $p -Force
        $lt = if ($it.LinkType) { $it.LinkType } else { 'File/Dir' }
        $tgt = if ($it.Target) { $it.Target -join ', ' } else { '(direct)' }
        Write-Host ("OK  [{0,-12}] {1} -> {2}" -f $lt, $p, $tgt)
    }
    else {
        Write-Host ("ERR [Missing     ] {0}" -f $p) -ForegroundColor Red
    }
}
