-- ============================================================
-- Migracion 2026.12.30.5 - Triada-13: vigesimoprimera especie, en el 1-1 con las otras seis por codigo
--
-- Bicho de simetria triple (un ojo, tres brazos con dos canones cada uno),
-- modelado por codigo (mex-orbit-art, triada-volumenes.py). Es un NPC. Entra en
-- el 1-1 junto a los 20 Tabanos, 6 Erizos, 4 Falces, 3 Bastiones, 3 Tenazas y
-- 3 Abisales (el mapa esta en modo "solo especies por codigo" desde la
-- 2026.12.29.3).
--
-- Escalera por vida efectiva (casco + escudo) y TTK con el ION-1 (120 dps):
--   Tabano   4.200 -> 35 s
--   Erizo    4.800 -> 40 s
--   Falce    5.400 -> 45 s
--   Bastion  6.000 -> 50 s
--   Tenaza   6.600 -> 55 s
--   Abisal   7.200 -> 60 s
--   Triada   7.800 -> 65 s   <- nuevo, el siguiente peldano
-- Casi tanto escudo como casco (4300/3500): es carne, no blindaje, y lo que la
-- protege es el campo. Creditos por punto de vida efectiva 0,35. Velocidad 200:
-- no tiene motores a la vista, deriva. Dano 22, el mas alto del mapa (seis
-- canones). NO agresivo, como los otros seis: el 1-1 es el mapa de entrada.
-- Pocos (3): es el mas duro del mapa.
--
-- Stats PROVISIONALES por escalera. Requiere reiniciar el game server y el
-- cliente con data/npcs/triada.json + assets/npcs/triada.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO npc_catalog
  (code, display_name, species, threat_tier, max_hp, max_shield, speed, damage, is_aggressive,
   respawn_seconds, aggro_radius, reward_experience, reward_honor, reward_credits, cargo_drop_min, cargo_drop_max) VALUES
  ('triada', CONCAT('Tr', _utf8mb4 x'C3AD', 'ada-13'), 'triada', 'BASE', 4300, 3500, 200, 22, 0, 130, 550, 3350, 14, 2700, 160, 290);

INSERT INTO map_npc_spawn (map_id, npc_catalog_id, amount) VALUES
  ((SELECT id FROM map WHERE code='1-1'), (SELECT id FROM npc_catalog WHERE code='triada'), 3);

INSERT INTO schema_migration (version) VALUES ('2026.12.30.5');
