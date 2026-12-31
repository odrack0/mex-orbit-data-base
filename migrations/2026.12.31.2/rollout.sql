-- ============================================================
-- Migracion 2026.12.31.2 - Prisma-15: vigesimotercera especie, en el 1-1 con las otras ocho por codigo
--
-- Bicho mineral (racimo de cristales, nucleo con rayo, tres satelites),
-- modelado por codigo (mex-orbit-art, prisma-volumenes.py). Es un NPC. Entra en
-- el 1-1 junto a los 20 Tabanos, 6 Erizos, 4 Falces, 3 Bastiones, 3 Tenazas,
-- 3 Abisales, 3 Triadas y 3 Anemonas (el mapa esta en modo "solo especies por
-- codigo" desde la 2026.12.29.3).
--
-- Escalera por vida efectiva (casco + escudo) y TTK con el ION-1 (120 dps):
--   Tabano   4.200 -> 35 s
--   Erizo    4.800 -> 40 s
--   Falce    5.400 -> 45 s
--   Bastion  6.000 -> 50 s
--   Tenaza   6.600 -> 55 s
--   Abisal   7.200 -> 60 s
--   Triada   7.800 -> 65 s
--   Anemona  8.400 -> 70 s
--   Prisma   9.000 -> 75 s   <- nuevo, el siguiente peldano
-- Mas escudo que casco (4000/5000), el unico del mapa: el cristal se rompe,
-- lo que aguanta es el campo del nucleo. Creditos por punto de vida efectiva
-- 0,35. Velocidad 190. Dano 26, el mas alto del mapa. NO agresivo, como los
-- otros ocho: el 1-1 es el mapa de entrada. Pocos (3): es el mas duro.
--
-- Stats PROVISIONALES por escalera. Requiere reiniciar el game server y el
-- cliente con data/npcs/prisma.json + assets/npcs/prisma.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO npc_catalog
  (code, display_name, species, threat_tier, max_hp, max_shield, speed, damage, is_aggressive,
   respawn_seconds, aggro_radius, reward_experience, reward_honor, reward_credits, cargo_drop_min, cargo_drop_max) VALUES
  ('prisma', 'Prisma-15', 'prisma', 'BASE', 4000, 5000, 190, 26, 0, 150, 550, 3850, 16, 3150, 180, 330);

INSERT INTO map_npc_spawn (map_id, npc_catalog_id, amount) VALUES
  ((SELECT id FROM map WHERE code='1-1'), (SELECT id FROM npc_catalog WHERE code='prisma'), 3);

INSERT INTO schema_migration (version) VALUES ('2026.12.31.2');
