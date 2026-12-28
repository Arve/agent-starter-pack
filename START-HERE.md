# Start here

**Pack version:** 0.3.0

A starter pack for building software with a coding agent. The documents carry the project's memory, so that any new agent session can pick up the work without the earlier conversation.

The pack does not depend on a language, a platform or another project.

## Set up a new project
1. Copy everything in this folder, including files that start with a dot, into the root of the new project. Leave out `.git`, `README.md`, `HUMANS.md` and `LICENSE`, which belong to the pack itself. `HUMANS.md` has a command for this. In an existing project, compare files with the same name first, so that nothing is overwritten.
2. Open the project in your editor and start an agent session.
3. Paste the setup prompt below.
4. When setup is complete, and TBD-003 in the specification is resolved, delete `START-HERE.md` and `OPTIONAL-RULES.md`.

Text in double braces, such as `{{PROJECT_NAME}}`, is to be filled in. This lists what is left:

```sh
grep -rn --exclude-dir=.git --exclude=START-HERE.md '{{' .
```

`Specs/_TEMPLATE.md` keeps its braces, because it is copied for each subsystem. So do the templates in `DECISIONS.md` and `TASKS.md`.

## Setup prompt

> Read START-HERE.md, AGENTS.md, AGENT-SAFETY.md, SPECIFICATION.md, DECISIONS.md, TASKS.md, ARCHITECTURE.md and OPTIONAL-RULES.md. This is a new project, and the documents are templates. If there is already code here, inspect it first. Do not write application code yet.
>
> Interview me, a few questions at a time, about: the purpose and who it is for, what it must never do, platform and language, privacy and network use, what must never be modified, which folders outside the project you may use, if any, dependencies and tool versions, how it is built and tested, including coverage, performance and security checks, and what the first usable version contains. Do not guess. Whatever I have not decided becomes a TBD.
>
> Then suggest which optional rules fit, and show me a summary of what you will write. When I approve, fill in the documents and the two scripts. Finish by listing the open decisions and the first task you suggest.

## Start later sessions

> Read AGENTS.md, AGENT-SAFETY.md, SPECIFICATION.md and TASKS.md. Inspect the repository and identify the next incomplete implementation task. Do not code yet. Report your understanding, relevant requirement IDs, dependencies and unresolved decisions.

## What each file is for
| File | Purpose |
|---|---|
| `AGENTS.md` | How agents work here. The home for working rules, apart from safety. |
| `AGENT-SAFETY.md` | What agents may touch, and what they must never do. |
| `CLAUDE.md` | Makes Claude Code read `AGENTS.md` and `AGENT-SAFETY.md`. |
| `.claude/settings.json` | Technical limits for Claude Code: a sandbox, and no file access outside the project. |
| `SPECIFICATION.md` | What the product must do, and what is undecided. |
| `DECISIONS.md` | What was decided, and why. |
| `TASKS.md` | What is being done now, and what is next. |
| `TASKS-ARCHIVE.md` | Completed work. Read only when needed. |
| `ARCHITECTURE.md` | Modules and their boundaries, as built. |
| `Specs/` | Details of one subsystem each. |
| `Tests/README.md` | Rules for tests and manual checks. |
| `Scripts/` | One command to build, and one for all automated checks. |
| `OPTIONAL-RULES.md` | Rules to pick from during setup. |
