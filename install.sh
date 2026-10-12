#!/usr/bin/env sh
# Installs the Team Geass agents for Claude Code.
#   ./install.sh                  -> user level (~/.claude), available in every project
#   ./install.sh /path/to/my-app  -> only for that project
set -e
here=$(cd "$(dirname "$0")" && pwd)
if [ -n "$1" ]; then root="$1/.claude"; else root="$HOME/.claude"; fi

mkdir -p "$root/agents" "$root/commands"
cp "$here/lelouch/lelouch-orchestrator.md" "$here/erwin/erwin-planner.md" \
   "$here/senku/senku-fullstack.md" "$here/l/l-qa.md" "$root/agents/"
cp "$here/lelouch/commands/geass.md" "$root/commands/"

echo "Installed Team Geass into $root"
echo "Start with:  claude --agent lelouch-orchestrator   or type /geass <brief> in any session"
