-- Rollback de 2026.12.29.3 — vuelve la serie ACI al 1-1 con sus cantidades.

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO map_npc_spawn (map_id, npc_catalog_id, amount)
SELECT m.id, n.id, x.amount
FROM (SELECT 'aci-01' code, 6 amount UNION ALL SELECT 'aci-02', 5 UNION ALL SELECT 'aci-03', 4
      UNION ALL SELECT 'aci-04', 4 UNION ALL SELECT 'aci-05', 3) x
JOIN npc_catalog n ON n.code = x.code
JOIN map m ON m.code = '1-1';

DELETE FROM schema_migration WHERE version = '2026.12.29.3';
