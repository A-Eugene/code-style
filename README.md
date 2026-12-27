# code-style

A Claude Code skill with shared coding rules. Load it on any turn that writes,
edits or reviews code.

```bash
git clone https://github.com/A-Eugene/code-style && code-style/install.sh
```

`install.sh` copies the skill into `~/.claude/skills/code-style`. Add `--codex`
to also write it into `~/.codex/AGENTS.md`. For one repo only, copy `SKILL.md`
into that repo's `.claude/skills/code-style/`.

`install.sh` also turns on auto-update, through one hook that serves every skill installed this way (`~/.claude/skill-updates/update.sh`). When a session starts or you send a message, it checks GitHub in the background, at most once every 10 minutes per machine. When `main` has moved past the installed commit, it reinstalls with the same command. The next message in an open session tells Claude to load the skill again if its text changed. An install from uncommitted or unpushed changes is left alone. The result of the last check is in `~/.claude/skill-updates/log`.
