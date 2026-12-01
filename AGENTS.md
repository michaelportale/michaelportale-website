# Agent rules

These apply to every agent, local or cloud. Keep this file under 40 lines; it is rules, not notes.

## Where things go
- Plans, specs, handoffs, ideation, reviews and other working notes go in `.work/` (git-ignored). This overrides any skill's default, including `docs/superpowers/`. Never put them in `docs/` or the repo root.
- `docs/` holds only `ARCHITECTURE.md`, `CHANGELOG.md` (dated, append-only history of progress and decisions) and `adr/` where it exists. Update them when work lands; add nothing else to `docs/` unless asked.
- Never commit agent state or rule files other than this one: `CLAUDE.md`, `.claude/`, `.codex/`, `.serena/`, `.impeccable/`, `.superpowers/`, `.agents/`.

## Privacy
- Never commit personal information: real names, emails, phone numbers, account or league IDs, friends' names, transcripts, health data, or absolute home-folder paths. Use placeholders and synthetic fixtures.
- Never commit secrets. Read them from the environment; keep `.env*` out of git.
- Commit as a GitHub noreply address, never a personal email.
- Commits are privacy-checked (secrets, personal denylist, docs paths). If a check fails, fix the content; never bypass it.

## This project
- Static site, no build step: `index.html` + `css/style.css`, served by GitHub Pages (custom domain in `CNAME`).
- Run/test: `python3 -m http.server 8000`, then open http://localhost:8000 (no automated tests).
- Single page with inline JS only for the footer year; keep it dependency-free.
- `og-image.png` mirrors the hero; regenerate it when the hero layout changes.
