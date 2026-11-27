# Static review findings — Personal Finance

Source: code review of the original public application. These are review-derived defects or risks, not claims of a manual test execution. Fixes have been committed; verify using the linked regression cases and CI before closing.

| ID | Severity | Finding | Expected behavior | Remediation / evidence |
|---|---|---|---|---|
| BUG-001 | High | Local server ran in debug mode and remote launcher could expose financial data | Local-only application, debug disabled; remote access requires authentication and secure deployment | [Web fix](https://github.com/AbelRamirez-git/finanzas-personales/commit/23d0a82c766b8c369e29c82ec99afe659c71e788), [launcher disabled](https://github.com/AbelRamirez-git/finanzas-personales/commit/3f59eec71352c16bb84e4510025ac6caae751d96); manual verification pending |
| BUG-002 | High | Non-integer amounts could be truncated or parsed as partial values | Reject decimals, booleans and malformed input without persisting data | [Persistence fix](https://github.com/AbelRamirez-git/finanzas-personales/commit/d327d8f001b4073e7c326fd7a4f20b30451678b6), [parser fix](https://github.com/AbelRamirez-git/finanzas-personales/commit/7e1ded160b4a171575ad4b25886f02abef7859c3); FIN-006/007 |
| BUG-003 | High | Concurrent savings read-modify-write operations risked lost updates | Balance and history are updated atomically | [Transactional fix](https://github.com/AbelRamirez-git/finanzas-personales/commit/d327d8f001b4073e7c326fd7a4f20b30451678b6); FIN-014 |
| BUG-004 | Medium | Non-object JSON or incorrect texto type was not validated | Return HTTP 400 for invalid payload | [Web fix](https://github.com/AbelRamirez-git/finanzas-personales/commit/23d0a82c766b8c369e29c82ec99afe659c71e788); FIN-015 |

## Reproduction / verification guide

Run against isolated test data on the relevant revision. For each finding, compare expected versus observed behavior, attach logs and identify the environment. Do not expose the application publicly for testing. Record retest results separately.

Regression suite: [application tests](https://github.com/AbelRamirez-git/finanzas-personales/tree/main/tests).
