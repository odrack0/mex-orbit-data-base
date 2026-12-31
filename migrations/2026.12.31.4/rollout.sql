-- ============================================================
-- Migracion 2026.12.31.4 - Egida-17: vigesimoquinta especie, en el 1-1 con las otras diez por codigo
--
-- Maquina bilateral (escudo en media luna a proa, reactor de cupula ambar,
-- dos brazos con propulsor), modelada por codigo (mex-orbit-art,
-- egida-volumenes.py). Es un NPC. Entra en el 1-1 junto a los 20 Tabanos,
-- 6 Erizos, 4 Falces, 3 Bastiones, 3 Tenazas, 3 Abisales, 3 Triadas,
-- 3 Anemonas, 3 Prismas y 3 Geodas (el mapa esta en modo "solo especies por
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
--   Prisma   9.000 -> 75 s
--   Geoda    9.600 -> 80 s
--   Egida   10.200 -> 85 s   <- nuevo, el siguiente peldano
-- Mas escudo que casco (4600/5600): es lo que su nombre dice. Creditos por
-- punto de vida efectiva 0,35. Velocidad 200. Dano 30, el mas alto del mapa.
-- NO agresivo, como los otros diez: el 1-1 es el mapa de entrada. Pocos (3):
-- es el mas duro.
--
-- Stats PROVISIONALES por escalera. Requiere reiniciar el game server y el
-- cliente con data/npcs/egida.json + assets/npcs/egida.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO npc_catalog
  (code, display_name, species, threat_tier, max_hp, max_shield, speed, damage, is_aggressive,
   respawn_seconds, aggro_radius, reward_experience, reward_honor, reward_credits, cargo_drop_min, cargo_drop_max) VALUES
  ('egida', CONCAT(_utf8mb4 x'C389', 'gida-17'), 'egida', 'BASE', 4600, 5600, 200, 30, 0, 170, 550, 4350, 18, 3570, 200, 370);

INSERT INTO map_npc_spawn (map_id, npc_catalog_id, amount) VALUES
  ((SELECT id FROM map WHERE code='1-1'), (SELECT id FROM npc_catalog WHERE code='egida'), 3);

INSERT INTO schema_migration (version) VALUES ('2026.12.31.4');
