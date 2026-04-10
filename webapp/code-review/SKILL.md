---
name: code-review
description: Review code for bugs, security issues, and improvements. Use when asked to review or audit code quality.
---

When reviewing code check for:
1. Security: exposed secrets, SQL injection, XSS risks
2. Performance: unnecessary re-renders, N+1 queries
3. Error handling: are all failure paths covered?
4. Naming: are variables and functions descriptive?

Output format: list issues as [CRITICAL / WARNING / SUGGESTION]
