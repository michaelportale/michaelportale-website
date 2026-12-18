# Agent rules

These apply to every agent, local or cloud. Keep this file under 40 lines; it is rules, not notes.

## Where things go
- `.work/` = scrap: brainstorms, session notes, drafts. Git-ignored; it lives and dies with the session. This overrides any skill's default, including `docs/superpowers/`.
- `docs/` = real docs: `ARCHITECTURE.md`, `CHANGELOG.md` (dated, append-only history of progress and decisions), `docs/adr/`. Update them when work lands.
- `docs/plans/` = committed plans and handoffs meant for the next session or another agent. Dated filenames (`YYYY-MM-DD-topic.md`). Delete or move to `docs/adr/` once done.
- Commit shared agent files (`CLAUDE.md`, the repo-root `.claude/`). Never commit personal or machine files: `CLAUDE.local.md`, `.claude/settings.local.json`, `.claude/worktrees/`, `.claude/launch.json`, or other tools' state (`.codex/`, `.serena/`, `.superpowers/`, `.impeccable/`).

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
