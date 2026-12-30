-- ============================================================
-- Rollback 2026.12.29.1 — El Tábano-07 sale del catálogo de naves
--
-- Quien lo tuviera activo vuelve a su Phoenix (que nadie pierde: la
-- migración no la tocó) y deja de poseerlo. Sin esto la clave foránea de
-- player_ship impediría borrar la fila del catálogo.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

UPDATE player_ship ps
JOIN ship_catalog c ON c.id = ps.ship_catalog_id AND c.code = 'phoenix'
SET ps.is_active = 1
WHERE ps.account_id IN (
  SELECT account_id FROM (
    SELECT t.account_id FROM player_ship t
    JOIN ship_catalog tc ON tc.id = t.ship_catalog_id AND tc.code = 'tabano'
    WHERE t.is_active = 1) x);

DELETE ps FROM player_ship ps
JOIN ship_catalog c ON c.id = ps.ship_catalog_id
WHERE c.code = 'tabano';

DELETE FROM ship_catalog WHERE code = 'tabano';

DELETE FROM schema_migration WHERE version = '2026.12.29.1';
