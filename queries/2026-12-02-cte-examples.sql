-- CTEs (Common Table Expressions): legibilidad y reutilizacion

-- CTE simple: clientes con alto valor
WITH clientes_vip AS (
    SELECT cliente_id, SUM(total) AS valor_total
    FROM pedidos WHERE estado = 'pagado'
    GROUP BY cliente_id HAVING SUM(total) > 1000000
)
SELECT c.nombre, v.valor_total
FROM clientes_vip v
JOIN clientes c ON c.id = v.cliente_id
ORDER BY v.valor_total DESC;

-- CTE recursiva: jerarquia de empleados (arbol de reportes)
WITH RECURSIVE jerarquia AS (
    SELECT id, nombre, jefe_id, 0 AS nivel, nombre AS ruta
    FROM empleados WHERE jefe_id IS NULL
    UNION ALL
    SELECT e.id, e.nombre, e.jefe_id, h.nivel + 1, h.ruta || ' > ' || e.nombre
    FROM empleados e
    JOIN jerarquia h ON h.id = e.jefe_id
)
SELECT nivel, nombre, ruta FROM jerarquia ORDER BY ruta;

-- Multiples CTEs encadenados
WITH ventas_mes AS (
    SELECT DATE_TRUNC('month', fecha) AS mes, SUM(total) AS total
    FROM pedidos WHERE estado = 'pagado' GROUP BY 1
),
promedio AS (SELECT AVG(total) AS prom FROM ventas_mes)
SELECT mes, total, ROUND(total / prom * 100, 1) AS pct_vs_promedio
FROM ventas_mes, promedio ORDER BY mes;
