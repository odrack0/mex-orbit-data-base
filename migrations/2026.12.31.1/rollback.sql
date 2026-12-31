-- Rollback de 2026.12.31.1 - el catalogo vuelve a veintiuna especies, sin Anemona-14.

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

DELETE s FROM map_npc_spawn s
JOIN npc_catalog n ON n.id = s.npc_catalog_id
WHERE n.code = 'anemona';

DELETE FROM npc_catalog WHERE code = 'anemona';

DELETE FROM schema_migration WHERE version = '2026.12.31.1';
