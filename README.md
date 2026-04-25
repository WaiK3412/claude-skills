# claude-skills

A collection of reusable [Claude Code](https://claude.com/claude-code) skills for web app and general development workflows.

## Structure

- `general/` — language- and framework-agnostic skills
  - `git-commit/` — commit message conventions
- `webapp/` — skills for web application work
  - `api-route/` — building REST endpoints
  - `code-review/` — reviewing code for bugs and security issues
  - `component/` — building React + Tailwind UI components
  - `deploy/` — production deployment steps
  - `frontend-design/` — UI/visual design guidance
- `scripts/install.sh` — pulls all `webapp/` skills into a project's `.claude/skills/`
- `.claude/` — local Claude Code settings and hooks for this repo

## Install into a project

From the root of any project:

```bash
curl -sSL https://raw.githubusercontent.com/WaiK3412/claude-skills/main/scripts/install.sh | bash
```

This clones the repo and copies every skill under `webapp/` into `.claude/skills/`.

## Adding a new skill

1. Create a directory under the appropriate category (`general/`, `webapp/`, …).
2. Add a `SKILL.md` with frontmatter:

   ```markdown
   ---
   name: skill-name
   description: When this skill should be used.
   ---

   Skill instructions here.
   ```

3. Keep skill bodies short and action-oriented — they are loaded into the model's context whenever the skill matches.
