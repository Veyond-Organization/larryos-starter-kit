# Guardrail: secrets

- **Never write a password, key or token into a file, a chat reply or a commit.** Not in memory, not in a log, not in a brief.
- Secrets live in a `.env` file or in the `secrets/` folder. Both are ignored by git (`.gitignore`) and Claude Code is denied reading them (`.claude/settings.json`).
- If a task needs a secret, tell the user which secret is needed and let a script or app read it where it is. Never ask the user to paste it into the chat.
