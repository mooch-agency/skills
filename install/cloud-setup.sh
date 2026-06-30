#!/usr/bin/env bash
#
# cloud-setup.sh - prepare a fresh cloud routine environment.
#
# Clones the mooch-agency/skills repo (the house skills) and installs the
# third-party skills + tools from their upstreams. Third-party packs are never
# copied into the skills repo; they are installed from source here.
#
# Run once per fresh environment, before the routine does its work.

set -euo pipefail

REPO_URL="${SKILLS_REPO_URL:-https://github.com/mooch-agency/skills.git}"
SKILLS_REPO_DIR="${SKILLS_REPO_DIR:-$HOME/.claude/skills-repo}"

echo "==> Cloning house skills"
if [ -d "$SKILLS_REPO_DIR/.git" ]; then
  git -C "$SKILLS_REPO_DIR" pull --ff-only origin main
else
  git clone --depth 1 "$REPO_URL" "$SKILLS_REPO_DIR"
fi

echo "==> Installing third-party skill packs (from claude-plugins-official)"
# Mooch's packs come from the anthropics/claude-plugins-official marketplace.
# Install each as <plugin>@claude-plugins-official. Never copy these into the repo.
for plugin in anthropic-skills superpowers product-management marketing engineering design supabase frontend-design; do
  claude plugins add "${plugin}@claude-plugins-official" || \
    echo "  warn: could not add ${plugin}, continuing" >&2
done

echo "==> Installing Vercel agent skills (web-design-guidelines + writing-guidelines)"
npx --yes skills add vercel-labs/agent-skills || \
  echo "  warn: vercel-labs/agent-skills install failed, continuing" >&2

echo "==> Installing Google Workspace CLI (gws)"
npm i -g @googleworkspace/cli || \
  echo "  warn: @googleworkspace/cli install failed, continuing" >&2

echo "==> Done. House skills at $SKILLS_REPO_DIR ; third-party packs installed."
