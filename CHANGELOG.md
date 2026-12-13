# Changelog

Notable changes to Mooch's house skills. Format follows [Keep a Changelog](https://keepachangelog.com).
Loose semver: **patch** = wording or fix, **minor** = a new skill or a new rule/capability, **major** = a behaviour change that could surprise an installed user. Git history is the fine-grained log; this file is the human-readable, install-facing summary. Bump the `version` in `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json` to match a new entry; the marketplace uses it to notify installers of an update.

## [Unreleased]

## [0.4.2] - 2026-12-13

### Changed
- `swarm-it`: dropped the byline comment so the file is the transcript alone (deliberate exception to the CONTRIBUTING byline rule).

## [0.4.1] - 2026-12-13

### Changed
- `swarm-it`: cut to the transcript alone. No doctrines, no modes.

## [0.4.0] - 2026-12-13

### Added
- `swarm-it`: satire. The Swarm It method, 12 doctrines distilled from a viral clip of xQc directing Claude to build a game. Directive mode turns any idea into a Swarm Directive; Audit mode scores a prompt for Swarm Compliance and flags over-specification. Every doctrine is the opposite of how we prompt. Never spawns agents.

## [0.3.0] - 2026-11-30

### Added
- `which-artifact`: help a team decide which Claude artifacts to build so it does better work. Asks four questions, ranks up to 5 ideas with who each is for, what it makes better and the effort, then builds the first one. Matches the website prompt at mooch.agency/prompts/which-artifact.

## [0.2.0] - 2026-07-08

### Changed
- `soundlikeme`: synced to the public `/soundlikeme` v2.3 prompt. Added Step 4 (output the confirmed profile as a saveable `voice.md` block after the first rewrite, reusable in any new chat), a sample quality check (reject samples under ~200 words or ones that read as AI-written), and a richer Step 1 ask (write it yourself, messy beats polished, voice-note fallback).

## [0.1.1] - 2026-07-03

### Fixed
- README third-party section: only `superpowers`, `supabase` and `frontend-design` install from `claude-plugins-official`; the other 5 packs are Cowork-provisioned and were wrongly listed as installable (matches the `cloud-setup.sh` fix in `e8b4cf1`).

## [0.1.0] - 2026-07-01

First packaged release: the repo is now a Claude Code plugin marketplace.

### Added
- Seven house skills under `skills/`: `save-to-reading` (consolidates the old transcribe-video + save-article-to-reading + /read), `soundlikeme`, `baby-app`, `vl`, `content-audit`, `deslop`, `pre-launch-website-check`.
- `.claude-plugin/plugin.json` + `marketplace.json`: install with `/plugin marketplace add mooch-agency/skills` then `/plugin install skills@mooch-agency`, auto-updating from GitHub at startup.
- MIT `LICENSE`. `CONTRIBUTING.md` with folder format, byline convention, and the public-safe check.
- `install/cloud-setup.sh` to install the house-skills plugin + third-party packs in a fresh cloud environment.

### Changed
- `deslop`: added Rule 13 (passive voice / active voice), matching the website prompt at v1.2.

### Removed
- The custom `sessionstart-hook.sh`. Native marketplace auto-update replaces it.
