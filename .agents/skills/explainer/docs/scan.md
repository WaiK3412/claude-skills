# Scout - Map the Codebase

Discover all files relevant to the topic before planning begins.

## Process

1. Read the project's CLAUDE.md (if present) for architecture context
2. Use Glob and Grep to locate entry points for the topic:
   - Search for the topic name, feature keywords, or file names mentioned by the user
   - Trace imports and function calls one level deep
   - Find tests related to those files (they often describe behavior clearly)

3. For each relevant file, record:
   - Relative path from workspace root
   - Purpose (one sentence)
   - Key functions/classes to highlight
   - Approximate line count (to plan highlight density)

## Output

A structured file list:

```
files:
  - path: src/auth/middleware.ts
    purpose: JWT validation middleware applied to all /api routes
    key: validateToken, refreshToken
    lines: 120

  - path: src/auth/jwt.ts
    purpose: JWT encode/decode utilities
    key: sign, verify
    lines: 45
```

Pass this list to the Planner in Step 3.

## Rules

- Maximum 10 files for Overview depth, 20 for Deep Dive
- Prioritize files in the critical path - skip utility helpers unless directly relevant
- If a file is very large (>300 lines), note which line ranges are most relevant
- If the user gave specific files (e.g. triggered by PostToolUse), focus there first

