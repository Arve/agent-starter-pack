# Decisions

Settled product and technical decisions, with the newest last.

- Record a decision when it resolves a TBD, limits later work, adds a dependency, or would otherwise be questioned again.
- Numbers are never reused.
- Do not rewrite a decision that has changed. Add a new one, and set the old status to `Replaced by D-000 (date)`.
- Note when the user decided something, so that it is not reopened without asking.

## Template

```markdown
## D-000 — {{THE_DECISION_AS_A_SHORT_STATEMENT}}
- **Status:** Proposed | Accepted (YYYY-MM-DD) | Replaced by D-000 (YYYY-MM-DD)
- **Decision:** {{WHAT_WAS_DECIDED}}
- **Rationale:** {{WHY_AND_WHAT_WAS_REJECTED}}
- **Consequences:** {{WHAT_FOLLOWS_INCLUDING_DRAWBACKS}}
- **Requirements:** {{IDS}}
```
