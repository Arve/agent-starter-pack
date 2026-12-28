# Tasks

**Status:** Setting up the project.

Keep this file short, because it is read in every session. Move completed task records to `TASKS-ARCHIVE.md`, and leave one line under Phases.

## Phases
Not a schedule. The user decides the order.
- [ ] P0 — Fill in the documents and resolve the decisions that block P1.
- [ ] P1 — A minimal application, with build and test scripts that work.
- [ ] P2 — {{FIRST_USABLE_FEATURE}}

## Current work
None.

## Tasks for the user
Work that only the user can do, such as accounts, purchases, legal questions and approvals. Number them H1, H2 and so on.

None.

## Bugs
None.

## Checks waiting for the user
Checks that need real hardware, a live service or human judgement. They count as not verified until the user has reported a result.

None.

## Before the first release
Security bugs, performance regressions and failing tests cannot be listed here. Nothing here blocks another task. If that changes, mark the other task as blocked.

None.

## Templates

### Task
```markdown
### {{TASK_ID}} — {{TITLE}}
- **Status:** planned | in progress | blocked by … | waiting for the user's check | waiting for approval | complete (YYYY-MM-DD)
- **Requirements:** {{IDS}}
- **Files:** {{FILES_OR_MODULES}}
- **Tests:** {{COMMAND_RESULT_COVERAGE_AND_NUMBER_OF_NEW_TESTS}}. Tests of expected failures: {{NUMBER}}. Existing tests changed: none.
- **Performance:** {{MEASURED_BEFORE_AND_AFTER_OR_WHY_NOT_AFFECTED}}
- **Security:** {{WHAT_WAS_CHECKED_AND_FOUND_OR_WHY_NOT_AFFECTED}}
- **Decisions and deviations:** {{IDS_OR_NONE}}
- **Follow-up:** {{TASKS_OR_NONE}}
- **If unfinished:** {{WHAT_IS_DONE_WHAT_REMAINS_AND_WHAT_FAILED}}
- **Approved by the user:** {{DATE_OR_NOT_YET}}
```

### Bug
```markdown
### Bug — {{WHAT_THE_USER_SEES}}
- **Status:** reported | in progress | waiting for the user's check | waiting for approval | fixed (YYYY-MM-DD)
- **Requirement:** {{ID}}
- **Reported:** {{BY_WHOM_WHEN_AND_HOW_TO_REPRODUCE}}
- **Cause:** {{CAUSE}}
- **Not known:** {{WHAT_IS_STILL_UNEXPLAINED}}
- **Files:** {{FILES}}
- **Tests:** {{NEW_TESTS_THAT_FAIL_WITHOUT_THE_FIX}}
- **Approved by the user:** {{DATE_OR_NOT_YET}}
```
