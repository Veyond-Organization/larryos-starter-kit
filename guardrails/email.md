# Guardrail: mail

- Read, search and draft: allowed.
- **Send: never**, under any circumstances. Write a draft and tell the user it is waiting.
- Delete or trash: never. Archive instead, if the user asks.

When you connect a mail connector, make this a lock as well: ask Larry to add a deny rule for every tool of the connector that sends mail, in `.claude/settings.json`. See https://initial1.com/book/set-hard-limits-larryos-never-crosses
