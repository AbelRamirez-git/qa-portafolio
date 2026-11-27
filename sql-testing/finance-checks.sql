-- Read-only verification queries for a synthetic test database.
-- Run after creating the schema and recording controlled test data.
SELECT tipo, COUNT(*) AS records, COALESCE(SUM(valor), 0) AS total
FROM movimientos GROUP BY tipo;

SELECT COALESCE(SUM(CASE WHEN tipo = 'ingreso' THEN valor
                         WHEN tipo = 'gasto' THEN -valor ELSE 0 END), 0) AS balance
FROM movimientos;

-- Expect zero rows.
SELECT id, tipo, valor FROM movimientos
WHERE tipo NOT IN ('ingreso', 'gasto') OR valor <= 0 OR typeof(valor) <> 'integer';

-- Latest recorded savings should match the configured savings (when history exists).
SELECT c.valor AS configured_savings, h.ahorro_resultante AS latest_recorded
FROM configuracion AS c
LEFT JOIN ahorro_historial AS h ON h.id = (SELECT MAX(id) FROM ahorro_historial)
WHERE c.clave = 'ahorro_actual';

PRAGMA integrity_check;
