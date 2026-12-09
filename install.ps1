# Install x-engage for any agent that reads Agent Skills (SKILL.md folders).
#
#   .\install.ps1                  # ~/.agents/skills and ~/.claude/skills
#   .\install.ps1 -Target agents   # Codex, Gemini CLI, Copilot, Cursor, Grok Build, OpenCode
#   .\install.ps1 -Target claude   # Claude Code
#   .\install.ps1 -Target DIR      # any other skills folder
#   .\install.ps1 -Uninstall       # remove what this script installed
#   .\install.ps1 -Force           # also replace an x-engage folder it didn't install
#
# It only replaces a folder it installed before (marked with .x-engage-install),
# so a skill of yours with the same name is left alone unless you pass -Force.

param(
  [string]$Target = "all",
  [switch]$Uninstall,
  [switch]$Force
)

$ErrorActionPreference = "Stop"
$Src = Join-Path $PSScriptRoot "skills/x-engage"
$Mark = ".x-engage-install"

switch ($Target) {
  "all"    { $Dirs = @((Join-Path $HOME ".agents/skills"), (Join-Path $HOME ".claude/skills")) }
  "agents" { $Dirs = @((Join-Path $HOME ".agents/skills")) }
  "claude" { $Dirs = @((Join-Path $HOME ".claude/skills")) }
  default  { $Dirs = @($Target) }
}

foreach ($dir in $Dirs) {
  $dest = Join-Path $dir "x-engage"
  $marked = Test-Path (Join-Path $dest $Mark)
  if ($Uninstall) {
    if ($marked) { Remove-Item -Recurse -Force $dest; Write-Host "removed   $dest" }
    continue
  }
  if ((Test-Path $dest) -and -not $marked -and -not $Force) {
    Write-Host "skipped   $dest (not installed by this script; use -Force to replace)"
    continue
  }
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
  Copy-Item -Recurse $Src $dest
  New-Item -ItemType File -Force -Path (Join-Path $dest $Mark) | Out-Null
  Write-Host "installed $dest"
}

if (-not $Uninstall) {
  Write-Host "Done. Open a new chat in your agent, then type: /x-engage @yourhandle"
}
