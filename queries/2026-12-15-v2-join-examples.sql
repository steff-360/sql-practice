-- Ejemplos de JOINs: INNER, LEFT, RIGHT, FULL, CROSS
-- Basado en el schema de pedidos y productos

-- INNER JOIN: solo pedidos con items
SELECT p.id, c.nombre AS cliente, pi.cantidad, pr.nombre AS producto
FROM pedidos p
INNER JOIN clientes c    ON c.id = p.cliente_id
INNER JOIN pedido_items pi ON pi.pedido_id = p.id
INNER JOIN productos pr   ON pr.id = pi.producto_id;

-- LEFT JOIN: todos los clientes, con o sin pedidos
SELECT c.nombre, COUNT(p.id) AS total_pedidos
FROM clientes c
LEFT JOIN pedidos p ON p.cliente_id = c.id
GROUP BY c.id, c.nombre
ORDER BY total_pedidos DESC;

-- SELF JOIN: empleado y su jefe directo
SELECT e.nombre AS empleado, j.nombre AS jefe
FROM empleados e
LEFT JOIN empleados j ON j.id = e.jefe_id;

-- Encontrar productos nunca pedidos
SELECT pr.nombre FROM productos pr
LEFT JOIN pedido_items pi ON pi.producto_id = pr.id
WHERE pi.id IS NULL;
