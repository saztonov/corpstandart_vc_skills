# Installation

## User-level install

PowerShell:

```powershell
git clone https://github.com/YOUR_ORG/corpstandart_vc_skills.git $env:USERPROFILE\.corpstandart_vc_skills
cd $env:USERPROFILE\.corpstandart_vc_skills
pwsh ./scripts/install.ps1 -Scope User -Target Both -Mode Copy
```

Bash:

```bash
git clone https://github.com/YOUR_ORG/corpstandart_vc_skills.git ~/.corpstandart_vc_skills
cd ~/.corpstandart_vc_skills
bash ./scripts/install.sh --scope user --target both --mode copy
```

## Project-level install

PowerShell:

```powershell
git submodule add https://github.com/YOUR_ORG/corpstandart_vc_skills.git .ai/corpstandart_vc_skills
pwsh ./.ai/corpstandart_vc_skills/scripts/install.ps1 -Scope Project -Target Both -Mode Copy -ProjectRoot .
```

Bash:

```bash
git submodule add https://github.com/YOUR_ORG/corpstandart_vc_skills.git .ai/corpstandart_vc_skills
bash ./.ai/corpstandart_vc_skills/scripts/install.sh --scope project --target both --mode copy --project-root .
```

## Paths

Claude Code:
- User: `~/.claude/skills`
- Project: `.claude/skills`

Codex:
- User: `~/.agents/skills`
- Project: `.agents/skills`

## Notes

Use copy mode by default on Windows. Use symlink mode only if your team is comfortable with symlink permissions.


## Recommended VS Code workflow

1. Install skills globally for both Claude Code and Codex.
2. Add this repo as submodule to each portal.
3. Run project-level install in the portal.
4. Open portal in VS Code.
5. In Claude Code/Codex prompt, explicitly name relevant skills.
6. For high-risk tasks, require human review before merge.
