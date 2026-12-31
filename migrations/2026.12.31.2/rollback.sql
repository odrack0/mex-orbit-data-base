-- Rollback de 2026.12.31.2 - el catalogo vuelve a veintidos especies, sin Prisma-15.

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

DELETE s FROM map_npc_spawn s
JOIN npc_catalog n ON n.id = s.npc_catalog_id
WHERE n.code = 'prisma';

DELETE FROM npc_catalog WHERE code = 'prisma';

DELETE FROM schema_migration WHERE version = '2026.12.31.2';
