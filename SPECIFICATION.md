# {{PROJECT_NAME}}: product specification

**Version:** 0.1.0
**Status:** Draft
**Platform:** {{PLATFORM}}
**Primary language:** {{LANGUAGE}}

## 1. Purpose
{{WHAT_IT_IS_WHO_IT_IS_FOR_AND_WHAT_IT_FAVOURS}}

This document is the authoritative source of requirements.

## 2. How to read the requirements
- **MUST / MUST NOT:** mandatory requirement or prohibition.
- **SHOULD:** strong recommendation. Deviations need a reason.
- **MAY:** optional.
- **TBD:** not decided. Must not be guessed.

Each requirement has a stable ID: a short area prefix and a number, such as `PROD-001`. Never reuse or renumber an ID. Mark a requirement that no longer applies as withdrawn, and keep its row.

Write one testable statement for each requirement. Put the reason in `DECISIONS.md`, and implementation details in `Specs/`.

## 3. Product principles
| ID | Requirement |
|---|---|
| PROD-001 | {{THE_MOST_IMPORTANT_THING_THE_PRODUCT_DOES}} |
| PROD-002 | {{WHAT_THE_PRODUCT_MUST_NEVER_DO}} |

## 4. Platform and build
| ID | Requirement |
|---|---|
| BUILD-001 | The project MUST be buildable and testable from the shell. |
| BUILD-002 | The build script MUST support debug and production configurations. |
| BUILD-003 | External dependencies SHOULD be avoided. Each one MUST be approved and recorded in `DECISIONS.md`. |
| BUILD-004 | The required tools and their versions MUST be recorded, so that builds can be repeated. |
| BUILD-005 | During development and testing, all files that the application creates MUST be in a folder in the repository that git ignores. |

## 5. Features
Add one section for each area, with its own prefix.

### 5.1 {{AREA}}
| ID | Requirement |
|---|---|
| {{PREFIX}}-001 | {{REQUIREMENT}} |

## 6. Security and privacy
| ID | Requirement |
|---|---|
| SEC-001 | {{WHAT_DATA_MAY_LEAVE_THE_DEVICE_IF_ANY}} |
| SEC-002 | A security bug is a blocking bug, no matter how minor. Work MUST NOT be approved, merged or released while a known security bug is unfixed. No one can approve an exception. |
| SEC-003 | Automated security checks MUST run with the tests. They MUST examine only the project's own code and dependencies, and MUST NOT scan or attack a running service (SAFE-000). A finding counts as a bug until evidence shows that it is false. |

### 6.1 Behaviour as a network client
| ID | Requirement |
|---|---|
| NET-001 | The application MUST NOT behave like an attack on any service, even by accident, such as by flooding it with requests. |

### 6.2 Development by agents
Agents write all the code. The working rules are in `AGENTS.md` and `AGENT-SAFETY.md`.

| ID | Requirement |
|---|---|
| AGENT-001 | A task or branch MUST NOT be closed before a human has approved it. Approval cannot override SEC-002, and a performance regression needs the specific approval in PERF-001. |
| AGENT-002 | Agents MUST NOT read or write outside the project folder before the user has approved that folder. They ask once for each folder. |
| AGENT-003 | Agents MUST NOT contact a service or device that they did not start themselves, before the user has approved it. This includes services on the same computer. |
| AGENT-004 | Agents MUST NOT do anything that even remotely resembles penetration testing. The single exception is when the user gives one IP address, a service, its port number and a very explicit reason (SAFE-000). |
| AGENT-005 | Limits on agents MUST be harder than written rules and the agent's own safety limits. They MUST be enforced by something that the agent cannot change. |
| AGENT-006 | The limits MUST work on a single computer. They MUST NOT require a virtual machine, a server farm or a paid service. |
| AGENT-007 | From midnight to 04:30 local time, agents MUST be skeptical of every request, and MUST deny actions that can have security consequences. If anything suggests that the user is past the Ballmer peak, or needs sleep or rest, they MUST deny all new suggestions, approvals and exceptions. The only exceptions are finding and fixing security issues, fixing severe breakage discovered in testing, and stopping something that is running. Such fixes MUST wait until morning to be approved, merged and published, except that a critical security issue in a published version MUST NOT be postponed if the user asks for the fix. The agent MUST confirm the issue and write that fix itself, without code from outside. |

## 7. Performance
| ID | Requirement |
|---|---|
| PERF-001 | A performance regression is a blocking bug. Work that makes the product slower or heavier MUST NOT be merged until it is fixed, or the user has approved that specific regression. The approval MUST give a valid reason, and be recorded in `DECISIONS.md` with the measurements. |
| PERF-002 | {{EXPECTED_SCALE_AND_RESPONSE_TIME}} |
| PERF-003 | Performance MUST be measured with a repeatable automated test, and compared with a recorded baseline. The baseline MUST NOT be loosened without the approval in PERF-001. |

## 8. Testing
| ID | Requirement |
|---|---|
| TEST-001 | Automated tests MUST NOT use real hardware or live external services. Use fakes or recorded responses. |
| TEST-002 | Where something real must be checked, the agent MUST give the user written steps and ask for the results. Results MUST NOT be assumed. |
| TEST-003 | Every test MUST be automated, unless it needs human interaction, real hardware or a live external service. |
| TEST-004 | All automated tests MUST pass before work is approved or merged. |
| TEST-005 | Automated tests MUST cover every implemented requirement, and every line and branch of the code. Each exclusion needs a reason and the user's approval. |
| TEST-006 | Tests MUST include cases that should fail, such as invalid input, refused access and broken dependencies. Such a test passes only when the expected failure happens for the expected reason. |
| TEST-007 | Automated tests MUST contact only fakes that the test itself started, not other services, including those on the same computer. |

## 9. Open decisions
These MUST NOT be guessed. When one is resolved, keep the row and refer to the decision.

| ID | Question | Status |
|---|---|---|
| TBD-001 | {{QUESTION}} | Open |
| TBD-002 | How are the limits on agents enforced outside the agent's control (AGENT-005)? | Open |
| TBD-003 | Which limits must network clients have, and how are they enforced (NET-001)? `OPTIONAL-RULES.md` has suggestions. | Open |

## 10. Versions of this document
- **Patch:** clarifications that do not change behaviour.
- **Minor:** new requirements or compatible additions.
- **Major:** incompatible changes in behaviour or architecture.
