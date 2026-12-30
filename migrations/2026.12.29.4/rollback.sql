-- Rollback de 2026.12.29.4 - los Tabanos del 1-1 vuelven a 3 y a velocidad 360.

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

UPDATE map_npc_spawn s
JOIN npc_catalog n ON n.id = s.npc_catalog_id
JOIN map m ON m.id = s.map_id
SET s.amount = 3
WHERE m.code = '1-1' AND n.code = 'tabano';

UPDATE npc_catalog SET speed = 360 WHERE code = 'tabano';

DELETE FROM schema_migration WHERE version = '2026.12.29.4';