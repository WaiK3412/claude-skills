---
name: explainer
description: Generate an educational walkthrough of any code feature, file, or recent changes. Opens the Vibe Explainer sidebar in VS Code with highlighted segments and explanations.
---

# Vibe Explainer Skill

Walk the user through code with highlighted segments and explanations in the VS Code sidebar.

## Step 1 — Assess

Read `.claude/skills/explainer/docs/assess.md` and follow it to determine:
- Depth: Overview or Deep Dive
- Mode: Walkthrough or Read
- Topic/scope: what the user wants explained

## Step 2 — Scout

Read `.claude/skills/explainer/docs/scan.md` and follow it to:
- Discover all relevant files for the topic
- Map the call chain and entry points
- Build the file list for the planner

## Step 3 — Plan

Read `.claude/skills/explainer/docs/plan.md` and follow it to:
- Build a narrative segment order (3–7 segments)
- Write transition summaries between segments
- Output the segment outline immediately (user sees this right away)

## Step 4 — Generate Segments

Read `.claude/skills/explainer/docs/segments.md` and follow it to:
- Generate highlights for each segment in parallel (use subagents)
- Each highlight: file path, start/end line (1–8 lines), explanation text
- Wait for all segments to complete

## Step 5 — Send to Sidebar

Run the helper script to deliver the plan:

```bash
bash scripts/explainer.sh set_plan '<json>'
```

Where `<json>` is the complete Plan JSON (see types below).

## Step 6 — Guide Playback (Read mode only)

If mode is Read, read `.claude/skills/explainer/docs/read.md` and follow it to
step the user through highlights interactively in the terminal.

For Walkthrough mode, the sidebar drives playback automatically — just tell the
user to press `Ctrl+Shift+Space` to start.

---

## Plan JSON Schema

```json
{
  "title": "string",
  "description": "string",
  "mode": "walkthrough | read",
  "depth": "overview | deep-dive",
  "segments": [
    {
      "id": "string",
      "title": "string",
      "summary": "string",
      "highlights": [
        {
          "file": "relative/path/from/workspace/root.ts",
          "startLine": 10,
          "endLine": 15,
          "explanation": "Plain English explanation of these lines."
        }
      ]
    }
  ]
}
```

## Rules

- File paths must be relative to the workspace root
- startLine and endLine are 1-based
- endLine - startLine must be ≤ 7 (max 8 lines per highlight)
- Explanations focus on WHY, not WHAT (the code says what; you say why)
- For Overview: 2–3 highlights per segment, concise explanations
- For Deep Dive: 4–6 highlights per segment, detailed explanations
- Minimum 3 segments, maximum 7
