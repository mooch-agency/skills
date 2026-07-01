#!/usr/bin/env bash
#
# cloud-setup.sh - prepare a fresh cloud routine environment.
#
# Installs Mooch's house skills (this repo, as a Claude Code plugin) and the
# third-party skill packs + tools from their upstreams. Third-party packs are
# never copied into this repo; they are installed from source here.
#
# Run once per fresh environment, before the routine does its work.

set -euo pipefail

echo "==> Installing house skills (mooch-agency/skills plugin)"
# The repo is a plugin marketplace. Add it, then install the plugin. Claude Code
# keeps it fresh from GitHub via marketplace auto-update at startup.
claude plugin marketplace add mooch-agency/skills || \
  echo "  warn: could not add mooch-agency/skills marketplace, continuing" >&2
claude plugin install skills@mooch-agency || \
  echo "  warn: could not install skills@mooch-agency, continuing" >&2

echo "==> Installing third-party skill packs (from claude-plugins-official)"
# Mooch's packs come from the anthropics/claude-plugins-official marketplace.
# Install each as <plugin>@claude-plugins-official. Never copy these into the repo.
claude plugin marketplace add anthropics/claude-plugins-official || \
  echo "  warn: could not add claude-plugins-official marketplace, continuing" >&2
for plugin in anthropic-skills superpowers product-management marketing engineering design supabase frontend-design; do
  claude plugin install "${plugin}@claude-plugins-official" || \
    echo "  warn: could not install ${plugin}, continuing" >&2
done

echo "==> Installing Vercel agent skills (web-design-guidelines + writing-guidelines)"
npx --yes skills add vercel-labs/agent-skills || \
  echo "  warn: vercel-labs/agent-skills install failed, continuing" >&2

echo "==> Installing Google Workspace CLI (gws)"
npm i -g @googleworkspace/cli || \
  echo "  warn: @googleworkspace/cli install failed, continuing" >&2

echo "==> Done. House skills + third-party packs installed."
