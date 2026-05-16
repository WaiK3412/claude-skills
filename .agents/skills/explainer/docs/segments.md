# Segment Agents - Generate Highlights in Parallel

For each segment, launch a subagent to generate its highlights.

## Per-Segment Agent Instructions

Each agent receives:
- The segment title and summary
- The relevant file paths and key line ranges from the scout
- The depth setting (overview / deep-dive)

Each agent must output a JSON object:

```json
{
  "id": "seg-1",
  "title": "Entry Point",
  "summary": "How requests enter the auth middleware",
  "highlights": [
    {
      "file": "src/auth/middleware.ts",
      "startLine": 12,
      "endLine": 18,
      "explanation": "This is the middleware registration. It uses Express's app.use() to intercept every request to /api routes before they reach the handlers. The order here matters - auth must run before any route logic."
    }
  ]
}
```

## Highlight Rules

- startLine and endLine are 1-based line numbers (read the file to get exact lines)
- endLine - startLine - 7 (max 8 lines per highlight)
- If a concept spans more than 8 lines, split into multiple highlights
- Explanations explain WHY, not WHAT:
  - Bad: "This function calls validateToken with the header value"
  - Good: "The token is extracted from Authorization header (not cookies) to support both browser and API clients. Bearer prefix is stripped before validation."
- For Overview depth: 3-6 highlights per segment
- For Deep Dive depth: 6-12 highlights per segment

## Parallelism

Launch all segment agents simultaneously. Don't wait for one to finish before starting the next. When all complete, merge into the final Plan JSON and send to the sidebar.

