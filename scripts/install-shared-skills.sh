#!/usr/bin/env bash
set -eu

root=$(cd "$(dirname "$0")/.." && pwd -P)
skills=$HOME/.agents/skills
mkdir -p "$skills/project_skills"

link_skill() {
  local src=$1 dest=$skills/$2
  if [[ ! -d $src ]]; then
    printf 'Skipping unavailable skill directory: %s\n' "$src" >&2
  elif [[ -L $dest && $dest -ef $src ]]; then
    return 0
  elif [[ -e $dest || -L $dest ]]; then
    printf 'Refusing to overwrite %s\n' "$dest" >&2
    exit 1
  else
    ln -s "$src" "$dest"
  fi
}

for group in delivery-workflow development-skill-pack find-skills image-generation \
             impeccable implementation-guides linux-browser-control; do
  link_skill "$root/agent-specs/engineering/skills/$group" "$group"
done
for skill in project-agents-md-skill project-skill-author; do
  link_skill "$root/agent-specs/coordination/skills/$skill" "project_skills/$skill"
done
link_skill "$root/agent-specs/productivity/skills/obsidian-notes" obsidian-notes
