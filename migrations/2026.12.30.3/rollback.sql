-- Rollback de 2026.12.30.3 - el catalogo vuelve a dieciocho especies, sin Tenaza-11.

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

DELETE s FROM map_npc_spawn s
JOIN npc_catalog n ON n.id = s.npc_catalog_id
WHERE n.code = 'tenaza';

DELETE FROM npc_catalog WHERE code = 'tenaza';

DELETE FROM schema_migration WHERE version = '2026.12.30.3';
