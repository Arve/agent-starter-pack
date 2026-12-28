# Optional rules

Choose during setup. Copy what fits into `AGENTS.md` or `SPECIFICATION.md`, adapt it, and delete this file.

## Privacy
- The product MUST work without an internet connection.
- The user's data MUST stay on the device.
- Telemetry and analytics MUST NOT be used.
- External lookups MUST require consent. The specification lists exactly what is sent, and to whom.

## The user's data
- Original files MUST NOT be modified. Corrections are stored separately.
- Unknown values MUST be shown as unknown, never made up.
- What the user has corrected takes precedence over anything the product infers, and survives updates.
- Before a change to the database format, ask whether the current version works and whether to make a backup.

## Devices and services
- Record what a device or service was seen to do, with its version and the date. Do not rely on its documentation alone.
- When an external service refuses a request such as with HTTP 429, tell the person using the product how long to wait, or that the request is not repeated.
- Error messages name the service and the actual error.

## Network clients
Suggestions for NET-001. Give the chosen ones their own IDs in `SPECIFICATION.md`.
- All requests MUST go through one shared client that enforces these rules. Other code MUST NOT open connections itself.
- The client MUST limit requests per second and simultaneous connections, for each host and in total. The limits MUST be written in the specification.
- Retries MUST have a small fixed maximum, and wait longer each time with random variation. Only requests that are safe to repeat may be retried automatically.
- The client MUST obey refusals, such as HTTP 429 and `Retry-After`. It MUST NOT retry other 4xx responses unchanged, or get around a block, such as by changing address or identity.
- After repeated failures, the client MUST stop contacting that host for a while, instead of continuing to try.
- Every request MUST have a time limit and a maximum response size. Redirects, pages and links followed MUST have a fixed maximum.
- The client MUST identify itself honestly with the application's name and version, without personal data. It MUST NOT pretend to be a browser or another client.
- Responses SHOULD be cached, and identical simultaneous requests combined. Polling MUST have a minimum interval, and scheduled requests MUST vary their start time, so that many installations do not call at once.
- Automated tests MUST prove these limits against a fake that refuses, fails, hangs and redirects forever. They MUST count the requests, and fail if there are too many.
- The specification MUST list every service, host and type of device that the application may contact, what is sent, and why. The application MUST NOT contact anything else.

## User interface
- An accessibility review is done before the first release.
- Texts are prepared for translation from the start.
- Changes to appearance are checked in the running application, not only in code.

## Other platforms
- Support for {{OTHER_PLATFORM}} is undecided. If a request conflicts heavily with it, explain the conflict and ask before implementing.

## Public repository
- Before publishing, check the history for private addresses, secrets and material that may not be shared.
- State whether contributions are accepted, and under which licence.
