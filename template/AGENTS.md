# <project-name>

<One line: what this project is and who it is for.>

## Tech stack

- Frontend: <e.g. React 19 + TypeScript + Vite + TanStack Query>
- Backend: <e.g. FastAPI + PostgreSQL + SQLAlchemy>
- Deployment: <e.g. Docker Compose / Vercel + Fly.io>

## Layout

```
frontend/   Frontend; frontend-specific conventions in frontend/AGENTS.md (or apps/web/ in a monorepo)
backend/    Backend; backend-specific conventions in backend/AGENTS.md (or apps/server/ in a monorepo)
docs/       Project documentation
```

## Common commands

Full command list in docs/development.md.

```bash
<start all services>
<frontend tests>
<backend tests>
<lint + type check>
```

## Development process

Issue-driven, one PR per minimal feature; once `main` exists, all task development happens in git worktrees:

- Settle the direction in an issue first, with completion criteria written down. TODO.md entries map one-to-one onto issues: the issue carries the discussion, TODO carries only status.
- One PR does one thing: a minimal feature, or the complete closure of one issue. Two unrelated changes mean two PRs.
- A PR may contain multiple commits, split by logical step, so history stays readable after a rebase merge.
- Changes and their documentation go into the same PR, see the doc-update rules below.

### Worktree flow

- During repository bootstrap, a dedicated bootstrap branch may be used for the initial repository and documentation setup. It still follows the branch naming policy below. Once `main` exists, all task work happens in worktrees.
- One worktree per task — run `./scripts/new-worktree.sh <type>/<slug>` (or `git worktree add .worktrees/<slug> -b <type>/<slug>`), with `.worktrees/` in `.gitignore`. Use a slash-free task slug for the worktree directory; the branch name keeps its `/`.
- Always create worktrees from the latest `main` (pull first). Never commit directly on main.
- New worktrees do not carry ignored `.env` files or dependencies; copy/link root `.env` and install dependencies before running checks.
- After a PR merges, remove its worktree and sync local and remote `main` to the latest.

### Branch naming

- A branch contains one issue or PR and uses lowercase ASCII in the form `<type>/<kebab-case-description>`.
- Valid names match `^(feat|fix|docs|refactor|test|chore|build|ci|perf)/(?![0-9]+(?:-|$))[a-z0-9]+(-[a-z0-9]+)*$`. The description cannot start with an all-numeric segment, which prevents issue numbers from being disguised as descriptions.
- Allowed types: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `build`, `ci`, and `perf`.
- Prefix meanings: `feat` new capability, `fix` bug correction, `docs` documentation, `refactor` behavior-preserving restructuring, `test` tests, `chore` maintenance, `build` build or dependency work, `ci` automation, and `perf` performance work.
- Use `feat/` and `fix/`, never `FEAT_`, `FIX_`, `feature/`, or `hotfix/`.
- The description must state the outcome of this one issue/PR; do not use `work`, `tmp`, `update`, dates, spaces, or underscores.
- Keep issue numbers out of branch names; link the issue from the PR title or body with `Closes #123` or `Refs #123`.
- Examples: `chore/documentation-standard`, `feat/wallet-holds`, `fix/append-lock`, `docs/branch-naming`.

### Commit messages

- Follow Conventional Commits: `<type>[(scope)]: <summary>`.
- Reuse the branch-naming types: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `build`, `ci`, and `perf`.
- Optional `scope` uses lowercase ASCII (e.g. `feat(auth): add token refresh`).
- Write `<summary>` in imperative, lowercase English, ≤ 72 characters, with no trailing period.
- Mark breaking changes with `!` after type/scope (e.g. `feat(api)!: drop legacy v1 token`) and explain migration in a `BREAKING CHANGE:` footer.
- Keep one logical step per commit so history stays clean after a rebase merge; explain *why* in the body when non-obvious.
- Never append AI or tool attribution lines (`Co-Authored-By`, `Generated with ...`, session trailers) to commit messages or PR descriptions.

## Language

Write project documentation, code comments, UI copy, and commit messages in English. A Chinese README variant is optional; all other project documentation remains English.

## Hard rules

- `AGENTS.md` is the single agent-instruction entry point (for Claude Code, Codex, Antigravity, etc.); never create `CLAUDE.md`, `CLAUDE.local.md`, or duplicate `GEMINI.md` files. Place shared repo skills under `.agents/skills/`.
- Interface fields are authoritative in the shared contract (`<backend/openapi.yaml>` for cross-language repos, or shared Zod/RPC schemas for same-language TS monorepos); change the contract first, then callers and handlers.
- Database changes only through migrations; never edit table structures by hand.
- Never commit `.env`; new environment variables update `.env.example` in the same change.
- Tests never embed machine-specific values (absolute paths, drive letters, usernames, hostnames, IPs); use framework-provided temp directories or environment variable injection.
- Read DESIGN.md before touching styles; only design tokens, no raw color values.
- Read docs/decisions.md before making a technology choice or overturning an existing one.
- <project-specific rules>

## Doc index

| When | Read |
| --- | --- |
| Starting any task | TODO.md |
| Product behavior: roles, billing rules, pages | docs/product.md |
| Module boundaries, data flow, new services | docs/architecture.md |
| Interfaces | docs/api.md and the API contract (OpenAPI or shared schemas) |
| UI | DESIGN.md |
| Environment, commands, tests, release | docs/development.md |
| Changing the technical approach | docs/decisions.md |
| User-visible feature changes | docs/user-guide.md |

## Doc update rules

Documentation is updated in the same PR as the code:

- Starting or finishing a task — and before ending a session: update TODO.md
- Interface contract changed: update the OpenAPI file (or shared schema) first, then docs/api.md if general conventions changed
- Product behavior changed (roles, billing, pages): update docs/product.md
- Module boundaries or data flow changed: update docs/architecture.md
- A technical decision made: append an entry to docs/decisions.md
- New command or environment variable: update docs/development.md and .env.example
- User-visible feature change: update docs/user-guide.md
- New design rule or token: update DESIGN.md
- Frontend/backend-specific conventions changed: update frontend/AGENTS.md or backend/AGENTS.md
