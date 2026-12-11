# Agent Skills

A personal, reusable collection of skills for AI coding agents.

This repository is the canonical home for skills that should be shared across projects, machines, and compatible agents. Project-specific instructions stay in their project repositories; MADK's multi-agent coordination protocol stays in MADK.

## Skills

| Skill | Purpose |
| --- | --- |
| [readme-design](skills/readme-design/SKILL.md) | Create concise, product-first GitHub READMEs with authentic visuals and verified setup instructions. |

Each skill lives in its own directory under \`skills/\` and contains a \`SKILL.md\`. Supporting references and assets live beside it.

## Install skills

The installers copy every skill directory containing a \`SKILL.md\` into the standard personal skill locations for Codex and Claude Code. Re-run them after pulling repository updates.

### Windows (PowerShell)

\`\`\`powershell
git clone https://github.com/weiyuzzz/agent-skills.git
cd agent-skills
.\\scripts\\install.ps1
\`\`\`

To also install the skills into a specific project:

\`\`\`powershell
.\\scripts\\install.ps1 -ProjectPath "D:\\Projects\\MyProject"
\`\`\`

### macOS / Linux

\`\`\`bash
git clone https://github.com/weiyuzzz/agent-skills.git
cd agent-skills
bash scripts/install.sh
\`\`\`

To also install the skills into a specific project:

\`\`\`bash
bash scripts/install.sh /path/to/project
\`\`\`

### Install locations

| Agent | Global location | Project-local location |
| --- | --- | --- |
| Codex | \`~/.agents/skills/\` | \`.agents/skills/\` |
| Claude Code | \`~/.claude/skills/\` | \`.claude/skills/\` |

Other agents can use these skills by placing the relevant skill directory in their documented skill search path. Skill discovery and supported frontmatter can vary by agent; check each agent's current documentation.

## Add a skill

1. Create \`skills/<skill-name>/SKILL.md\` with valid skill frontmatter.
2. Put supporting material in subdirectories such as \`references/\`, \`scripts/\`, or \`assets/\`.
3. Add the skill to the catalog above.
4. Run the installers to sync the updated collection to your local agents.

Keep skill folders directly under \`skills/\` so the installer can discover them consistently. Do not put project-specific business rules here unless they are intentionally reusable across projects.

## Repository boundaries

- **Agent Skills:** reusable capabilities shared across projects and agents.
- **MADK:** multi-agent roles, coordination, handoffs, and project-state protocols.
- **Project repositories:** product-specific requirements, conventions, and business context.

## Contributing

Keep skills focused, verifiable, and portable. Prefer explicit workflows and quality checks over vague instructions. Never include credentials, private user data, or project secrets.
