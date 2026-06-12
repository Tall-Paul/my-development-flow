# link.ps1 — integrate my-development-flow into Claude Code (no admin required).
#
# Uses directory JUNCTIONS (not symlinks) so it works without elevation, while still
# giving edit-in-place-live behaviour. Repoints the UserPromptSubmit hook at this repo's
# injector. Idempotent: safe to re-run. Backs up settings.json before touching it.
#
#   pwsh -File link.ps1

$ErrorActionPreference = "Stop"
$repo   = Split-Path -Parent $MyInvocation.MyCommand.Path
$claude = Join-Path $env:USERPROFILE ".claude"

function Link-Dir($linkPath, $target) {
    if (-not (Test-Path $target)) { throw "Target missing: $target" }
    $parent = Split-Path -Parent $linkPath
    if (-not (Test-Path $parent)) { New-Item -ItemType Directory -Force $parent | Out-Null }
    if (Test-Path $linkPath) {
        $item = Get-Item $linkPath -Force
        if ($item.LinkType) { Remove-Item $linkPath -Force -Recurse }   # existing junction/symlink
        else { throw "Refusing to replace real directory: $linkPath (move it first)" }
    }
    New-Item -ItemType Junction -Path $linkPath -Target $target | Out-Null
    Write-Host "  junction  $linkPath  ->  $target" -ForegroundColor Green
}

Write-Host "Integrating my-development-flow..." -ForegroundColor Cyan

# 1. Skill (live) — ~/.claude/skills/my-flow -> repo skill dir
Link-Dir (Join-Path $claude "skills\my-flow") (Join-Path $repo "claude\skills\my-flow")

# 2. Commands (live, namespaced as /myflow:*) — ~/.claude/commands/myflow -> repo commands
Link-Dir (Join-Path $claude "commands\myflow") (Join-Path $repo "claude\commands")

# 3. Repoint the UserPromptSubmit hook at this repo's injector (operating-mode is read live)
$settingsPath = Join-Path $claude "settings.json"
$node = "C:/Program Files/nodejs/node.exe"
$injector = (Join-Path $repo "claude\hooks\inject-my-flow.cjs") -replace '\\','/'
$cmd = "`"$node`" `"$injector`" UserPromptSubmit"

if (Test-Path $settingsPath) {
    Copy-Item $settingsPath "$settingsPath.bak" -Force
    $j = Get-Content $settingsPath -Raw | ConvertFrom-Json
    if (-not $j.hooks) { $j | Add-Member -NotePropertyName hooks -NotePropertyValue ([pscustomobject]@{}) -Force }
    $hookEntry = [pscustomobject]@{ hooks = @([pscustomobject]@{ type = "command"; command = $cmd; timeout = 5 }) }
    $j.hooks | Add-Member -NotePropertyName UserPromptSubmit -NotePropertyValue @($hookEntry) -Force
    ($j | ConvertTo-Json -Depth 100) | Set-Content $settingsPath -Encoding UTF8
    Write-Host "  hook      UserPromptSubmit -> inject-my-flow.cjs (backup: settings.json.bak)" -ForegroundColor Green
} else {
    Write-Host "  WARNING: $settingsPath not found — add the UserPromptSubmit hook manually." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Done. Restart Claude Code (or open /hooks once) for the hook change to take effect." -ForegroundColor Cyan
Write-Host "Everything under this repo is now live-edited via the junctions above." -ForegroundColor DarkGray
