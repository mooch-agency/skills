# Contributing

This repo is the single source of truth for Mooch's house skills. Add a skill once, here. Iterate locally, push to publish.

## Folder format

One folder per skill under `skills/`, named in lowercase kebab-case (`save-to-reading`, not `Save To Reading` or `/read`). Each folder holds a `SKILL.md`. Bundle any helper scripts under a `scripts/` subfolder inside the skill (see `skills/save-to-reading/scripts/`).

```
skills/
  <skill-name>/
    SKILL.md
    scripts/        (optional, for bundled helpers)
```

`skills/` is the plugin's default scan path (declared in `.claude-plugin/plugin.json`), so a new folder here is picked up automatically. See [Change tracking](#change-tracking) for versioning.

## SKILL.md structure

Every `SKILL.md` follows the same shape:

1. **YAML frontmatter** with exactly these keys:
   ```yaml
   ---
   name: <skill-name>            # matches the folder name
   description: <one paragraph>  # what it does + when to fire. This is the trigger; write it for the agent.
   user-invocable: true
   ---
   ```
   Keep `description` on one unquoted line and avoid a colon followed by a space (`: `) inside it. YAML reads `word: word` as a nested key, which breaks the frontmatter (GitHub shows "mapping values are not allowed in this context"). Use a full stop or comma instead, or quote the whole value. Validate before pushing: `ruby -ryaml -E UTF-8 -e 'Dir.glob("**/SKILL.md").each{|f|YAML.safe_load(File.read(f,encoding:"UTF-8")[/\A---\n(.*?)\n---/m,1]) rescue abort("#{f}: #{$!.message}")}; puts "frontmatter ok"'`
2. **The moochbot byline**, as an HTML comment directly under the frontmatter:
   ```
   <!-- moochbot byline: built and maintained by Moochbot for mooch.agency. -->
   ```
   Add a second sentence if the skill consolidates older skills or is also published elsewhere (see `save-to-reading` and `deslop`).
3. **The instructions**: a one-line summary, then `##` step or section headers. Use `###` for sub-sections. Numbered steps for pipelines, named sections for modes.

Match the structure and tone of the skills already in the repo. Consistency across skills is the point.

## Change tracking

Git history is the fine-grained log. On top of that, a notable change gets one entry that installed users can actually read:

1. Add a bullet to [CHANGELOG.md](./CHANGELOG.md) under a new dated version heading (Keep a Changelog format).
2. Bump `version` in both `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json` to match. The marketplace uses this version to notify installers that an update is available.

Loose semver: **patch** = wording or fix, **minor** = a new skill or a new rule/capability, **major** = a behaviour change that could surprise an installed user. A typo fix or a comment tweak does not need a version bump; use judgment.

## House voice

These skills write in the Mooch voice and enforce it on output:

- British English.
- No em dashes, anywhere, including headers. Colon, comma, full stop, or rewrite.
- Digits for numbers (`3 days`, not `three days`).
- Active voice, no corporate vocab, no sycophancy, no "not X but Y" antithesis.

## Public-safe check (required before merge)

This repo is public. Every file must be safe to publish. Before adding or editing a skill, confirm none of the following appear:

- **No secrets:** API keys, tokens, passwords, OAuth client IDs, service-account JSON.
- **No client real names or confidential material.** Never leak a client's identity. Where a skill references real client work, genericise it: use an illustrative domain or a placeholder, never the client's real name. Some Mooch projects are confidential and sealed; if in doubt, leave it out.
- **No internal Notion IDs or private workspace URLs.** A skill that files into a Notion database resolves the target at runtime (env var, then workspace search, then create), it does not hardcode Mooch's private DB ID. See `save-to-reading` Step 0 for the pattern.
- **No personal email addresses.** Generic placeholders (`[email]`) only.
- **No absolute local paths** (`/Users/<name>/...`). Reference bundled scripts relative to the skill folder, and user files via `~` or an env var.

Grep is the gate. Before pushing, run something like:

```bash
grep -rEn '(sk-[A-Za-z0-9]|ghp_|gho_|AIza|xox[baprs]-|BEGIN [A-Z ]*PRIVATE KEY|/Users/|collection://|@gmail\.com|@me\.com)' . \
  --include='*.md' --include='*.py' --include='*.sh'
```

A clean result (or only intentional, generic placeholders) is the bar. If something legitimately needs a real value at runtime, read it from the environment, do not commit it.

## Third-party skills

Never copy a third-party pack skill into this repo. Install it from its upstream (see the README and `install/cloud-setup.sh`). This repo holds Mooch's own skills only.
