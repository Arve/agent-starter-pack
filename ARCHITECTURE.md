# Architecture

**Status:** Nothing is built yet.

Describe what is built, not what is planned. Mark suggestions as suggestions, so that they are not taken for approved modules.

## Modules
For each module: what it does, and what it must not know about.

| Module | Responsibility | May use | Must not know about |
|---|---|---|---|
| {{MODULE}} | {{RESPONSIBILITY}} | {{MODULES}} | {{MODULES}} |

Add a module when its phase begins, not before.

## Constraints
- Keep the core logic independent of the user interface.
- Put hardware, network, clock and file system behind interfaces that tests can fake.
- Do not add dependencies without approval.

## How it works
Explain what the code does not show by itself: who owns which state, what runs in the background, and why an obvious solution was not used. Refer to decisions by ID.
