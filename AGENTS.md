# MetaCompletionTracker (MCT) Agent Guidelines

## Release & CurseForge Changelog Policy

When bumping the addon version or preparing a release:

1. **Maintain `CHANGELOG.md`**:
   - Add a `## v<Version>` section at the top of `CHANGELOG.md` matching `## Version:` in `MetaCompletionTracker.toc`.
   - Include **only World of Warcraft player-relevant in-game changes** (new or updated meta presets, achievement/criteria fixes, World Quest tracking changes, UI/UX improvements, WoW patch/TOC compatibility updates, in-game bug fixes).
   - **Never** include GitHub Actions/workflow edits, CI or linter changes (`luacheck`, `.luacheckrc`), Dependabot bumps, packaging config (`.pkgmeta`), local helper scripts (`move.ps1`), or repository documentation/maintenance chores in `CHANGELOG.md` or CurseForge/GitHub release notes.
2. **Keep Packaging Clean**:
   - `.pkgmeta` uses `manual-changelog` pointing to `RELEASE_NOTES.md` (extracted per tag by `.github/workflows/release.yml` from `CHANGELOG.md`) so CurseForge, Wago, and GitHub Releases only receive WoW-relevant notes for that version.
   - Keep non-addon repository files (`AGENTS.md`, `CHANGELOG.md`, `RELEASE_NOTES.md`, etc.) listed under `.pkgmeta` `ignore:` and in `.github/workflows/ci.yml`'s forbidden-files check so they are never bundled into the WoW addon zip.
