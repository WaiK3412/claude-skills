# Planner - Build Narrative Order

Turn the scout's file list into an ordered walkthrough narrative.

## Process

1. Read the scout's file list
2. Determine the best narrative order - usually entry point - core logic - edge cases
3. Group files into 3-7 segments. Each segment = one coherent concept
4. Write a title and one-sentence summary for each segment
5. Output the segment outline immediately (user sees this before segments are generated)

## Output Format

Print the outline to the terminal so the user sees progress:

```
- Walkthrough: Authentication System (Deep Dive)

1. Entry Point - How requests enter the auth middleware
2. Token Validation - JWT verification and expiry checking
3. Refresh Flow - Silent token renewal on expiry
4. Error Handling - What happens when auth fails
5. Tests - Verifying the happy and sad paths
```

Then pass the full segment structure to Step 4 (segment agents).

## Narrative Principles

- Tell a story: start broad, go deep, end with implications
- Each segment should feel like a chapter - coherent on its own
- Transitions matter: each segment should naturally lead to the next
- For vibe coding mode (triggered by PostToolUse): focus on WHAT CHANGED and WHY
  - Segment 1: What the AI was asked to do
  - Segment 2+: The specific changes made and their reasoning
  - Final segment: What to watch out for / edge cases introduced

