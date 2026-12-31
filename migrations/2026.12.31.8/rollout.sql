-- ============================================================
-- Migracion 2026.12.31.8 - Manta-04: una nave, tres disenos (base, fuego, polar)
--
-- La segunda nave por codigo (mex-orbit-art, manta-volumenes.py). Es UNA geometria
-- con tres pinturas, y hoy el juego no tiene sistema de disenos: cada diseno entra
-- como una NAVE del catalogo (manta, manta_fuego, manta_polar). Es PROVISIONAL, solo
-- para poder pilotarlas; como se elige el diseno esta por decidir.
--
-- Las tres con los MISMOS numeros que la Phoenix y la Nimbo (4000 de casco, 0 de
-- escudo base, velocidad 320, 1 laser, 1 generador, 1 extra, bodega 300): tambien
-- provisionales.
--
-- La migracion solo las mete en el catalogo. NO se las da a nadie (ver README,
-- "Probar una nave en dev").
--
-- Requiere reiniciar el game server y el cliente con data/ships/manta*.json +
-- assets/ships/manta*.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO ship_catalog
  (code, display_name, tier, role, base_hp, base_shield, base_speed, laser_slots, generator_slots,
   heavy_gun_slots, extra_slots, cargo_capacity) VALUES
  ('manta',       'Manta-04',    'STARTER', NULL, 4000, 0, 320, 1, 1, 0, 1, 300),
  ('manta_fuego', 'Manta Fuego', 'STARTER', NULL, 4000, 0, 320, 1, 1, 0, 1, 300),
  ('manta_polar', 'Manta Polar', 'STARTER', NULL, 4000, 0, 320, 1, 1, 0, 1, 300);

INSERT INTO schema_migration (version) VALUES ('2026.12.31.8');
