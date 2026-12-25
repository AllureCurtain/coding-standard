# <project-name>

<One line: what this project is and who it is for.>

## Tech stack

- Frontend: <e.g. React 19 + TypeScript + Vite + TanStack Query>
- Backend: <e.g. FastAPI + PostgreSQL + SQLAlchemy>
- Deployment: <e.g. Docker Compose / Vercel + Fly.io>

## Layout

```
frontend/   Frontend; area rules in frontend/AGENTS.md (or apps/web/ in a monorepo)
backend/    Backend; area rules in backend/AGENTS.md (or apps/server/ in a monorepo)
docs/       Project documentation (open on demand; do not pre-read all)
```

## Common commands

Full command list in `docs/development.md`.

```bash
<start all services>
<frontend tests>
<backend tests>
<lint + type check>
```

## Workflow

- **Issue & PR scope**: Issue-driven, one PR per minimal feature (or complete closure of one issue). Update related docs in the same PR.
- **Worktrees**: Once `main` exists, never commit directly on `main` (a bootstrap branch is allowed during initial repo setup). Create one worktree per task from latest `main` via `./scripts/new-worktree.sh <type>/<slug>` (`.worktrees/` is gitignored; install deps inside the worktree). Remove the worktree and sync `main` after merge.
- **Branch naming**: `<type>/<kebab-case-description>` matching `^(feat|fix|docs|refactor|test|chore|build|ci|perf)/(?![0-9]+(?:-|$))[a-z0-9]+(-[a-z0-9]+)*$`. No generic names (`work`, `tmp`, `update`) or issue numbers — link issues in PRs with `Closes #123` / `Refs #123`.
- **Commits**: Conventional Commits `<type>[(scope)]: <summary>` in imperative lowercase English, ≤ 72 chars, no trailing period, one logical step per commit (rebase merge). Mark breaking changes with `!` and a `BREAKING CHANGE:` footer. Never append AI or tool attribution lines (`Co-Authored-By`, `Generated with ...`, session trailers).
- Prefix meanings and examples live in `docs/development.md`; branch names, commits, and attribution rules are enforced by `.github/workflows/git-conventions.yml`.

## Hard rules

- `AGENTS.md` is the single agent-instruction entry point; never create `CLAUDE.md`, `CLAUDE.local.md`, or duplicate `GEMINI.md` files. Place multi-step or situational procedures (> ~15 lines) in `.agents/skills/<name>/SKILL.md` so they load on demand instead of bloating `AGENTS.md`.
- Prefer code, types, linters, tests, and CI over prose rules.
- Interface fields are authoritative in the shared contract (`<backend/openapi.yaml>` or shared Zod/RPC schemas); change the contract first, then callers and handlers.
- Database changes only through reversible migrations; never edit table structures by hand.
- Never commit `.env`; update `.env.example` whenever adding environment variables.
- Never embed machine-specific values (absolute paths, usernames, hostnames, IPs) in tests; use temp directories or env injection.
- Write project docs, code comments, UI copy, and commit messages in English (a Chinese README variant is optional).
- Read `DESIGN.md` before touching styles (design tokens only, no raw color values) and `docs/decisions.md` before making or overturning a tech choice.
- <project-specific rules>

## Docs (open on demand)

Do **not** pre-read `docs/` or `DESIGN.md` before every task — open a doc only when editing that surface, and update it in the same PR when behavior changes:

| Doc | Open / update when |
| --- | --- |
| `TODO.md` | Starting or finishing a task, and before ending a session |
| `docs/product.md` | Roles, billing rules, or product behavior changes |
| `docs/architecture.md` | Module boundaries, data flow, or new services |
| `docs/api.md` + API contract | Interface conventions or schema changes |
| `DESIGN.md` | Visual rules, design tokens, or UI states |
| `docs/development.md` | Setup, full commands, env vars, git prefix reference, release |
| `docs/decisions.md` | Making or overturning a technical decision |
| `docs/user-guide.md` | User-visible feature changes |
| `frontend/AGENTS.md`, `backend/AGENTS.md` | Frontend- or backend-specific conventions |
