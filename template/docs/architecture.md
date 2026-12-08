# Architecture

## Overview

```
Browser → frontend (<framework>) → backend API (<framework>) → database (<database>)
                                              → <cache / queue / third-party services>
```

## Modules

| Module | Location | Responsibility |
| --- | --- | --- |
| <auth> | `backend/<path>` | <login, sessions, permissions> |

## Frontend/backend boundary

- Communication: <REST / GraphQL / RPC>; contract in `<backend/openapi.yaml>` or shared schema package
- Frontend types are generated from OpenAPI (`<command>`) or imported directly from shared schemas; hand-written API types are forbidden

## Auth and permissions

<where tokens live, how they refresh, at which layer permissions are checked>

## Core data flows

<pick the 1-3 most important business flows; trace which modules a request passes through>

## Core entities

<relationships only; field details authoritative in migrations>

## Deployment

<environments, deployment method, where configuration comes from>
