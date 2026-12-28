# For humans: read this first

The other files here are mostly written for coding agents, such as Claude Code. This one is for you.

## What this is
A set of rules and document templates that you copy into a software project. They tell a coding agent how to work there: what it may touch, when it must ask, how it must test, and when work counts as done.

The documents also work as the project's memory. An agent forgets everything between sessions, so requirements, decisions and tasks are written down where the next session can read them.

The rules started as development notes and best practices from building an app called Kvil. You do not need to know that app to use them.

There is no application here, and nothing to install. The pack does not depend on a language or platform.

## What you are signing up for
The rules are strict on purpose.

- **You approve the work.** The agent proposes a change and waits. No task or branch is closed until you say so.
- **Every automated test must pass**, with full coverage, including tests of things that should fail.
- **Security bugs always block**, no matter how minor. Not even you can approve one.
- **Performance regressions block**, unless you approve that specific one with a valid reason.
- **The agent stays in the project folder.** It asks once before it touches any other folder, even to read, and it asks before deleting files.
- **No penetration testing, ever**, or anything like it. The single exception is when you give one IP address, the service, its port number and a very explicit reason. That covers one test of that target.
- **The software it writes must behave too.** An application must not flood or attack a service, even by accident. You choose the exact limits during setup.
- **The agent leaves your servers and devices alone.** It may not scan, probe or contact anything that it did not start itself, on your computer, your network or the internet, before you approve it.
- **The agent will argue with you** when it has evidence that you are wrong.

This is slower than letting an agent run freely. For a throwaway experiment, it is probably too much.

## Add it to your project
You need `git`, `rsync` and a coding agent. Commit or back up your project first.

1. Get the pack:

   ```sh
   git clone https://github.com/Arve/agent-starter-pack.git
   cd agent-starter-pack
   ```

2. See what would be copied. Replace the path with your project's folder, which must already exist. The `n` in `-avn` means that nothing is changed yet:

   ```sh
   rsync -avn --ignore-existing --exclude=/.git --exclude=/README.md --exclude=/HUMANS.md --exclude=/LICENSE ./ /path/to/your/project/
   ```

3. If the list looks right, run the same command with `-av` instead of `-avn`.

   Files that you already have are never overwritten. This also means that they are skipped, so if you have your own `AGENTS.md`, `CLAUDE.md` or `.gitignore`, add the pack's contents to them by hand. Without `AGENTS.md` and `CLAUDE.md`, the agent may never see the rules.

   `LICENSE` is left out on purpose. It puts this pack in the public domain, and copying it could say the same about your project.

4. Open **your project**, not this repository, in your editor, and start an agent session there.
5. Paste the setup prompt from [START-HERE.md](START-HERE.md). The agent interviews you, and fills in the templates when you have approved a summary.
6. Read what it wrote, `AGENTS.md` and `AGENT-SAFETY.md` above all. You are the one who has to agree with them.
7. Delete `START-HERE.md` and `OPTIONAL-RULES.md` from your project.

`Scripts/build.sh` and `Scripts/test.sh` fail until setup has filled in your project's own commands. That is intended.

## Limits for Claude Code
`.claude/settings.json` backs up some of the rules with technical limits. Claude Code reads it when you work in the project. Other agents ignore it, and need their own equivalent.

- The file tools cannot read or write outside the project folder, unless you open another folder.
- Shell commands run in a sandbox that limits what they can read, write and reach on the network. They cannot leave it.
- Claude asks before deleting with `rm`, and before it commits, merges or pushes.

Expect some friction. Tools that keep caches or settings in your home folder may fail until you allow those folders, and network access may need your approval. Claude may also be unable to push, because the sandbox hides your GitHub login. Run `git push` yourself in a terminal. The sandbox works on macOS, Linux and WSL. Where it cannot start, Claude Code is set to stop instead of running without it.

If you already have a `.claude/settings.json`, the copy command keeps yours, and you must merge the two by hand.

The sandbox filters network access for shell commands. Do not count on it for programs that you start yourself, or for connected tools such as MCP servers. It may also stop tests from starting a fake server on your computer. `sandbox.network.allowLocalBinding` allows that, but may make your other local servers easier to reach, so it is left off.

### Opening another folder
The agent asks you once for each folder. Saying yes in the chat is permission, but it does not open the technical limit. Claude Code refuses folders outside the project until you add them yourself:

- For one session, type `/add-dir` followed by the path.
- To make it permanent, add the path to `permissions.additionalDirectories` in `.claude/settings.local.json`. Git ignores that file, so your paths stay private.

Adding a folder opens it for both reading and writing. If you approved only reading, only the written rules hold the agent to that.

## What to read
| File | Why |
|---|---|
| [START-HERE.md](START-HERE.md) | Setup, and what each file is for |
| [AGENTS.md](AGENTS.md) | How the agent must work |
| [AGENT-SAFETY.md](AGENT-SAFETY.md) | What the agent must never do |
| [OPTIONAL-RULES.md](OPTIONAL-RULES.md) | Rules that suit only some projects |

## What it cannot promise
Rules in a document are instructions, not a lock. An agent can misread or ignore them. Keep backups, commit often, read what the agent asks you to approve, and keep your tool's sandbox and permission settings on. They reduce the risk, but they do not remove it, and inside the project folder the agent can still do damage.

The pack is new, and its setup has not yet been tried in a real project.

## Licence
Public domain, under the [Unlicense](LICENSE). Use it, change it and share it as you like. It comes with no warranty.
