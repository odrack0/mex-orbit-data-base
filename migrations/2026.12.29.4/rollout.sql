-- ============================================================
-- Migracion 2026.12.29.4 - 20 Tabanos en el 1-1 (temporal) y velocidad 300
--
-- Con la serie ACI fuera del reparto (2026.12.29.3) quedaban 3 Tabanos en
-- todo el mapa: casi vacio. Suben a 20 mientras se afina la especie (antes
-- de la 2026.12.29.3 el 1-1 tenia 22 bichos).
--
-- Y la velocidad baja de 360 a 300. Medido con el autotest: a 360 la Phoenix
-- (320) no alcanza a un Tabano que deambula ("la caza no logro ponerse a tiro
-- en 45 s"); con 3 en el mapa pasaba solo porque uno nacia junto a la salida.
-- 300 lo deja como el segundo mas rapido del catalogo que la nave inicial
-- todavia puede cazar.
--
-- Requiere reiniciar el game server (carga catalogo y reparto al arrancar).
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

UPDATE map_npc_spawn s
JOIN npc_catalog n ON n.id = s.npc_catalog_id
JOIN map m ON m.id = s.map_id
SET s.amount = 20
WHERE m.code = '1-1' AND n.code = 'tabano';

UPDATE npc_catalog SET speed = 300 WHERE code = 'tabano';

INSERT INTO schema_migration (version) VALUES ('2026.12.29.4');