-- ============================================================
-- Migracion 2026.12.30.1 - Falce-09: decimoseptima especie, en el 1-1 con el Tabano y el Erizo
--
-- Criatura bilateral modelada por codigo (mex-orbit-art, falce-volumenes.py).
-- Es un NPC. Entra en el 1-1 junto a los 20 Tabanos y los 6 Erizos (el mapa esta
-- en modo "solo especies por codigo" desde la 2026.12.29.3).
--
-- Escalera por vida efectiva (casco + escudo) y TTK con el ION-1 (120 dps):
--   Tabano   4.200 -> 35 s
--   Erizo    4.800 -> 40 s
--   Falce    5.400 -> 45 s   <- nuevo, el siguiente peldano
-- Mas casco que escudo (3800/1600): es un bicho, no una maquina. Creditos por
-- punto de vida efectiva 0,35. Velocidad 260: entre el Erizo lento (180) y el
-- Tabano (300). Dano 14. NO agresivo, como los otros dos: el 1-1 es el mapa de
-- entrada. Pocos (4): es el mas duro del mapa.
--
-- Stats PROVISIONALES por escalera. Requiere reiniciar el game server y el
-- cliente con data/npcs/falce.json + assets/npcs/falce.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO npc_catalog
  (code, display_name, species, threat_tier, max_hp, max_shield, speed, damage, is_aggressive,
   respawn_seconds, aggro_radius, reward_experience, reward_honor, reward_credits, cargo_drop_min, cargo_drop_max) VALUES
  ('falce', 'Falce-09', 'falce', 'BASE', 3800, 1600, 260, 14, 0, 90, 550, 2350, 10, 1900, 120, 210);

INSERT INTO map_npc_spawn (map_id, npc_catalog_id, amount) VALUES
  ((SELECT id FROM map WHERE code='1-1'), (SELECT id FROM npc_catalog WHERE code='falce'), 4);

INSERT INTO schema_migration (version) VALUES ('2026.12.30.1');
