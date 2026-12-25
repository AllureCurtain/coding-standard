# coding-standard

Personal project documentation, workflow, and repository setup standard designed for multi-agent development (Claude Code, Codex, Antigravity, and other `AGENTS.md`-compatible agents).

## Layout

```
STANDARD.md     Project documentation, workflow, commit/branch, and multi-agent rules (Chinese)
GITHUB-SETUP.md GitHub repository settings and bootstrap checklist (Chinese)
README.md       Overview and template copy instructions
template/       Ready-to-copy project template (English; includes .github/, docs/, scripts/)
```

## Development process

Follow the rules defined in `STANDARD.md` and `template/AGENTS.md`:

- **Worktree flow**: Never commit directly on `main`. Create one worktree per task under `.worktrees/<slug>` from the latest `origin/main` (e.g. `./template/scripts/new-worktree.sh <type>/<slug>`).
- **Branch naming**: `<type>/<kebab-case-description>` matching `^(feat|fix|docs|refactor|test|chore|build|ci|perf)/(?![0-9]+(?:-|$))[a-z0-9]+(-[a-z0-9]+)*$`; do not use generic names (`work`, `tmp`, `update`).
- **Commit messages**: Conventional Commits `<type>[(scope)]: <summary>` in imperative lowercase English, ≤ 72 chars, no trailing period, one logical step per commit (repo uses rebase merge). Never append AI or tool attribution lines.

## Hard rules

- `AGENTS.md` is the single agent-instruction entry point; never create `CLAUDE.md`, `CLAUDE.local.md`, or duplicate `GEMINI.md` files.
- Keep `STANDARD.md`, `GITHUB-SETUP.md`, `README.md`, and `template/` in sync: when changing a rule (such as branch naming, commit format, worktree scripts, or CI jobs), update both the standard prose and the corresponding template files in the same PR.
- Keep `template/AGENTS.md` concise (target ≤ 80 lines, hard cap 150 lines) and agent-neutral (never hardcode a single agent's proprietary workflow as mandatory).
- Keep all template content in English and free of machine-specific paths, usernames, hostnames, or IPs.
- Keep `.github/workflows/git-conventions.yml` identical to `template/.github/workflows/git-conventions.yml`.
