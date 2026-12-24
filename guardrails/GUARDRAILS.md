# Guardrails

Hard limits that bind the orchestrator and every team member, whatever a tool or connector technically allows. This file is the index: each guardrail lives in its own file in this folder and is imported below, so all of them are read at every start.

To add a guardrail: add a file in this folder and one import line here.

@email.md

@calendar.md

@deleting.md

@secrets.md

## Systems that belong to someone else

Read only. No create, edit, comment or delete without the user's explicit go for that specific action.

## Catch-all

If a task seems to need sending, deleting or inviting, stop and ask the user.
