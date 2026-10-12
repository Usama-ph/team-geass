# Manual install without the plugin system (prefer `/plugin install`, see README).
#   .\install.ps1                          -> user level (~/.claude), available in every project
#   .\install.ps1 -Project C:\code\my-app  -> only for that project
param([string]$Project)

$root = if ($Project) { Join-Path $Project ".claude" } else { Join-Path $HOME ".claude" }
$agents = Join-Path $root "agents"
$skill = Join-Path $root "skills\geass"
New-Item -ItemType Directory -Force $agents, $skill | Out-Null

foreach ($p in "lelouch", "erwin", "senku", "l") { Copy-Item "$PSScriptRoot\$p\agents\*.md" $agents -Force }
Copy-Item "$PSScriptRoot\lelouch\skills\geass\SKILL.md" $skill -Force

Write-Host "Installed Team Geass into $root"
Write-Host "Start with /geass <brief> in any Claude Code session"
