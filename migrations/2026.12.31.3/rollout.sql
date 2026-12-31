-- ============================================================
-- Migracion 2026.12.31.3 - Geoda-16: vigesimocuarta especie, en el 1-1 con las otras nueve por codigo
--
-- Bicho mineral (cascara de roca abierta, cavidad con nucleo, placas en
-- remolino, corona de agujas de cristal), modelado por codigo (mex-orbit-art,
-- geoda-volumenes.py). Es un NPC. Entra en el 1-1 junto a los 20 Tabanos,
-- 6 Erizos, 4 Falces, 3 Bastiones, 3 Tenazas, 3 Abisales, 3 Triadas,
-- 3 Anemonas y 3 Prismas (el mapa esta en modo "solo especies por codigo"
-- desde la 2026.12.29.3).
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
--   Prisma   9.000 -> 75 s
--   Geoda    9.600 -> 80 s   <- nuevo, el siguiente peldano
-- Mas casco que escudo (5600/4000): al reves que el Prisma, aqui aguanta la
-- cascara de roca. Creditos por punto de vida efectiva 0,35. Velocidad 170,
-- la mas lenta de los dos minerales. Dano 28, el mas alto del mapa. NO
-- agresivo, como los otros nueve: el 1-1 es el mapa de entrada. Pocos (3): es
-- el mas duro.
--
-- Stats PROVISIONALES por escalera. Requiere reiniciar el game server y el
-- cliente con data/npcs/geoda.json + assets/npcs/geoda.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO npc_catalog
  (code, display_name, species, threat_tier, max_hp, max_shield, speed, damage, is_aggressive,
   respawn_seconds, aggro_radius, reward_experience, reward_honor, reward_credits, cargo_drop_min, cargo_drop_max) VALUES
  ('geoda', 'Geoda-16', 'geoda', 'BASE', 5600, 4000, 170, 28, 0, 160, 550, 4100, 17, 3360, 190, 350);

INSERT INTO map_npc_spawn (map_id, npc_catalog_id, amount) VALUES
  ((SELECT id FROM map WHERE code='1-1'), (SELECT id FROM npc_catalog WHERE code='geoda'), 3);

INSERT INTO schema_migration (version) VALUES ('2026.12.31.3');
