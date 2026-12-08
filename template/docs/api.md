# API conventions

Field definitions for each endpoint are authoritative in `<backend/openapi.yaml>` (or the shared Zod/RPC schema package in a same-language TS monorepo); this file only records general conventions.

## Basics

- Prefix: `</api/v1>` — pick one prefix per project; versioning strategy: <none / path prefix / header>
- Auth: `<Authorization: Bearer <token> / cookie session / ...>`
- Time: ISO 8601, UTC

## Response format

Success:

```json
{ "data": {}, "meta": { "page": 1, "pageSize": 20, "total": 100 } }
```

Failure:

```json
{ "error": { "code": "VALIDATION_ERROR", "message": "caller-facing explanation", "details": [] } }
```

## Error codes

| code | HTTP | meaning |
| --- | --- | --- |
| `VALIDATION_ERROR` | 400 | request validation failed |
| `UNAUTHORIZED` | 401 | not logged in, or token expired |
| `FORBIDDEN` | 403 | no permission |
| `NOT_FOUND` | 404 | resource does not exist |
| `RATE_LIMITED` | 429 | too many requests |

## Pagination

`?page=1&pageSize=20`, pageSize capped at 100.

## Change process

1. Change the OpenAPI file (or shared Zod/RPC schema)
2. Regenerate frontend types (if using OpenAPI codegen)
3. Change the backend implementation, add tests
4. Change the frontend callers
