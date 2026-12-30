-- ============================================================
-- Migracion 2026.12.29.5 - Erizo-08: decimosexta especie, en el 1-1 con el Tabano
--
-- Criatura organica radial modelada por codigo (mex-orbit-art, erizo-volumenes.py).
-- Es un NPC. Entra en el 1-1 junto a los 20 Tabanos (el mapa esta en modo
-- "solo especies por codigo" desde la 2026.12.29.3).
--
-- Escalera por vida efectiva (casco + escudo) y TTK con el ION-1 (120 dps):
--   Tabano   4.200 -> 35 s
--   Erizo    4.800 -> 40 s   <- nuevo, el siguiente peldano
-- Mas casco que escudo (3600/1200): es un bicho, no una maquina. Creditos por
-- punto de vida efectiva 0,35. Velocidad 180: deriva despacio, es la presa
-- lenta y dura frente al Tabano rapido (300). Dano 12. Carronero.
--
-- Stats PROVISIONALES por escalera. Requiere reiniciar el game server y el
-- cliente con data/npcs/erizo.json + assets/npcs/erizo.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO npc_catalog
  (code, display_name, species, threat_tier, max_hp, max_shield, speed, damage, is_aggressive,
   respawn_seconds, aggro_radius, reward_experience, reward_honor, reward_credits, cargo_drop_min, cargo_drop_max) VALUES
  ('erizo', 'Erizo-08', 'erizo', 'BASE', 3600, 1200, 180, 12, 0, 80, 550, 2100, 9, 1700, 110, 190);

INSERT INTO map_npc_spawn (map_id, npc_catalog_id, amount) VALUES
  ((SELECT id FROM map WHERE code='1-1'), (SELECT id FROM npc_catalog WHERE code='erizo'), 6);

INSERT INTO schema_migration (version) VALUES ('2026.12.29.5');
