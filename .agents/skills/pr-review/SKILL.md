---
name: pr-review
description: Review code changes or a pull request for correctness, security, performance, documentation, CI state, and merge readiness.
---

Review code changes and produce a concise, evidence-based report. Works with PRs, staged changes, unstaged changes, or specific files.

## Step 1: Determine Scope

Use the user's request to determine what to review:

- **PR number** such as `123` or `#123`: fetch PR metadata with `gh pr view`, the diff with `gh pr diff`, and checks with `gh pr checks` when available.
- **No explicit scope**: try `gh pr view` for the current branch. If there is no PR, review `git diff --cached`; if nothing is staged, review `git diff`.
- **`staged`**: review `git diff --cached`. If nothing is staged, say so before falling back.
- **File path**: review that file's current state and any relevant diff.

If there are no changes to review, say so and stop.

## Step 2: PR Quality Check

For PR reviews, check:

- Title: descriptive and under 72 characters.
- Description: explains why the change exists and includes a test plan.
- Size: flag PRs over 500 changed lines as candidates for splitting.
- Base branch: appears to target the right branch.
- CI: passing, failing, pending, or unavailable.
- Review comments: note unresolved comments if available.

Skip this section for staged, unstaged, or file-only reviews.

## Step 3: Code Review

Review in Codex's normal code-review stance. Prioritize bugs, regressions, missing tests, and security issues over style comments.

Check these dimensions when relevant:

- Correctness: wrong behavior, edge cases, data loss, race conditions, and error handling.
- Security: auth, authorization, injection, path traversal, secrets, token handling, and unsafe external input.
- Performance: unnecessary repeated work, large synchronous operations, inefficient queries, caching mistakes, and hot paths.
- Maintainability: unclear ownership, duplicated logic, fragile coupling, and inconsistent local patterns.
- Documentation: user-facing docs, public API docs, and misleading comments.
- Tests: missing coverage for changed behavior, regressions, and failure paths.

Only report findings you can ground in the code or diff. Include file and line references where possible.

## Step 4: Synthesize Report

For PR reviews:

```markdown
## PR Review: #[number] - [title]

**Author**: [author] | **Base**: [base] -> **Head**: [head] | **Changed**: [N files, +X/-Y lines]

### Findings
#### Critical / High
- File:Line - issue and why it matters

#### Medium
- File:Line - issue and why it matters

#### Low
- File:Line - issue and why it matters

### PR Quality
- Title: [ok / needs improvement]
- Description: [ok / missing test plan / empty]
- Size: [ok / large - consider splitting]
- CI: [passing / failing / pending / unavailable]
- Unresolved comments: [none / list]

### Verdict
[Ready to merge / Needs changes - summarize blockers]
```

For non-PR reviews:

```markdown
## Review Summary

**Scope**: [staged changes / unstaged changes / file path]

### Findings
#### Critical / High
- File:Line - issue and why it matters

#### Medium / Low
- File:Line - issue and why it matters

### Passed
- [areas reviewed with no issues]
```

If there are no findings, say that clearly and mention any remaining test gaps or residual risk.
