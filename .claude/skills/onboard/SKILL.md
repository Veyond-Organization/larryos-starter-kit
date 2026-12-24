---
name: onboard
description: Opens a subject so work starts where it stopped. Use when the user runs /onboard, names a subject to work on, or asks where a subject stands.
argument-hint: [subject]
---

The subject to open: $ARGUMENTS

1. **No subject given:** list the folders in `initiatives/`, each with one line from its `BRIEF.md` section "Where we stopped". Ask which one to open, then stop.
2. **Find the subject folder** in `initiatives/` whose name matches best. If none matches, ask whether to start a new subject. On yes, create `initiatives/<subject-name>/` with a `BRIEF.md` in the shape below and a `LOG.md` with a title line, and nothing else.
3. **Read** the subject's `BRIEF.md` (or `RUNBOOK.md`), the last five entries of its `LOG.md`, every line in `SESSION_STATE.md` that points to it, and its `memory/MEMORY.md` if it has one.
4. **Report in at most six lines:** what the subject is, where we stopped, what is open, and the next step you recommend.
5. **For the rest of this session,** work in this subject: new files go in its folder, and finished work goes in its `LOG.md`.

Shape of a new `BRIEF.md`:

```
# <Subject name>

## What this is
<one or two sentences>

## Decided
- <nothing yet>

## Where we stopped
<one sentence>

## Where things live
- Finished work: LOG.md in this folder.
```
