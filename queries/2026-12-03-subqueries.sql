-- Subqueries: escalares, en FROM, correlacionadas, EXISTS

-- Subquery escalar: precio promedio del catalogo
SELECT nombre, precio,
  ROUND(precio - (SELECT AVG(precio) FROM productos), 2) AS diferencia_vs_promedio
FROM productos ORDER BY diferencia_vs_promedio DESC;

-- Subquery en FROM (derivada)
SELECT dept_stats.*
FROM (
    SELECT depto_id, COUNT(*) AS empleados, AVG(salario) AS salario_promedio
    FROM empleados WHERE activo = TRUE
    GROUP BY depto_id
) AS dept_stats
WHERE salario_promedio > 3000000;

-- Subquery correlacionada: pedido mas reciente por cliente
SELECT c.nombre, (
    SELECT MAX(fecha) FROM pedidos p WHERE p.cliente_id = c.id
) AS ultimo_pedido
FROM clientes c;

-- EXISTS: clientes que hayan hecho al menos un pedido pagado
SELECT nombre FROM clientes c
WHERE EXISTS (
    SELECT 1 FROM pedidos p
    WHERE p.cliente_id = c.id AND p.estado = 'pagado'
);
