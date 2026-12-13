# mooch-agency/skills

Mooch's house skills, packaged as a Claude Code plugin. One repo, one edit point. Iterate locally, push to publish, everyone stays fresh.

These are [Claude Code skills](https://docs.claude.com/en/docs/claude-code): a folder per skill under [`skills/`](./skills), each holding a `SKILL.md` with YAML frontmatter (a `name` and a `description` that tells the agent when to fire) and the instructions below it. Fork it, lift a single skill, or install the whole set as a plugin that auto-updates.

## Skills

| Skill | What it does |
| --- | --- |
| [`save-to-reading`](./skills/save-to-reading) | Turn a YouTube video URL or an article URL into a Notion Reading DB entry: cleaned body, properties, and a take. Creates the DB if none exists. |
| [`soundlikeme`](./skills/soundlikeme) | Learn a writing voice from 2-3 samples, then rewrite any draft to match it. Returns the rewrite plus a voice changelog. |
| [`baby-app`](./skills/baby-app) | Spin up a throwaway design prototype, iterate until it feels right, then extract the patterns. Discovery only. |
| [`vl`](./skills/vl) | Toggle low-verbosity mode: fewest words for a clear answer, without constraining the thinking. |
| [`content-audit`](./skills/content-audit) | Audit any public website for content issues (broken links, pricing inconsistencies, contradictions, stale content) and return a client-ready report. |
| [`deslop`](./skills/deslop) | Strip common AI writing patterns from a draft. Returns a cleaned version plus a changelog. Also a [website prompt](https://mooch.agency/prompts/deslop). |
| [`pre-launch-website-check`](./skills/pre-launch-website-check) | Run a pre-launch health check on a marketing or brand site: 10 discipline audits in parallel, then report (check) or fix safe items and flag the rest (apply). |
| [`which-artifact`](./skills/which-artifact) | Help a team decide which Claude artifacts to build so it does better work: four questions, a ranked shortlist, then the first build. Also a [website prompt](https://mooch.agency/prompts/which-artifact). |
| [`swarm-it`](./skills/swarm-it) | Satire. The Swarm It method for commanding AI teams, from a 138-second viral masterclass: turn any idea into a Swarm Directive, or audit a prompt for Swarm Compliance. Do the opposite of every doctrine. |

## Install

### 1. As a plugin, auto-updating (recommended)

Install once, stay fresh. Claude Code pulls the latest from GitHub at startup.

```
/plugin marketplace add mooch-agency/skills
/plugin install skills@mooch-agency
```

Turn on marketplace auto-update and every session starts with the current skills, no manual pulls. GitHub stays the single source of truth; Claude Code does the fetching. This is the path we use ourselves: we edit a skill locally, push, and it lands everywhere on the next startup.

### 2. Copy a single skill (simple, static)

Lift any one folder into your own skills path, no plugin needed:

```
cp -R skills/deslop ~/.claude/skills/deslop     # global
# or into a project: cp -R skills/deslop .claude/skills/deslop
```

Each folder is self-contained. `save-to-reading` bundles its transcript helper under `save-to-reading/scripts/`. Copies are a point-in-time snapshot: re-copy to update.

### 3. Other agents (Cursor, Codex, etc.)

Cross-agent install via [skills.sh](https://skills.sh):

```
npx skills add mooch-agency/skills
```

### Read on demand from Notion / the web

Fetch a skill straight from the repo via the GitHub connector or the raw URL:

```
https://raw.githubusercontent.com/mooch-agency/skills/main/skills/<skill>/SKILL.md
```

## Third-party skills (installed from source, never republished here)

Mooch installs these from their upstreams, never copies them in:

- `superpowers`, `supabase`, `frontend-design`: from the `anthropics/claude-plugins-official` marketplace, each as `<plugin>@claude-plugins-official`. (The other packs Mooch uses, `anthropic-skills`, `product-management`, `marketing`, `engineering`, `design`, are provisioned by Cowork and aren't installable from that marketplace.)
- `web-design-guidelines`, `writing-guidelines`: `npx skills add vercel-labs/agent-skills`.
- Google Workspace CLI (`gws`, a tool not a skill): `npm i -g @googleworkspace/cli`.

See [`install/cloud-setup.sh`](./install/cloud-setup.sh) for the exact commands we run in a fresh cloud environment.

## Contributing

See [CONTRIBUTING.md](./CONTRIBUTING.md) for the folder format, the byline convention, and the public-safe check every skill must pass before it lands here.
