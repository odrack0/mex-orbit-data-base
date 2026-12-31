-- Rollback de 2026.12.31.7 - el catalogo de naves vuelve a tener solo la Phoenix.
-- Quien llevara la Nimbo vuelve a su otra nave (la mas antigua que tenga).

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

UPDATE player_ship ps
JOIN (SELECT p.account_id, MIN(p.id) AS id
      FROM player_ship p JOIN ship_catalog c ON c.id = p.ship_catalog_id
      WHERE c.code <> 'nimbo' GROUP BY p.account_id) otra ON otra.id = ps.id
JOIN player_ship n ON n.account_id = ps.account_id AND n.is_active = 1
JOIN ship_catalog nc ON nc.id = n.ship_catalog_id AND nc.code = 'nimbo'
SET ps.is_active = 1;

DELETE ps FROM player_ship ps
JOIN ship_catalog c ON c.id = ps.ship_catalog_id
WHERE c.code = 'nimbo';

DELETE FROM ship_catalog WHERE code = 'nimbo';

DELETE FROM schema_migration WHERE version = '2026.12.31.7';
