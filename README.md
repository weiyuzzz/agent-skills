# Agent Skills

A personal, reusable collection of skills for AI coding agents.

This repository is the canonical home for skills that should be shared across projects, machines, and compatible agents. Project-specific instructions stay in their project repositories; MADK's multi-agent coordination protocol stays in MADK.

## Skills

| Skill | Purpose |
| --- | --- |
| [readme-design](skills/readme-design/SKILL.md) | Create concise, product-first GitHub READMEs with authentic visuals and verified setup instructions. |

| [ui-ux-pro-max](skills/ui-ux-pro-max/SKILL.md) | Research UI patterns, palettes, typography, and design systems. [Source](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill/blob/a3cceff753ff78e86908584bf1c36e4fbfb4365b/.claude/skills/ui-ux-pro-max/SKILL.md) |
| [design-taste-frontend](skills/design-taste-frontend/SKILL.md) | Plan layouts and visual direction for public websites. [Source](https://github.com/Leonxlnx/taste-skill/blob/952435f63acece7d2fcb4b4d3c1786c1c43603e0/skills/taste-skill/SKILL.md) |
| [impeccable](skills/impeccable/SKILL.md) | Review and refine interface design and accessibility. [Source](https://github.com/pbakaus/impeccable/blob/f388303f505110443da84e3c7c0fb5901d578937/.agents/skills/impeccable/SKILL.md) |
| [frontend-design](skills/frontend-design/SKILL.md) | Build distinctive frontend interfaces. [Source](https://github.com/anthropics/skills/blob/c82f95bc9d46711013adb11f692bcd915f559ce0/skills/frontend-design/SKILL.md) |
| [emil-design-eng](skills/emil-design-eng/SKILL.md) | Tune interactions, motion, and visual details. [Source](https://github.com/emilkowalski/skills/blob/f2a50de0df80919bea4a498af1c7d2b38bce5ebf/skills/emil-design-eng/SKILL.md) |
| [apple-design](skills/apple-design/SKILL.md) | Apply Apple design conventions. [Source](https://github.com/emilkowalski/skills/blob/f2a50de0df80919bea4a498af1c7d2b38bce5ebf/skills/apple-design/SKILL.md) |
| [web-design-guidelines](skills/web-design-guidelines/SKILL.md) | Check interfaces against Web Interface Guidelines. [Source](https://github.com/vercel-labs/agent-skills/blob/5a37a6329fbad3666c3207392a6a7c0110e92efb/skills/web-design-guidelines/SKILL.md) |
| [playwright-interactive](skills/playwright-interactive/SKILL.md) | Test browser interactions and inspect screenshots using a persistent REPL. [Source](https://github.com/openai/skills) |
| [frontend-components](skills/frontend-components/SKILL.md) | Pick proven component/motion libraries (sonner, cmdk, dnd-kit, TanStack Table, number-flow…) instead of hand-building UI primitives. Catalog in [catalog/components.yaml](catalog/components.yaml), bundles via `scripts/add-components.*`. |

Each skill lives in its own directory under `skills/` and contains a `SKILL.md`. Supporting references and assets live beside it.

## Install skills

The installers copy every skill directory containing a `SKILL.md` into the standard personal skill locations for Codex and Claude Code. Re-run them after pulling repository updates.

### Windows (PowerShell)

```powershell
git clone https://github.com/weiyuzzz/agent-skills.git
cd agent-skills
.\scripts\install.ps1
```

To also install the skills into a specific project:

```powershell
.\scripts\install.ps1 -ProjectPath "D:\Projects\MyProject"
```

### macOS / Linux

```bash
git clone https://github.com/weiyuzzz/agent-skills.git
cd agent-skills
bash scripts/install.sh
```

To also install the skills into a specific project:

```bash
bash scripts/install.sh /path/to/project
```

### Install locations

| Agent | Global location | Project-local location |
| --- | --- | --- |
| Codex | `~/.agents/skills/` | `.agents/skills/` |
| Claude Code | `~/.claude/skills/` | `.claude/skills/` |

Other agents can use these skills by placing the relevant skill directory in their documented skill search path. Skill discovery and supported frontmatter can vary by agent; check each agent's current documentation.

## Add a skill

1. Create `skills/<skill-name>/SKILL.md` with valid skill frontmatter.
2. Put supporting material in subdirectories such as `references/`, `scripts/`, or `assets/`.
3. Add the skill to the catalog above.
4. Run the installers to sync the updated collection to your local agents.

Keep skill folders directly under `skills/` so the installer can discover them consistently. Do not put project-specific business rules here unless they are intentionally reusable across projects.

## Repository boundaries

- **Agent Skills:** reusable capabilities shared across projects and agents.
- **MADK:** multi-agent roles, coordination, handoffs, and project-state protocols.
- **Project repositories:** product-specific requirements, conventions, and business context.

## Contributing

Keep skills focused, verifiable, and portable. Prefer explicit workflows and quality checks over vague instructions. Never include credentials, private user data, or project secrets.
