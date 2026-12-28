# {{SUBSYSTEM}} specification

Copy this file to `Specs/{{SUBSYSTEM}}.md` when a subsystem needs more detail than `SPECIFICATION.md` should hold. Remove sections that are not needed.

Requirements: {{IDS_OR_SECTION}} in `../SPECIFICATION.md`. Refer to them here, and do not repeat them in other words.

## Invariants
What must always be true, whatever changes.
- {{INVARIANT}}

## Behaviour
Details, limits and special cases. Give examples as a table where input leads to a result, and include cases that must not match.

| Input | Result |
|---|---|
| {{INPUT}} | {{RESULT}} |

## Findings
What was learned by testing, with the date and the versions tested. Keep facts apart from assumptions.

## Finding faults
Where the logs are, and what to look for.

## Testing
What is automated and with which fakes, and what the user has to check.

## Unresolved
Refer to the TBD in `../SPECIFICATION.md`.
