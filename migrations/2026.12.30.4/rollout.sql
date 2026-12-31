-- ============================================================
-- Migracion 2026.12.30.4 - Abisal-12: vigesima especie, en el 1-1 con las otras cinco por codigo
--
-- Bicho de quitina dentro de una coraza, modelado por codigo (mex-orbit-art,
-- abisal-volumenes.py). Es un NPC. Entra en el 1-1 junto a los 20 Tabanos, los
-- 6 Erizos, los 4 Falces, los 3 Bastiones y los 3 Tenazas (el mapa esta en modo
-- "solo especies por codigo" desde la 2026.12.29.3).
--
-- Escalera por vida efectiva (casco + escudo) y TTK con el ION-1 (120 dps):
--   Tabano   4.200 -> 35 s
--   Erizo    4.800 -> 40 s
--   Falce    5.400 -> 45 s
--   Bastion  6.000 -> 50 s
--   Tenaza   6.600 -> 55 s
--   Abisal   7.200 -> 60 s   <- nuevo, el siguiente peldano
-- Mas casco que escudo (4200/3000): la coraza es blindaje, y el bicho de dentro
-- es carne. Creditos por punto de vida efectiva 0,35. Velocidad 240: tiene dos
-- toberas, mas rapido que el Tenaza y menos que el Falce. Dano 20, el mas alto
-- del mapa (garras y dientes). NO agresivo, como los otros cinco: el 1-1 es el
-- mapa de entrada. Pocos (3): es el mas duro del mapa.
--
-- Stats PROVISIONALES por escalera. Requiere reiniciar el game server y el
-- cliente con data/npcs/abisal.json + assets/npcs/abisal.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO npc_catalog
  (code, display_name, species, threat_tier, max_hp, max_shield, speed, damage, is_aggressive,
   respawn_seconds, aggro_radius, reward_experience, reward_honor, reward_credits, cargo_drop_min, cargo_drop_max) VALUES
  ('abisal', 'Abisal-12', 'abisal', 'BASE', 4200, 3000, 240, 20, 0, 120, 550, 3100, 13, 2500, 150, 270);

INSERT INTO map_npc_spawn (map_id, npc_catalog_id, amount) VALUES
  ((SELECT id FROM map WHERE code='1-1'), (SELECT id FROM npc_catalog WHERE code='abisal'), 3);

INSERT INTO schema_migration (version) VALUES ('2026.12.30.4');
