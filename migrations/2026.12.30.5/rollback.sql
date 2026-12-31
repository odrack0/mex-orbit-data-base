-- Rollback de 2026.12.30.5 - el catalogo vuelve a veinte especies, sin Triada-13.

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

DELETE s FROM map_npc_spawn s
JOIN npc_catalog n ON n.id = s.npc_catalog_id
WHERE n.code = 'triada';

DELETE FROM npc_catalog WHERE code = 'triada';

DELETE FROM schema_migration WHERE version = '2026.12.30.5';
