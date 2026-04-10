---
name: api-route
description: Create a new API endpoint. Use when building REST routes, handling form submissions, or connecting to a database.
---

When creating an API route:
1. Validate input with Zod
2. Return consistent JSON: { data, error, status }
3. Add try/catch error handling
4. Log errors, never expose stack traces to client
5. Use correct HTTP status codes (200, 201, 400, 401, 404, 500)
