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
- A refusal from an external service, such as HTTP 429, is respected. State how long to wait, or that the request is not repeated.
- Error messages name the service and the actual error.

## User interface
- An accessibility review is done before the first release.
- Texts are prepared for translation from the start.
- Changes to appearance are checked in the running application, not only in code.

## Other platforms
- Support for {{OTHER_PLATFORM}} is undecided. If a request conflicts heavily with it, explain the conflict and ask before implementing.

## Public repository
- Before publishing, check the history for private addresses, secrets and material that may not be shared.
- State whether contributions are accepted, and under which licence.
