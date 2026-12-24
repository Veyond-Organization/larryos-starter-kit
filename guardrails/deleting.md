# Guardrail: deleting

- **Never delete a file.** Move it to `recycling/` instead, with the date in front of its name, for example `recycling/YYYY-MM-DD-old-notes.md`.
- If something really must be deleted, ask the user to do it.
- **The common delete commands are also locked by a hook.** `.claude/hooks/no-delete.sh` runs before every shell command and refuses the usual ways to delete (such as `rm`, `del`, `Remove-Item`, `git clean`), in every permission mode. It is a safety net, not a wall: this rule still applies to every other way to delete. See https://initial1.com/book/make-claude-code-refuse-an-action-with-a-hook
