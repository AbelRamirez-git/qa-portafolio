# Software QA Portfolio | Abel Ramirez Munar

Systems Engineering student transitioning from industrial quality analysis to software quality assurance. This repository connects requirements, risk-based test design, defect analysis and automated verification through a real personal project.

## Featured case study: Personal Finance

A local Python / Flask / SQLite application for recording income, expenses and savings. [Application source](https://github.com/AbelRamirez-git/finanzas-personales).

| Evidence | Deliverable |
|---|---|
| Test strategy | [Risk-based test plan](docs/finance-test-plan.md) |
| Functional test design | [20 test scenarios](test-cases/finance.md) |
| Defect analysis | [4 static-review findings and corrective commits](bug-reports/finance-review.md) |
| HTTP testing | [Endpoint verification guide](api-testing/README.md) |
| SQL testing | [Read-only validation queries](sql-testing/finance-checks.sql) |
| Automation | [Python regression and HTTP tests](https://github.com/AbelRamirez-git/finanzas-personales/tree/main/tests) |
| Verified automated execution | [15 passing tests — 2026-11-27](docs/automated-run-2026-11-27.md) |
| Continuous integration | [GitHub Actions runs](https://github.com/AbelRamirez-git/finanzas-personales/actions) |

## Status and evidence policy

The test plan and manual cases are designed; manual execution, screenshots and independent retesting are pending. Static code review is explicitly distinguished from observed test failures. Automated test source is published; check the actual CI results rather than assuming a pass.

The project uses synthetic data only. Documentation and code improvements were prepared with AI assistance; the next step is independent execution and explanation by the repository owner.

## Professional direction

Software QA (trainee / junior), SQL, HTTP testing and gradual automation with C#/.NET. Industrial quality experience informs the focus on traceability, acceptance criteria and reproducible evidence. This is a learning portfolio, not a claim of professional software QA experience.
