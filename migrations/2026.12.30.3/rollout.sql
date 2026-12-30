-- ============================================================
-- Migracion 2026.12.30.3 - Tenaza-11: decimonovena especie, en el 1-1 con las otras cuatro por codigo
--
-- Maquina bilateral de dos pinzas modelada por codigo (mex-orbit-art,
-- tenaza-volumenes.py). Es un NPC. Entra en el 1-1 junto a los 20 Tabanos, los
-- 6 Erizos, los 4 Falces y los 3 Bastiones (el mapa esta en modo "solo especies
-- por codigo" desde la 2026.12.29.3).
--
-- Escalera por vida efectiva (casco + escudo) y TTK con el ION-1 (120 dps):
--   Tabano   4.200 -> 35 s
--   Erizo    4.800 -> 40 s
--   Falce    5.400 -> 45 s
--   Bastion  6.000 -> 50 s
--   Tenaza   6.600 -> 55 s   <- nuevo, el siguiente peldano
-- Mas casco que escudo (3900/2700): blindaje en modulos, no un campo como el
-- del Bastion. Creditos por punto de vida efectiva 0,35. Velocidad 220: entre
-- el Erizo y el Falce, una maquina pesada que si persigue. Dano 18, el mas alto
-- del mapa (las pinzas). NO agresivo, como los otros cuatro: el 1-1 es el mapa
-- de entrada. Pocos (3): es el mas duro del mapa.
--
-- Stats PROVISIONALES por escalera. Requiere reiniciar el game server y el
-- cliente con data/npcs/tenaza.json + assets/npcs/tenaza.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO npc_catalog
  (code, display_name, species, threat_tier, max_hp, max_shield, speed, damage, is_aggressive,
   respawn_seconds, aggro_radius, reward_experience, reward_honor, reward_credits, cargo_drop_min, cargo_drop_max) VALUES
  ('tenaza', 'Tenaza-11', 'tenaza', 'BASE', 3900, 2700, 220, 18, 0, 110, 550, 2850, 12, 2300, 140, 250);

INSERT INTO map_npc_spawn (map_id, npc_catalog_id, amount) VALUES
  ((SELECT id FROM map WHERE code='1-1'), (SELECT id FROM npc_catalog WHERE code='tenaza'), 3);

INSERT INTO schema_migration (version) VALUES ('2026.12.30.3');
