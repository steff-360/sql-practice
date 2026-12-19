-- Estrategias de indexacion y optimizacion de queries

-- Ver tamano de tablas e indices
SELECT schemaname, tablename,
  pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) AS size
FROM pg_tables WHERE schemaname = 'public'
ORDER BY pg_total_relation_size(schemaname||'.'||tablename) DESC;

-- Indice parcial: solo productos activos con stock bajo
CREATE INDEX idx_stock_bajo ON productos(stock) WHERE activo = TRUE AND stock < 10;

-- Indice compuesto para busquedas frecuentes
CREATE INDEX idx_pedidos_cliente_fecha ON pedidos(cliente_id, fecha DESC);

-- Indice de expresion: buscar por email en minuscula
CREATE INDEX idx_clientes_email_lower ON clientes(LOWER(email));

-- EXPLAIN ANALYZE para analizar un query
EXPLAIN ANALYZE
SELECT p.*, c.nombre FROM pedidos p
JOIN clientes c ON c.id = p.cliente_id
WHERE p.estado = 'pendiente' AND p.fecha > NOW() - INTERVAL '30 days';

-- Buscar queries lentos (requiere pg_stat_statements)
SELECT query, calls, mean_exec_time, total_exec_time
FROM pg_stat_statements ORDER BY mean_exec_time DESC LIMIT 10;
