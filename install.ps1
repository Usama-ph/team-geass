# Installs the Team Geass agents for Claude Code.
#   .\install.ps1                 -> user level (~/.claude), available in every project
#   .\install.ps1 -Project C:\code\my-app   -> only for that project
param([string]$Project)

$root = if ($Project) { Join-Path $Project ".claude" } else { Join-Path $HOME ".claude" }
$agents = Join-Path $root "agents"
$commands = Join-Path $root "commands"
New-Item -ItemType Directory -Force $agents, $commands | Out-Null

Copy-Item "$PSScriptRoot\lelouch\lelouch-orchestrator.md", "$PSScriptRoot\erwin\erwin-planner.md", "$PSScriptRoot\senku\senku-fullstack.md", "$PSScriptRoot\l\l-qa.md" $agents -Force
Copy-Item "$PSScriptRoot\lelouch\commands\geass.md" $commands -Force

Write-Host "Installed Team Geass into $root"
Write-Host "Start with:  claude --agent lelouch-orchestrator   or type /geass <brief> in any session"
