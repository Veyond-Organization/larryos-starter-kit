---
name: wrap
description: Closes a working session cleanly, so the next session starts where this one stopped. Use when the user runs /wrap.
disable-model-invocation: true
---

Close this session in this order. Dates are written `YYYY-MM-DD`, today's date.

1. **List what happened** in this session, from the conversation: what was finished, what is still moving, what was decided.
2. **Finished work:** for each piece, add a dated entry to its subject's `LOG.md`: what was done, and anything still open. Remove its line from `SESSION_STATE.md`. Changes to LarryOS itself go in the top-level `LOG.md`.
3. **Work still moving:** make sure `SESSION_STATE.md` has exactly one dated line for it, with a pointer to its subject folder.
4. **Briefs:** update the section "Where we stopped" in the `BRIEF.md` of every subject touched.
5. **New durable facts,** such as a correction or a preference: make sure each one is saved in auto memory, Claude Code's own notes. A fact true for one subject only goes in that subject's `BRIEF.md`. Check first that the fact is not there already.
6. **Report in at most eight lines:** what you logged, what stays open, and what needs the user. If nothing needs the user, say so.
