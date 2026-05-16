# Read Mode

Step through the walkthrough interactively in the terminal.

## Process

For each highlight in sequence:

1. Print the explanation to the terminal
2. Send an action to the sidebar to advance the highlight (so the editor follows along):
   ```bash
   bash scripts/explainer.sh action next
   ```
3. Wait for the user to type "next", "n", "skip", or "stop"
4. On "next" / "n" → advance to the next highlight
5. On "skip" → call `bash scripts/explainer.sh action nextSegment` and jump to the next segment
6. On "stop" → call `bash scripts/explainer.sh action stop` and end

## Terminal Output Format

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📍 Segment 2/5 · Highlight 1/3
   src/auth/middleware.ts  lines 12–18
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

This is the middleware registration. It uses Express's app.use() to intercept
every request to /api routes before they reach the handlers. The order here
matters — auth must run before any route logic.

[next / skip / stop]
```

## Rules

- Don't skip ahead without user input
- Keep explanations in the terminal identical to the sidebar
- Print segment title when transitioning between segments
