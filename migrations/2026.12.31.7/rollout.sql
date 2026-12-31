-- ============================================================
-- Migracion 2026.12.31.7 - Nimbo-03: segunda nave del catalogo, la primera hecha por codigo
--
-- La nave mas basica (mex-orbit-art, nimbo-volumenes.py). Entra con los MISMOS
-- numeros que la Phoenix (4000 de casco, 0 de escudo base, velocidad 320,
-- 1 laser, 1 generador, 1 extra, bodega 300): son PROVISIONALES, solo para
-- poder pilotarla; falta decidir su sitio frente a la Phoenix.
--
-- La migracion solo la mete en el catalogo. NO se la da a nadie: ponersela a
-- una cuenta es un cambio de datos de esa cuenta (ver README, "Probar una nave").
--
-- Requiere reiniciar el game server y el cliente con data/ships/nimbo.json +
-- assets/ships/nimbo.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO ship_catalog
  (code, display_name, tier, role, base_hp, base_shield, base_speed, laser_slots, generator_slots,
   heavy_gun_slots, extra_slots, cargo_capacity) VALUES
  ('nimbo', 'Nimbo-03', 'STARTER', NULL, 4000, 0, 320, 1, 1, 0, 1, 300);

INSERT INTO schema_migration (version) VALUES ('2026.12.31.7');
