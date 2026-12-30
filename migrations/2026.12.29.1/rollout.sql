-- ============================================================
-- Migración 2026.12.29.1 — El Tábano-07 entra al catálogo de naves
--
-- Segunda nave de jugador. Entra para poder PILOTARLA y ver su malla en el
-- juego real (llamas, disparos, cámara): los números son PROVISIONALES, una
-- copia exacta de la Phoenix (4000 HP, 0 escudo, 320 de velocidad, 1 láser,
-- 1 generador, 1 extra, 100 de carga). El diseño de la nave —tier, rol,
-- slots— está por dictaminar; por eso va en LOW y sin rol.
--
-- Nadie la recibe por esta migración: solo existe en el catálogo. Darla a
-- una cuenta es un INSERT en player_ship (dato de la cuenta, no del esquema).
-- Requiere mex-orbit-client >= 4712033 (data/ships/tabano.json y su GLB):
-- un cliente sin esa ficha vería al piloto sin cuerpo.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO ship_catalog
  (code, display_name, tier, role, base_hp, base_shield, base_speed, laser_slots, generator_slots, heavy_gun_slots, extra_slots, cargo_capacity) VALUES
  ('tabano', 'Tábano-07', 'LOW', NULL, 4000, 0, 320, 1, 1, 0, 1, 100)
ON DUPLICATE KEY UPDATE display_name = VALUES(display_name);

INSERT INTO schema_migration (version) VALUES ('2026.12.29.1');
