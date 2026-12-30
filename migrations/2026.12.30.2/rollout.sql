-- ============================================================
-- Migracion 2026.12.30.2 - Bastion-10: decimoctava especie, en el 1-1 con las otras tres por codigo
--
-- Maquina radial modelada por codigo (mex-orbit-art, bastion-volumenes.py).
-- Es un NPC. Entra en el 1-1 junto a los 20 Tabanos, los 6 Erizos y los 4 Falces
-- (el mapa esta en modo "solo especies por codigo" desde la 2026.12.29.3).
--
-- Escalera por vida efectiva (casco + escudo) y TTK con el ION-1 (120 dps):
--   Tabano   4.200 -> 35 s
--   Erizo    4.800 -> 40 s
--   Falce    5.400 -> 45 s
--   Bastion  6.000 -> 50 s   <- nuevo, el siguiente peldano
-- Casi tanto escudo como casco (3200/2800): es una maquina blindada, no un
-- bicho. Creditos por punto de vida efectiva 0,35. Velocidad 140: el mas lento
-- del mapa, una torre que camina. Dano 16. NO agresivo, como los otros tres:
-- el 1-1 es el mapa de entrada. Pocos (3): es el mas duro del mapa.
--
-- Stats PROVISIONALES por escalera. Requiere reiniciar el game server y el
-- cliente con data/npcs/bastion.json + assets/npcs/bastion.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO npc_catalog
  (code, display_name, species, threat_tier, max_hp, max_shield, speed, damage, is_aggressive,
   respawn_seconds, aggro_radius, reward_experience, reward_honor, reward_credits, cargo_drop_min, cargo_drop_max) VALUES
  ('bastion', CONCAT('Basti', _utf8mb4 x'C3B3', 'n-10'), 'bastion', 'BASE', 3200, 2800, 140, 16, 0, 100, 550, 2600, 11, 2100, 130, 230);

INSERT INTO map_npc_spawn (map_id, npc_catalog_id, amount) VALUES
  ((SELECT id FROM map WHERE code='1-1'), (SELECT id FROM npc_catalog WHERE code='bastion'), 3);

INSERT INTO schema_migration (version) VALUES ('2026.12.30.2');
