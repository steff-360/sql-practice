-- Window Functions: RANK, ROW_NUMBER, LAG, LEAD, SUM acumulado

-- Ranking de productos por ventas totales
SELECT
    pr.nombre,
    SUM(pi.cantidad) AS unidades_vendidas,
    RANK() OVER (ORDER BY SUM(pi.cantidad) DESC) AS ranking
FROM productos pr
JOIN pedido_items pi ON pi.producto_id = pr.id
GROUP BY pr.id, pr.nombre;

-- Comparar ventas de cada mes con el mes anterior (LAG)
SELECT
    DATE_TRUNC('month', fecha) AS mes,
    SUM(total) AS ventas,
    LAG(SUM(total)) OVER (ORDER BY DATE_TRUNC('month', fecha)) AS mes_anterior,
    SUM(total) - LAG(SUM(total)) OVER (ORDER BY DATE_TRUNC('month', fecha)) AS diferencia
FROM pedidos
WHERE estado = 'pagado'
GROUP BY DATE_TRUNC('month', fecha)
ORDER BY mes;

-- Acumulado de ventas (running total)
SELECT
    fecha::date,
    total,
    SUM(total) OVER (ORDER BY fecha) AS acumulado
FROM pedidos
WHERE estado = 'pagado'
ORDER BY fecha;
