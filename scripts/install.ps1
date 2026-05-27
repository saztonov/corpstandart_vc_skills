param(
  [ValidateSet("User","Project")] [string] $Scope = "User",
  [ValidateSet("Claude","Codex","Both")] [string] $Target = "Both",
  [ValidateSet("Copy","Symlink")] [string] $Mode = "Copy",
  [string] $ProjectRoot = (Get-Location).Path
)

$RepoRoot = Split-Path -Parent $PSScriptRoot
$Source = Join-Path $RepoRoot "dist/skills"

function Install-Skills($Dest) {
  New-Item -ItemType Directory -Force -Path $Dest | Out-Null
  Get-ChildItem -Path $Source -Directory | ForEach-Object {
    $targetPath = Join-Path $Dest $_.Name
    if (Test-Path $targetPath) {
      Remove-Item -Recurse -Force $targetPath
    }
    if ($Mode -eq "Symlink") {
      New-Item -ItemType SymbolicLink -Path $targetPath -Target $_.FullName | Out-Null
    } else {
      Copy-Item -Recurse -Path $_.FullName -Destination $targetPath
    }
  }
  Write-Host "Installed skills to $Dest"
}

if ($Scope -eq "User") {
  if ($Target -eq "Claude" -or $Target -eq "Both") {
    Install-Skills (Join-Path $HOME ".claude/skills")
  }
  if ($Target -eq "Codex" -or $Target -eq "Both") {
    Install-Skills (Join-Path $HOME ".agents/skills")
    $CodexHome = Join-Path $HOME ".codex"
    New-Item -ItemType Directory -Force -Path $CodexHome | Out-Null
    $agentsPath = Join-Path $CodexHome "AGENTS.md"
    if (!(Test-Path $agentsPath)) {
      Copy-Item (Join-Path $RepoRoot "AGENTS.md") $agentsPath
      Write-Host "Created $agentsPath"
    }
  }
} else {
  if ($Target -eq "Claude" -or $Target -eq "Both") {
    Install-Skills (Join-Path $ProjectRoot ".claude/skills")
    $claudePath = Join-Path $ProjectRoot "CLAUDE.md"
    if (!(Test-Path $claudePath)) {
      Copy-Item (Join-Path $RepoRoot "CLAUDE.md") $claudePath
      Write-Host "Created $claudePath"
    } else {
      Write-Host "CLAUDE.md already exists; review and merge corporate guidance manually."
    }
  }
  if ($Target -eq "Codex" -or $Target -eq "Both") {
    Install-Skills (Join-Path $ProjectRoot ".agents/skills")
    $agentsPath = Join-Path $ProjectRoot "AGENTS.md"
    if (!(Test-Path $agentsPath)) {
      Copy-Item (Join-Path $RepoRoot "AGENTS.md") $agentsPath
      Write-Host "Created $agentsPath"
    } else {
      Write-Host "AGENTS.md already exists; review and merge corporate guidance manually."
    }
  }
}
