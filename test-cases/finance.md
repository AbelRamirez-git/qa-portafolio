# Functional test catalog — Personal Finance

All scenarios below are **designed, not manually executed**. The expected results are acceptance criteria; they are not claimed observations. Run each case against a fresh synthetic database unless otherwise stated.

| ID | Priority | Steps / input | Expected result | Method |
|---|---|---|---|---|
| FIN-001 | High | Submit `ingreso 1000000 salario` | Income increases by 1,000,000 COP | UI / automated |
| FIN-002 | High | Submit `gasto 25000 comida` | Expenses increase by 25,000 COP | UI / automated |
| FIN-003 | High | Execute FIN-001 and FIN-002; query saldo | Balance = 975,000 COP | UI / automated |
| FIN-004 | High | Submit `gasto 0 comida` | Rejected; no new record | UI / automated |
| FIN-005 | High | Submit `gasto -1 comida` | Rejected; no new record | UI |
| FIN-006 | High | Submit `gasto 12.5 comida` | Rejected; no new record | UI / automated |
| FIN-007 | High | Submit `ingreso 100abc` | Rejected; no new record | UI / automated |
| FIN-008 | Medium | Submit `gaste 10000 en transporte` | Expense category transporte; amount 10,000 | UI |
| FIN-009 | High | Record income 1,000,000; `ahorrar 300000` | Savings = 300,000; balance remains 1,000,000 | UI / automated |
| FIN-010 | High | `establecer ahorro 500000` | Savings = 500,000 | UI / automated |
| FIN-011 | High | Set savings 500,000; `retirar ahorro 125000` | Savings = 375,000 | UI / automated |
| FIN-012 | High | Set savings 50,000; withdraw 60,000 | Rejected; savings remains 50,000 | UI / automated |
| FIN-013 | High | Set savings 100; set savings to zero | Savings = 0 | UI / automated |
| FIN-014 | High | Execute 20 parallel savings deposits of 100 | Savings = 2,000; 20 history records | Automated |
| FIN-015 | High | POST /comando with JSON array or numeric texto | HTTP 400, no write | HTTP / automated |
| FIN-016 | Medium | POST /comando with empty texto | HTTP 400 | HTTP / automated |
| FIN-017 | Medium | GET / with empty database | HTTP 200 and no crash | HTTP / automated |
| FIN-018 | High | Export synthetic income and savings to XLSX | Two sheets; expected amounts persisted | Automated |
| FIN-019 | Medium | Enter unknown command | Help/error response; no write | UI |
| FIN-020 | Medium | Enter `saldo` with empty database | Balance = 0 | UI |

## Execution log

| Case ID | Commit | Environment | Observed result | Verdict | Evidence |
|---|---|---|---|---|---|
| — | — | — | Not executed manually | Not run | — |

Automation source: [tests](https://github.com/AbelRamirez-git/finanzas-personales/tree/main/tests). CI status: [Actions](https://github.com/AbelRamirez-git/finanzas-personales/actions).
