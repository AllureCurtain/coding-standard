# Frontend conventions

Global rules live in the root AGENTS.md; this file only covers frontend-specific content.

## Layout

```
src/
  pages/        Route pages
  components/   Shared components
  features/     Modules grouped by business domain
  api/          API calls (built on generated types)
  styles/       Design tokens
```

## Conventions

- Server data via <TanStack Query>, global UI state via <Zustand>; never mixed
- API calls go through `src/api/` only; components never fetch directly
- API types are generated from OpenAPI (or imported from the shared schema package in a TS monorepo); hand-written API types are forbidden
- Styles use only the tokens in DESIGN.md
- <others>
