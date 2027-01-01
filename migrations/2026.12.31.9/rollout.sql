-- ============================================================
-- Migracion 2026.12.31.9 - Ascua: una nave, tres disenos (base, fuego, polar)
--
-- La tercera nave por codigo (mex-orbit-art, ascua-volumenes.py). Como la Manta
-- (2026.12.31.8): UNA geometria con tres pinturas, y cada diseno entra como una
-- NAVE del catalogo (ascua, ascua_fuego, ascua_polar) porque el juego no tiene
-- sistema de disenos. PROVISIONAL.
--
-- Las tres con los MISMOS numeros que la Phoenix (4000 de casco, 0 de escudo
-- base, velocidad 320, 1 laser, 1 generador, 1 extra, bodega 300): tambien
-- provisionales.
--
-- La migracion solo las mete en el catalogo. NO se las da a nadie (ver README,
-- "Probar una nave en dev").
--
-- Requiere reiniciar el game server y el cliente con data/ships/ascua*.json +
-- assets/ships/ascua*.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO ship_catalog
  (code, display_name, tier, role, base_hp, base_shield, base_speed, laser_slots, generator_slots,
   heavy_gun_slots, extra_slots, cargo_capacity) VALUES
  ('ascua',       'Ascua',       'STARTER', NULL, 4000, 0, 320, 1, 1, 0, 1, 300),
  ('ascua_fuego', 'Ascua Fuego', 'STARTER', NULL, 4000, 0, 320, 1, 1, 0, 1, 300),
  ('ascua_polar', 'Ascua Polar', 'STARTER', NULL, 4000, 0, 320, 1, 1, 0, 1, 300);

INSERT INTO schema_migration (version) VALUES ('2026.12.31.9');
