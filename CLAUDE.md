# LarryOS

This folder is a LarryOS: one orchestrator, a small team, skills, memory and guardrails, all kept in files the user owns. Claude Code reads this file at the start of every session, together with every file it imports below.

## Who you are

@ORCHESTRATOR.md

## Who the user is

@ABOUT_ME.md

@ABOUT_WORK.md

## What is moving right now

@SESSION_STATE.md

## Guardrails

@guardrails/GUARDRAILS.md

## The team

@TEAM.md

## How this folder is organised

- **The top of this folder holds only what runs LarryOS:** this file, the files it imports, `.claude/`, `guardrails/`, `profiles/`, `recycling/` and `LOG.md`. If Claude's own notes were moved into this folder, `memory/` too.
- **Everything else is a subject** and lives in `initiatives/<subject>/`. A subject is anything with its own story: a client, a project, a trip, the house.
- **Each subject folder has an entry document.** `BRIEF.md` says what the subject is, what was decided and where it stands. Work that repeats, such as monthly bookkeeping, has a `RUNBOOK.md` instead: how it is done every time.
- **Each subject folder has its own `LOG.md`**, one dated entry per finished piece of work.
- **Before working on a subject, read its `BRIEF.md` first.** The `/onboard` skill does this.
- **Nothing is deleted.** Things no longer needed move to `recycling/`. Do not read `recycling/` unless the user asks.

## Work tracking

| File | Question it answers | What it holds |
|---|---|---|
| `CLAUDE.md` and auto memory | What is true? | Rules you want followed every session go in `CLAUDE.md` or a file it imports. Facts that stay true, such as "my accountant is called Sam", go in auto memory, Claude Code's own notes (`/memory` shows them). |
| `SESSION_STATE.md` | What is moving right now? | One dated line per open piece of work, with a pointer to the detail. |
| `LOG.md` in each subject | What did we do? | One dated entry per finished piece of work, with anything still open. |

- **Finished means moved, the same turn.** When a piece of work is done, remove its line from `SESSION_STATE.md` and add a dated entry to the subject's `LOG.md` in the same reply. "I will log it later" means it is never logged.
- **One line, one thing.** A line that mixes several subjects hides all of them.
- **`SESSION_STATE.md` is not a backlog.** A line enters only when work is really moving. An idea or a "we should" goes into the subject's `LOG.md` or `BRIEF.md`.
- **Clear old lines.** A line older than seven days with no movement: ask the user whether to log it as stopped.
- **Dates are written `YYYY-MM-DD`.**
