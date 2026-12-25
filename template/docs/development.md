# Development guide

## Requirements

- <Node version>, <Python version>, <Docker>

## First setup

```bash
<install dependencies, copy .env.example, initialize the database>
```

## Worktree setup

New git worktrees do not copy gitignored files (`.env`) or installed dependencies. Run `./scripts/new-worktree.sh <type>/<slug>` (which validates the branch name, syncs `main`, creates `.worktrees/<slug>`, and links `.env`), then run the install command before starting services or tests.

After a PR merges, clean up the worktree and sync `main`:

```bash
git worktree remove .worktrees/<slug> && git branch -d <type>/<slug>
git switch main && git pull --ff-only
```

## Git conventions reference

The authoritative branch naming and commit message rules live in the root `AGENTS.md` ("Workflow" section) and are enforced by `.github/workflows/git-conventions.yml`.

Allowed `<type>` prefixes (shared by branch names and commits):

| Type | Meaning | Example |
| --- | --- | --- |
| `feat` | New capability | `feat/wallet-holds` · `feat(auth): add token refresh` |
| `fix` | Bug fix | `fix/append-lock` · `fix(sync): handle empty payload` |
| `docs` | Documentation only | `docs/branch-naming` · `docs: clarify env setup` |
| `refactor` | Behavior-preserving restructuring | `refactor/split-store` · `refactor(api): extract router` |
| `test` | Tests only | `test/retry-policy` · `test(auth): cover expired tokens` |
| `chore` | Maintenance and housekeeping | `chore/bump-deps` · `chore: remove unused script` |
| `build` | Build system or dependencies | `build/docker-cache` · `build: upgrade vite` |
| `ci` | CI workflows and automation | `ci/add-lint-job` · `ci: cache pnpm store` |
| `perf` | Performance improvement | `perf/batch-queries` · `perf(db): index lookup key` |

## Environment variables

The full list is in `.env.example`; only the tricky ones are explained here.

| Variable | Notes |
| --- | --- |
| `<DATABASE_URL>` | <notes> |

## Commands

| Purpose | Command |
| --- | --- |
| Start all services | `<cmd>` |
| Frontend dev | `<cmd>` |
| Backend dev | `<cmd>` |
| Frontend tests | `<cmd>` |
| Backend tests | `<cmd>` |
| E2E tests | `<cmd>` |
| Lint + type check | `<cmd>` |
| Generate frontend API types | `<cmd>` |
| Create a migration | `<cmd>` |

## Test strategy

- Unit tests: <where they live, what they cover>
- Integration tests: <backend endpoints + real database>
- E2E: <critical flows only, e.g. login, the core business flow>

## Regression checklist

Before committing, confirm:

- [ ] Branch name and commit messages match the policies in AGENTS.md, and the PR links its issue in the title or body where applicable
- [ ] Lint, type check and all tests pass
- [ ] Interface changed: contract (OpenAPI or shared schemas), frontend types, frontend and backend all in sync
- [ ] Table structure changed: a migration exists and can be rolled back
- [ ] UI changed: loading, empty and error states all checked
- [ ] Related docs updated (see the doc update rules in AGENTS.md)

## Release

<process, environments, rollback>
