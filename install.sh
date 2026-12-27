#!/usr/bin/env bash
# Claude Code: copy the skill into its own folder under ~/.claude/skills.
# Copies, never symlinks.
set -eu; cd "$(dirname "$0")"
dest=~/.claude/skills/code-style
mkdir -p "$dest"
cp SKILL.md "$dest"/
rm -rf "$dest/hooks" "$dest/.claude-plugin"
echo "installed: $dest"

# Auto-update: ~/.claude/skill-updates/update.sh reinstalls this skill with this same command
# when the source repository's main has moved past this install.
bash update.sh register "$dest" "$@"

# Codex always reads ~/.codex/AGENTS.md. --codex writes this skill there as a
# marked block, which a later install replaces in place.
if [ "${1:-}" = "--codex" ]; then
  /usr/bin/env python3 - "${CODEX_HOME:-$HOME/.codex}/AGENTS.md" "code-style" "SKILL.md" <<'CODEX'
import os, re, sys
path, name, src = sys.argv[1:4]
body = open(src).read()
if body.startswith("---\n"):
    body = body.split("\n---\n", 1)[1]
block = f"<!-- {name}:begin -->\n{body.strip()}\n<!-- {name}:end -->"
old = open(path).read() if os.path.exists(path) else ""
pat = re.compile(rf"<!-- {re.escape(name)}:begin -->.*?<!-- {re.escape(name)}:end -->", re.S)
if pat.search(old):
    new = pat.sub(lambda m: block, old)
else:
    new = (old.rstrip() + "\n\n" if old.strip() else "") + block + "\n"
os.makedirs(os.path.dirname(path), exist_ok=True)
open(path, "w").write(new)
print(f"installed: {name} block in {path}")
CODEX
fi
echo "claude.ai: download the GitHub zip (Code > Download ZIP) and upload it under Settings > Customize > Skills"
echo "To load it reliably, add this line to the \"Skills to load\" block in ~/.claude/CLAUDE.md:"
echo "- code-style: any turn that writes, edits or reviews code."
