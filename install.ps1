# Install every skill in this X-SKILLS pack for agents that read SKILL.md folders.
#
#   .\install.ps1                  # ~/.agents/skills and ~/.claude/skills
#   .\install.ps1 -Target agents   # Codex, Gemini CLI, Copilot, Cursor, Grok Build, OpenCode
#   .\install.ps1 -Target claude   # Claude Code
#   .\install.ps1 -Target DIR      # any other skills folder
#   .\install.ps1 -Uninstall       # remove what this script installed
#   .\install.ps1 -Force           # also replace a skill folder it didn't install
#
# It only replaces a folder it installed before (marked with .x-skills-install),
# so a skill of yours with the same name is left alone unless you pass -Force.

param(
  [string]$Target = "all",
  [switch]$Uninstall,
  [switch]$Force
)

$ErrorActionPreference = "Stop"
$Src = Join-Path $PSScriptRoot "skills"
$Mark = ".x-skills-install"
$LegacyMark = ".x-engage-install"

switch ($Target) {
  "all"    { $Dirs = @((Join-Path $HOME ".agents/skills"), (Join-Path $HOME ".claude/skills")) }
  "agents" { $Dirs = @((Join-Path $HOME ".agents/skills")) }
  "claude" { $Dirs = @((Join-Path $HOME ".claude/skills")) }
  default  { $Dirs = @($Target) }
}

$skills = Get-ChildItem -Directory $Src
if (-not $skills) {
  throw "no skill folders under $Src"
}

foreach ($dir in $Dirs) {
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  foreach ($skill in $skills) {
    $dest = Join-Path $dir $skill.Name
    $marked = (Test-Path (Join-Path $dest $Mark)) -or (Test-Path (Join-Path $dest $LegacyMark))
    if ($Uninstall) {
      if ($marked) { Remove-Item -Recurse -Force $dest; Write-Host "removed   $dest" }
      continue
    }
    if ((Test-Path $dest) -and -not $marked -and -not $Force) {
      Write-Host "skipped   $dest (not installed by this script; use -Force to replace)"
      continue
    }
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    Copy-Item -Recurse $skill.FullName $dest
    Remove-Item -Force -ErrorAction SilentlyContinue (Join-Path $dest $LegacyMark)
    New-Item -ItemType File -Force -Path (Join-Path $dest $Mark) | Out-Null
    Write-Host "installed $dest"
  }
}

if (-not $Uninstall) {
  Write-Host "Done. Open a new chat, then try: /x-engage @yourhandle"
}
