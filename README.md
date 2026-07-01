# mooch-agency/skills

Mooch's house skills and website prompts. One public repo, one edit point. Iterate locally, push to publish.

These are [Claude Code skills](https://docs.claude.com/en/docs/claude-code): a folder per skill, each holding a `SKILL.md` with YAML frontmatter (a `name` and a `description` that tells the agent when to fire) and the instructions below it. The fork model follows Matt Pocock's: a flat repo of self-contained skills you can lift wholesale or cherry-pick.

## Skills

| Skill | What it does |
| --- | --- |
| [`save-to-reading`](./save-to-reading) | Turn a YouTube video URL or an article URL into a Notion Reading DB entry: cleaned body, properties, and a take. Creates the DB if none exists. |
| [`soundlikeme`](./soundlikeme) | Learn a writing voice from 2-3 samples, then rewrite any draft to match it. Returns the rewrite plus a voice changelog. |
| [`baby-app`](./baby-app) | Spin up a throwaway design prototype, iterate until it feels right, then extract the patterns. Discovery only. |
| [`vl`](./vl) | Toggle low-verbosity mode: fewest words for a clear answer, without constraining the thinking. |
| [`content-audit`](./content-audit) | Audit any public website for content issues (broken links, pricing inconsistencies, contradictions, stale content) and return a client-ready report. |
| [`deslop`](./deslop) | Strip common AI writing patterns from a draft. Returns a cleaned version plus a changelog. Also a [website prompt](https://mooch.agency/prompts/deslop). |
| [`pre-launch-website-check`](./pre-launch-website-check) | Audit any marketing/brand site across 10 disciplines (SEO, accessibility, performance, design-system, security, privacy, content, mobile, trust, analytics). Two modes: check (report) and apply (fix safe items, flag the rest). |

## pre-launch-website-check: why this exists

There are good single-discipline CLI tools (Lighthouse for performance, axe-core for accessibility, linkinator for broken links) and a few multi-discipline ones (webhint covers 7 categories, SEOmator's CLI covers 20). None of them combine all 10 disciplines into one pass with auto-fix.

What this skill adds that nothing else does:

- **Design-system conformance** (hardcoded tokens, duplicated components, motion drift)
- **Privacy and consent** (cookie posture, third-party script disclosure, GDPR)
- **Trust and contactability** (footer completeness, working mailto/tel, social link resolution)
- **Analytics and events** (Vercel Analytics/Speed Insights presence, PII in payloads, consent-gating)
- **Auto-fix mode** ("apply" fixes safe items in the working tree and flags the rest for manual review)

The safety model: a fix is auto-applied only when it's unambiguous (one correct answer), reversible (adding, not rewriting), touches 5 lines or fewer, and requires no design decision. Everything else is reported for human review.

### Pilot benchmark (mooch.agency, 18 pages)

| Metric | Value |
| --- | --- |
| Runtime | 12 minutes |
| Token cost | 114k tokens |
| Tool calls | 78 |
| Findings | 28 (4 high, 9 medium, 9 low, 6 info) |
| Auto-fixed | 6 items |
| Flagged for review | 16 items |

Tools used under the hood: Lighthouse, linkinator, html-validate (all via npx, no global install). For deeper SEO coverage, pair with [claude-seo](https://github.com/AgriciDaniel/claude-seo) (25 sub-skills, 10k stars, covers E-E-A-T, structured data, AEO/GEO).

## How to use these

### Fork and lift

Fork this repo, or copy any single skill folder into your own `~/.claude/skills/` (local) or your project's `.claude/skills/`. Each folder is self-contained. `save-to-reading` bundles its transcript helper under `save-to-reading/scripts/`.

### Pull fresh each session (Mooch setup)

Local Claude Code sessions pull this repo into the skills path at session start via a hook, and cloud routines clone it in their env setup script. Both scripts live in [`install/`](./install):

- [`install/sessionstart-hook.sh`](./install/sessionstart-hook.sh): SessionStart hook for local Claude Code.
- [`install/cloud-setup.sh`](./install/cloud-setup.sh): clones this repo and installs the third-party deps for a fresh cloud environment.

### Read on demand from Notion

Notion AI fetches a skill straight from the repo via the GitHub connector. Raw file pattern:

```
https://raw.githubusercontent.com/mooch-agency/skills/main/<skill>/SKILL.md
```

No mirror, no sync. The repo is the single source of truth.

## Third-party skills (installed from source, never republished here)

Mooch installs these from their upstreams, never copies them in:

- `anthropic-skills`, `superpowers`, `product-management`, `marketing`, `engineering`, `design`, `supabase`, `frontend-design`: from the `anthropics/claude-plugins-official` marketplace, each as `<plugin>@claude-plugins-official`.
- `web-design-guidelines`, `writing-guidelines`: `npx skills add vercel-labs/agent-skills`.
- Google Workspace CLI (`gws`, a tool not a skill): `npm i -g @googleworkspace/cli`.

See [`install/cloud-setup.sh`](./install/cloud-setup.sh) for the exact commands.

## Contributing

See [CONTRIBUTING.md](./CONTRIBUTING.md) for the folder format, the byline convention, and the public-safe check every skill must pass before it lands here.
