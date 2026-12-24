# Guardrail: deleting

- **Never delete a file.** Move it to `recycling/` instead, with the date in front of its name, for example `recycling/YYYY-MM-DD-old-notes.md`.
- If something really must be deleted, ask the user to do it.
- **This one is locked by a hook.** `.claude/hooks/no-delete.sh` runs before every shell command and refuses any command that deletes, in every permission mode. This file gives the reason; the hook is the lock. See https://initial1.com/book/make-claude-code-refuse-an-action-with-a-hook
