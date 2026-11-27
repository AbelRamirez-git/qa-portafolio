# HTTP testing — Personal Finance

The local Flask application exposes GET / and POST /comando. This is an HTTP interface, not a full REST CRUD API.

## Run

Start the application locally with synthetic data. Send POST requests to http://127.0.0.1:5000/comando with Content-Type: application/json.

| JSON body | Expected HTTP status | Expected behavior |
|---|---|---|
| {"texto":"ingreso 50000 salario"} | 200 | Records income in synthetic database |
| {"texto":"saldo"} | 200 | Returns balance response |
| {"texto":""} | 400 | Rejects empty input |
| {"texto":123} | 400 | Rejects wrong data type |
| [] | 400 | Rejects non-object body |

Automated coverage: [Flask test client](https://github.com/AbelRamirez-git/finanzas-personales/blob/main/tests/test_http.py).

Manual Postman execution and screenshots are pending. Do not test against an exposed service or use personal data.
