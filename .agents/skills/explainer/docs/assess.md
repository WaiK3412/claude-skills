# Assess - Gather Preferences

Ask the user two questions before proceeding.

## Question 1: Depth

"How deep do you want to go?"

- **Overview** - High-level mental model. What does this do and why does it exist?
  Best for: unfamiliar codebases, quick orientation
- **Deep Dive** - Line-level detail. How does it work step by step?
  Best for: debugging, learning a pattern, code review

## Question 2: Mode

"How do you want to experience it?"

- **Walkthrough** - Sidebar auto-plays through the code with timed highlights.
  Hands-free. Press Ctrl+Shift+Space to start.
- **Read** - Step through manually. I'll explain each section in the terminal and
  highlight the code. Type "next" to advance.

## Output

Store both answers and pass them to the Scout step.
- `depth`: `"overview"` or `"deep-dive"`
- `mode`: `"walkthrough"` or `"read"`

If the user's original message already implies a preference (e.g. "quickly explain" - overview,
"walk me through in detail" - deep dive), you may skip asking and confirm instead.

