#!/usr/bin/env bash
#
# sessionstart-hook.sh - pull the mooch-agency/skills repo fresh at each session.
#
# Keeps the local skills path in sync with the single source of truth. Runs on
# Claude Code's SessionStart event. Idempotent: clones on first run, pulls after.
#
# ---------------------------------------------------------------------------
# ACTIVATION (manual, do once): add this to ~/.claude/settings.json
#
#   {
#     "hooks": {
#       "SessionStart": [
#         {
#           "hooks": [
#             { "type": "command", "command": "~/.claude/skills-repo/install/sessionstart-hook.sh" }
#           ]
#         }
#       ]
#     }
#   }
#
# Path note: the repo clones to $SKILLS_REPO_DIR (default ~/.claude/skills-repo).
# Point Claude Code's skills discovery at $SKILLS_REPO_DIR, or symlink the skill
# folders into ~/.claude/skills/. Keep this hook script reachable at the path
# referenced in settings.json (the clone contains it under install/, so after the
# first clone you can reference it from inside the repo as shown above).
# ---------------------------------------------------------------------------

set -euo pipefail

REPO_URL="${SKILLS_REPO_URL:-https://github.com/mooch-agency/skills.git}"
SKILLS_REPO_DIR="${SKILLS_REPO_DIR:-$HOME/.claude/skills-repo}"

if [ -d "$SKILLS_REPO_DIR/.git" ]; then
  # Already cloned: fast-forward to the latest main, stay quiet on success.
  git -C "$SKILLS_REPO_DIR" pull --ff-only --quiet origin main || \
    echo "skills-repo: pull failed, using the cached copy" >&2
else
  # First run: clone shallow to keep session start fast.
  mkdir -p "$(dirname "$SKILLS_REPO_DIR")"
  git clone --depth 1 --quiet "$REPO_URL" "$SKILLS_REPO_DIR" || \
    echo "skills-repo: clone failed, no skills pulled" >&2
fi
