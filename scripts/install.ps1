[CmdletBinding()]
param(
    [string]$ProjectPath
)

$ErrorActionPreference = "Stop"
$SourceRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot "..\skills"))

if (-not (Test-Path -LiteralPath $SourceRoot -PathType Container)) {
    throw "Skills directory not found: $SourceRoot"
}

function Install-Skills {
    param([Parameter(Mandatory = $true)][string]$SkillsRoot)

    New-Item -ItemType Directory -Path $SkillsRoot -Force | Out-Null
    $count = 0

    Get-ChildItem -LiteralPath $SourceRoot -Directory | ForEach-Object {
        $skillFile = Join-Path $_.FullName "SKILL.md"
        if (Test-Path -LiteralPath $skillFile -PathType Leaf) {
            $destination = Join-Path $SkillsRoot $_.Name
            New-Item -ItemType Directory -Path $destination -Force | Out-Null
            Copy-Item -Path (Join-Path $_.FullName "*") -Destination $destination -Recurse -Force
            Write-Host "Installed $($_.Name) -> $destination"
            $count++
        }
    }

    if ($count -eq 0) {
        Write-Warning "No skill directories containing SKILL.md were found in $SourceRoot"
    }
}

Install-Skills -SkillsRoot (Join-Path $HOME ".agents\skills")
Install-Skills -SkillsRoot (Join-Path $HOME ".claude\skills")

if ($ProjectPath) {
    if (-not (Test-Path -LiteralPath $ProjectPath -PathType Container)) {
        throw "Project directory does not exist: $ProjectPath"
    }
    $project = (Resolve-Path -LiteralPath $ProjectPath).Path
    Install-Skills -SkillsRoot (Join-Path $project ".agents\skills")
    Install-Skills -SkillsRoot (Join-Path $project ".claude\skills")
}

Write-Host "Done. Restart or refresh your agents to reload skills."
