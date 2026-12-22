# Changelog

## 2026-12-22 - Impeccable design hooks
- Why: the design detector was only wired for Claude in mvpGym, so UI changes here went unchecked.
- It now runs at session start, after each edit and after the Stop checks pass. Its Stop answer is merged with any Stop check warning into one JSON object.

## 2026-12-22 - Stop hook warnings
- Why: a live test showed two silent gaps. After blocking once, the Stop hook skipped its checks on the next stop, and a missing tool or environment skipped them with no visible message.
- The next stop now runs the checks again. It never blocks twice in a row, so it cannot loop, but the user sees a warning if a check still fails or was skipped.

## 2026-12-22 - Codex follows the Claude rules
- Why: Codex had none of this repository's own deny rules or end-of-turn checks.
- Codex now follows the same rules as Claude: `.codex/config.toml` runs `.claude/hooks/codex-guard.py`, which applies the deny list in `.claude/settings.json`, and the same Stop checks.
- Projects lists mvpGym instead of openGym, whose repository no longer exists.
- GitHub Pages publishes only the site files: `_config.yml` excludes `AGENTS.md`, `README.md` and `docs/`.
- Replaced em dashes in prose, comments and headings.

## 2026-12-21 - Shared Claude settings and Stop hook
- Why: `CLAUDE.md` and `.claude/` were git-ignored, so agents working from a fresh clone never loaded `AGENTS.md`.
- Added `CLAUDE.md`, `.claude/settings.json` and a Stop hook that checks local links and files.
- Added `_config.yml` so GitHub Pages does not publish `CLAUDE.md`. The page itself is unchanged.
- `.gitignore` covers env files, scrap and personal agent files itself instead of relying on a global ignore file.

## 2026-11-28 - openGym added
- Added the openGym iPhone app to Projects.

## 2026-11-19 - Static-only repo
- Removed the unused React app (`portfolio/`).
- README now lists repo contents and how to run locally.

## 2026-11-18 - 2026 rebuild
- Rebuilt the site with a datasheet layout, current facts and Open Graph tags.
- Added the Dynasty GM project card; tightened hero and spacing to a fixed scale; regenerated the OG image.
- Removed the unused root Node manifests and tracked `.DS_Store`; shortened the README.

## 2026-08-27 - Project overview doc
- Added a portfolio project overview doc (since removed).

## 2025-06-04 - Snake game version
- Updated the portfolio with an embedded Snake game and other changes (later removed in the 2026 rebuild).

## 2024-06-10 - Initial site
- Created the repo, readme and `CNAME` for the custom domain.
- Added `.gitignore` and removed `.DS_Store` from tracking.
