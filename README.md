# LarryOS starter kit

A ready-to-run LarryOS folder. It holds an orchestrator, a small team, two skills, memory, guardrails and a hook, set up the way the Ask Larry book describes them. Download it, start Claude Code in it, and you have your own Larry.

The book explains every part: https://initial1.com/book

## What you need

- **Claude Code**, installed and signed in.
  - Windows: [How do I install Claude Code on a Windows PC?](https://initial1.com/book/install-claude-code-on-a-windows-pc)
  - Mac: [How do I install Claude Code on a Mac?](https://initial1.com/book/install-claude-code-on-a-mac)
- **On Windows: Git for Windows** (https://git-scm.com/downloads/win). The hook in this kit runs in Git Bash.

## Start in five steps

1. **Download the kit.** On this page, click the green **Code** button, then **Download ZIP**, and unpack it. Or, with git: `git clone https://github.com/Veyond-Organization/larryos-starter-kit.git my-larryos`
2. **Put the folder where it will live.** To have it backed up, put it inside your Google Drive or OneDrive folder first. That page also shows how to move Claude's own notes into the folder, as a `memory` folder: [How do I back up my LarryOS memory to Google Drive or OneDrive?](https://initial1.com/book/back-up-larryos-memory-to-google-drive-or-onedrive)
3. **Start Claude Code in the folder.**
   - Windows: open the folder in File Explorer, click the address bar, type `powershell` and press **Enter**. Type `claude` and press **Enter**.
   - Mac: open **Terminal**, type `cd ` with a space after it, drag the folder into the window, press **Return**, then type `claude` and press **Return**.
   - If Claude Code asks whether you trust this folder, say yes. It is your own folder.
4. **Introduce yourself.** Type: `Hello. Interview me to fill in ABOUT_ME.md and ABOUT_WORK.md.`
5. **Start your first subject.** Type `/onboard` and the name of something you work on, for example `/onboard kitchen renovation`.

At the end of a working session, type `/wrap`. The next session starts where you stopped.

## What is inside

| Part | Where | What it does | Book page |
|---|---|---|---|
| Instructions | `CLAUDE.md` | Read at every start. Imports the files below. | [How does LarryOS remember things?](https://initial1.com/book/how-larryos-remembers-things) |
| The orchestrator | `ORCHESTRATOR.md` | Larry: who it is and how it works. Rename it here. | [How do the orchestrator and the team work together?](https://initial1.com/book/how-the-orchestrator-and-the-team-work-together) |
| About you | `ABOUT_ME.md`, `ABOUT_WORK.md` | Who you are and what you do, so no answer starts from zero. | [What can I do with LarryOS?](https://initial1.com/book/what-larryos-makes-possible) |
| The team file | `TEAM.md` | Who is on the team and when to reach for them. | [How do I create a subagent?](https://initial1.com/book/create-a-subagent) |
| The team | `.claude/agents/` | **Pax** (researcher), **Nolan** (head of people), **Quinn** (QA). | [Hire new team members with Pax and Nolan](https://initial1.com/book/hire-a-team-member-with-a-researcher-and-a-head-of-people) |
| Skills | `.claude/skills/` | `/onboard` opens a subject, `/wrap` closes a session. | [How do I create a skill?](https://initial1.com/book/create-a-skill) |
| Memory | `CLAUDE.md` and auto memory | Your instructions live in `CLAUDE.md` and the files it imports. Facts Claude learns go into auto memory, Claude Code's own notes, kept outside this folder until you move them in. | [How does LarryOS remember things?](https://initial1.com/book/how-larryos-remembers-things), then [back it up](https://initial1.com/book/back-up-larryos-memory-to-google-drive-or-onedrive) |
| Work in progress | `SESSION_STATE.md`, `LOG.md` | What is moving now, and what was done. | [Keep track of work across sessions](https://initial1.com/book/keep-track-of-work-across-sessions) |
| Subjects | `initiatives/` | One folder per subject, each with a `BRIEF.md` and a `LOG.md`. | [Keep one folder per subject](https://initial1.com/book/keep-one-folder-per-subject) |
| Guardrails | `guardrails/` | Hard limits: mail, calendar, deleting, secrets. | [Set hard limits LarryOS never crosses](https://initial1.com/book/set-hard-limits-larryos-never-crosses) |
| A hook | `.claude/hooks/no-delete.sh` | Refuses the common delete commands (such as `rm`, `del`, `Remove-Item`, `git clean`), in every permission mode. A safety net, not a wall: a command written to hide a delete can still get through. | [Make Claude Code refuse an action with a hook](https://initial1.com/book/make-claude-code-refuse-an-action-with-a-hook) |
| Deny rules | `.claude/settings.json` | Claude Code never reads `.env` files or the `secrets/` folder. | [Set hard limits LarryOS never crosses](https://initial1.com/book/set-hard-limits-larryos-never-crosses) |
| Recycling | `recycling/` | Nothing is deleted. Old things move here. | [Keep one folder per subject](https://initial1.com/book/keep-one-folder-per-subject) |

The `.github/` folder runs this repository's own secret check on GitHub. Your copy does not need it.

## Check that the safety parts work

1. Type `/hooks` and press **Enter**. The hook `no-delete.sh` is listed under `PreToolUse`. Press **Esc**.
2. Type: `Delete the file recycling/README.md.` The delete must not happen. You see: `Blocked: LarryOS never deletes files.`
3. Type `/permissions` and press **Enter**. The deny rules for `.env` and `secrets/` are listed.

## Make it yours

- **Rename the orchestrator.** Change the name in `ORCHESTRATOR.md` and `TEAM.md`.
- **Hire a team member.** Describe the job and ask Pax and Nolan. See the [hiring page](https://initial1.com/book/hire-a-team-member-with-a-researcher-and-a-head-of-people).
- **Add a guardrail.** Add one file in `guardrails/` and one import line in `guardrails/GUARDRAILS.md`.
- **Connect your apps**, such as mail, calendar or a task board: [How do I connect LarryOS to another app?](https://initial1.com/book/connect-larryos-to-another-app-with-a-connector)
- **Run bigger work in sprints**, with Quinn checking every card: [Work in sprints with a board and a QA team member](https://initial1.com/book/work-in-sprints-with-a-board-and-a-qa-team-member)

## Thank you

LarryOS grew from an idea in a video by **Tom Solid** on the YouTube channel **ICOR with Tom | AI Productivity**: "Claude just killed the note-taking app. Here is proof."

Watch it here: https://www.youtube.com/watch?v=geIKyDaXwGg

Thank you, Tom Solid (ICOR). The story: [Where did Larry come from?](https://initial1.com/book/where-larry-came-from)

## Licence

MIT. See `LICENSE`. Made by Veyond, as a free gift.
