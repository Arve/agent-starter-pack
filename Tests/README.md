# Tests

Run everything with `Scripts/test.sh`.

## Rules
- Put the requirement ID in the test name.
- Test behaviour, not implementation.
- A test for a bug must fail without the fix.
- Tests give the same result every time: no dependence on network, clock, order or a fast computer.
- Create test data in temporary folders under `.build/`. `Scripts/test.sh` sets `TMPDIR` there. Never point a test at the user's own data.
- Contact only fakes that the test itself started, on a port chosen by the system. Block everything else, including other services on this computer (TEST-007).
- Use fakes or recorded responses for hardware and external services (TEST-001). Remove private values from recordings.

Automate every check (TEST-003). Ask the user only for what needs something real, or human judgement.

## Tests of expected failures
Test what must go wrong as carefully as what must work (TEST-006): invalid, missing and oversized input, refused access, lost connections, full disks and interrupted work.
- The test passes when the expected failure happens. The test run itself stays free of failures.
- Check the specific error, not only that something failed. Otherwise a different bug can make the test pass.
- Check that nothing was changed or left half done.
- If something that should fail succeeds, the test fails.
- Do not mark a test as expected to fail in order to hide a real bug.

## Coverage
Cover every implemented requirement, and every line and branch (TEST-005). Full coverage shows that code was run, not that it is right, so each test must also check a result. List approved exclusions here, with the reason and date.

None.

## Performance and security
- Compare performance with a recorded baseline, under the same conditions (PERF-003). Allow for normal variation, and state how much.
- Security checks run with the other tests (SEC-003). A check that needs network access needs the user's approval.

## Manual checks
Give the user (TEST-002):
- the requirement IDs, and the build to use;
- the equipment and setup needed;
- numbered steps, with the expected result of each;
- an example of what failure looks or sounds like;
- what to report back: pass or fail, what was observed, and any logs.

Record the reported result and its date in `TASKS.md`. Until then, the check is not verified.
