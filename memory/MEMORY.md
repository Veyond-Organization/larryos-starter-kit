# Memory index

Durable facts: things that will still be true next month. **One file per fact in this folder, one line here per file.** This index is read at every start, so keep it under about 150 lines. The fact files are opened when they are needed.

- **What goes here:** corrections and preferences ("answer in bullets"), people and roles ("my accountant is called Sam"), how things are done.
- **What does not:** work in progress (that is `SESSION_STATE.md`) and what was done (that is a `LOG.md`).
- **Narrowest scope that is still true:** a fact true for one subject only goes in `initiatives/<subject>/memory/` instead.
- **One line in, one line out.** When a fact stops being true, move its file to `recycling/` and remove its line.

Format of a line:

`- [Short title](file-name.md): the fact in one line`

Format of a fact file:

```
# Short title

The fact, in one or two sentences.

Why: where it came from, or why it matters.
Since: YYYY-MM-DD
```

Good to know: Claude Code also has **auto memory**, notes it writes by itself, stored outside this folder by default. To keep them here, see https://initial1.com/book/back-up-larryos-memory-to-google-drive-or-onedrive. If you point auto memory at this folder, remove the `@memory/MEMORY.md` line from `CLAUDE.md`, so the index is not read twice.

## Facts

(none yet)
