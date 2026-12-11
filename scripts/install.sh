#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "$0")" && pwd)"
SOURCE_ROOT="$(cd -- "$SCRIPT_DIR/../skills" && pwd)"

install_skills() {
  local skills_root="$1"
  mkdir -p "$skills_root"
  local count=0

  for skill_dir in "$SOURCE_ROOT"/*; do
    [[ -d "$skill_dir" ]] || continue
    [[ -f "$skill_dir/SKILL.md" ]] || continue

    local destination="$skills_root/$(basename "$skill_dir")"
    mkdir -p "$destination"
    cp -R "$skill_dir/." "$destination/"
    printf 'Installed %s -> %s\n' "$(basename "$skill_dir")" "$destination"
    count=$((count + 1))
  done

  if (( count == 0 )); then
    printf 'No skill directories containing SKILL.md found in %s\n' "$SOURCE_ROOT" >&2
  fi
}

install_skills "$HOME/.agents/skills"
install_skills "$HOME/.claude/skills"

if [[ "\${1:-}" != "" ]]; then
  project_path="$1"
  if [[ ! -d "$project_path" ]]; then
    printf 'Project directory does not exist: %s\n' "$project_path" >&2
    exit 1
  fi
  project_path="$(cd -- "$project_path" && pwd)"
  install_skills "$project_path/.agents/skills"
  install_skills "$project_path/.claude/skills"
fi

echo "Done. Restart or refresh your agents to reload skills."
