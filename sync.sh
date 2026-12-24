#!/bin/sh
# Copies the general skills from plugins/qwryai into the team plugins that include them.
cd "$(dirname "$0")/plugins" || exit 1
for team in qwryai-customer-support qwryai-sales; do
  for skill in "$team"/skills/qwryai*; do
    cp "qwryai/skills/$(basename "$skill")/SKILL.md" "$skill/SKILL.md"
  done
done
