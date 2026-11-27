# Test plan — Personal Finance App

**Scope:** local Flask/SQLite application: [source repository](https://github.com/AbelRamirez-git/finanzas-personales).  
**Method:** risk-based functional, regression and exploratory testing.  
**Status:** designed; manual execution and evidence collection pending. Automated tests are maintained in the application repository. No production or personal data is used.

## Objectives and acceptance criteria

- Financial calculations match the documented business rules.
- Invalid input never creates or modifies a financial record.
- Savings remain independent of the income-minus-expense balance.
- Database writes are consistent under concurrent savings requests.
- HTTP requests with invalid payloads receive controlled responses.
- Exported spreadsheets contain the expected synthetic records.

## Environment and test data

Python 3.12, dependencies from requirements.txt, SQLite temporary database, Flask test client. Manual browser testing: record OS, Python/browser version, commit SHA and date at execution time. Use fictional income of COP 1,000,000, expense of COP 25,000 and savings of COP 300,000. Never publish personal financial records.

## Entry / exit criteria

Entry: clean environment, dependencies installed, database initialized, known commit recorded. Exit: critical cases pass, open defects have severity and reproduction steps, failed tests are linked to issues, and test evidence is attached. Any uncovered critical security or integrity risk blocks release.

## Evidence and reporting

Record ID, commit, date, environment, observed result, verdict (Pass/Fail/Blocked), screenshot or log, and linked issue. Do not mark a case Pass without execution. See [case catalog](../test-cases/finance.md), [review findings](../bug-reports/finance-review.md) and [automated tests](https://github.com/AbelRamirez-git/finanzas-personales/tree/main/tests).
