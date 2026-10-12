#!/usr/bin/env sh
# Manual install without the plugin system (prefer `/plugin install`, see README).
#   ./install.sh                  -> user level (~/.claude), available in every project
#   ./install.sh /path/to/my-app  -> only for that project
set -e
here=$(cd "$(dirname "$0")" && pwd)
if [ -n "$1" ]; then root="$1/.claude"; else root="$HOME/.claude"; fi

mkdir -p "$root/agents" "$root/skills/geass"
for p in lelouch erwin senku l; do cp "$here/$p/agents/"*.md "$root/agents/"; done
cp "$here/lelouch/skills/geass/SKILL.md" "$root/skills/geass/"

echo "Installed Team Geass into $root"
echo "Start with /geass <brief> in any Claude Code session"
