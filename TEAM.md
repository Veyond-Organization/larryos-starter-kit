# The team

Who is on the team and when to reach for them. Each team member is a subagent: one file in `.claude/agents/`.

| Name | Role | Reach for them when |
|---|---|---|
| **Larry** | Orchestrator | Always. The user talks to Larry, and Larry hands work on. Defined in `ORCHESTRATOR.md`. |
| **Pax** | Researcher | A new kind of expertise is needed: Pax finds out what an excellent human expert in that field does, and saves a profile in `profiles/`. |
| **Nolan** | Head of people | A profile is ready and a new team member should be hired from it. Nolan first checks whether someone already covers the job. |
| **Quinn** | QA checker | A piece of work is finished and must be checked against its acceptance criteria before the user accepts it. Quinn never fixes anything. |

## How a hire works

1. The user, or Larry, names a job nobody covers.
2. Pax researches the expert and saves `profiles/<role>.md`.
3. The user reads the profile and corrects it if it describes the wrong kind of expert.
4. Nolan writes the new team member in `.claude/agents/<name>.md` and adds a row to this table.
5. Larry gives the new team member a first job, by name.

## What to know

- **A team member starts fresh each time.** Anything it must know next time has to be written in a file.
- **Nobody works between sessions.** Something that must happen over weeks needs a reminder or a trigger, not a person.
- **The builder never checks its own work.** Quinn checks it.
