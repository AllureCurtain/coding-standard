# Backend conventions

Global rules live in the root AGENTS.md; this file only covers backend-specific content.

## Layers

```
routes/     Routing and input validation; no business logic here
services/   Business logic
repos/      Data access
```

## Conventions

- All inputs validated at the routes layer with <Pydantic / Zod>
- Errors uniformly mapped to the format defined in docs/api.md
- SQL must be parameterized
- Table structure changes only through migrations, and they must be reversible
- Every endpoint has at least one integration test
- <others>
