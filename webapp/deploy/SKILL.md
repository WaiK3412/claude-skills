---
name: deploy
description: Deploy the application to production.
disable-model-invocation: true
---

Run these steps in order:
1. Run tests: `npm test`
2. Build: `npm run build`
3. Check no .env secrets are committed: `git status`
4. Push to main: `git push origin main`
5. Confirm deployment URL is live
