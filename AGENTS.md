# Repository Guidelines

## Project Structure & Module Organization

This repository is a workspace, not a single app. Keep active work in `docs/`, `novels/`, `scripts/`, and `self-improving-agent/`. Use `inbox/` as a temporary landing zone for unsorted files, and move inactive material into `archive/`. Root-level files should stay minimal: `README.md`, `START_HERE.md`, and `DIRECTORY_STRUCTURE.md` are the expected entry points.

In `scripts/`, organize by intent: `automation/` for repeatable helpers, `maintenance/` for low-risk utilities, `dangerous/` for destructive actions, and `tests/` for automated checks. Add an `INDEX.md` or `README.md` when introducing a new active directory.

## Build, Test, and Development Commands

There is no single build command at workspace level. Use the Python workspace tools for inspection:

```powershell
python scripts/automation/workspace_tools.py today
python scripts/automation/workspace_tools.py audit
python -m unittest scripts.tests.test_workspace_tools
git status --short
```

`today` prints a workspace snapshot, `audit` flags loose root files and missing indexes, and the unittest command verifies the workspace tooling. Run `audit` before committing structural changes.

## Coding Style & Naming Conventions

Follow the existing style in each area. For Python, use 4-space indentation, type hints where practical, `snake_case` for functions/files, and keep scripts dependency-light. For PowerShell, use clear verb-noun style names where possible. Write Markdown with short sections and explicit file paths such as `scripts/automation/` or `archive/projects/`.

Do not add new root files casually. Prefer ASCII unless a file already uses non-ASCII content.

## Testing Guidelines

Current automated coverage is centered on `scripts/tests/test_workspace_tools.py` and uses `unittest`. Name new Python tests as `test_<feature>.py` and keep them close to the code they validate. For workspace utilities, test both normal output and failure cases like missing indexes or invalid structure.

## Commit & Pull Request Guidelines

Recent history favors short, imperative commit subjects, for example: `just commit`. Prefer clearer variants such as `add workspace audit guide` or `reorganize scripts indexes`. Keep the subject line concise and action-oriented.

Pull requests should describe the affected workspace area, summarize file moves or structural changes, and link related issues if any. Include screenshots only when changing rendered docs or UI inside archived projects.

## Safety & Configuration Tips

Review anything under `scripts/dangerous/` before running it. Do not commit secrets from `.claude/` or local machine-specific settings. When the directory layout changes, update `DIRECTORY_STRUCTURE.md` in the same change.
