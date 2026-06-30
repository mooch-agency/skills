# MOOCHBOT.md pointer snippet

Draft text for the "Skills: source of truth" block in MOOCHBOT.md. Apply this to the live Notion MOOCHBOT.md page after reviewing the repo. (Manual step: Tahi applies it.) The live page already carries an earlier version of this block; this is the cleaned, repo-aligned replacement.

---

## Skills: source of truth

The public `mooch-agency/skills` repo is the canonical home for Mooch's house skills + website prompts. 1 edit point: iterate locally, push to publish.

- **Repo:** https://github.com/mooch-agency/skills . Raw file: `raw.githubusercontent.com/mooch-agency/skills/main/<skill>/SKILL.md` . Index: the repo README.
- **House skills published:** save-to-reading (consolidates the old transcribe-video + save-article-to-reading + /read), soundlikeme, baby-app, vl, content-audit, deslop.
- **Local Claude Code:** SessionStart hook pulls the repo each session (`install/sessionstart-hook.sh`).
- **Cloud routines:** the env setup script clones the repo + installs the deps below (`install/cloud-setup.sh`).
- **Notion AI (mb in Notion):** fetch the skill from the repo on demand via the GitHub connector or the raw URL. No sync, no mirror; never edit skills in Notion.
- **Third-party skills (install from source, never copy in):** anthropic-skills, superpowers, product-management, marketing, engineering, design, supabase, frontend-design, each as `<plugin>@claude-plugins-official` from the `anthropics/claude-plugins-official` marketplace. Plus `web-design-guidelines` + `writing-guidelines` via `npx skills add vercel-labs/agent-skills`, and Google Workspace CLI (`gws`) via `npm i -g @googleworkspace/cli` (a tool, not a skill). Never copy a pack skill into `~/.claude/skills/` or republish it as a repo.
