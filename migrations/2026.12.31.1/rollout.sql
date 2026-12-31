-- ============================================================
-- Migracion 2026.12.31.1 - Anemona-14: vigesimosegunda especie, en el 1-1 con las otras siete por codigo
--
-- Bicho organico radial (cupula con roseta, ocho bulbos de luz, cuatro
-- tentaculos), modelado por codigo (mex-orbit-art, anemona-volumenes.py). Es un
-- NPC. Entra en el 1-1 junto a los 20 Tabanos, 6 Erizos, 4 Falces, 3 Bastiones,
-- 3 Tenazas, 3 Abisales y 3 Triadas (el mapa esta en modo "solo especies por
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
--   Anemona  8.400 -> 70 s   <- nuevo, el siguiente peldano
-- Casi tanto escudo como casco (4400/4000): es membrana, lo que la protege es
-- el campo. Creditos por punto de vida efectiva 0,35. Velocidad 180, la mas
-- lenta del mapa: flota. Dano 24, el mas alto del mapa. NO agresiva, como las
-- otras siete: el 1-1 es el mapa de entrada. Pocas (3): es la mas dura.
--
-- Stats PROVISIONALES por escalera. Requiere reiniciar el game server y el
-- cliente con data/npcs/anemona.json + assets/npcs/anemona.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO npc_catalog
  (code, display_name, species, threat_tier, max_hp, max_shield, speed, damage, is_aggressive,
   respawn_seconds, aggro_radius, reward_experience, reward_honor, reward_credits, cargo_drop_min, cargo_drop_max) VALUES
  ('anemona', CONCAT('An', _utf8mb4 x'C3A9', 'mona-14'), 'anemona', 'BASE', 4400, 4000, 180, 24, 0, 140, 550, 3600, 15, 2900, 170, 310);

INSERT INTO map_npc_spawn (map_id, npc_catalog_id, amount) VALUES
  ((SELECT id FROM map WHERE code='1-1'), (SELECT id FROM npc_catalog WHERE code='anemona'), 3);

INSERT INTO schema_migration (version) VALUES ('2026.12.31.1');
