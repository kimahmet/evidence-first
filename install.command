#!/bin/sh
set -eu
cd "$(dirname "$0")"
dest="$HOME/.agents/skills/evidence-first"
test -s SKILL.md
mkdir -p "$(dirname "$dest")"
mkdir "$dest" || { echo "Cannot create destination. Existing installs are preserved." >&2; exit 1; }
cp SKILL.md "$dest/SKILL.md"
cmp SKILL.md "$dest/SKILL.md"
echo 'Copy verified. In a new session, check whether $evidence-first is available.'
