-- ============================================================
-- Migracion 2026.12.31.5 - Monolito-18: vigesimosexta especie, en el 1-1 con las otras once por codigo
--
-- Maquina: un cubo de blindaje con hangar a proa, esquineras de marfil,
-- tiras de luz en las aristas y reactor de cupula ambar con vigas en aspa,
-- modelado por codigo (mex-orbit-art, monolito-volumenes.py). Es un NPC.
-- Entra en el 1-1 junto a los 20 Tabanos, 6 Erizos, 4 Falces, 3 Bastiones,
-- 3 Tenazas, 3 Abisales, 3 Triadas, 3 Anemonas, 3 Prismas, 3 Geodas y
-- 3 Egidas (el mapa esta en modo "solo especies por codigo" desde la
-- 2026.12.29.3).
--
-- Las Egidas son sus protectoras por diseno, pero esta migracion NO las ata:
-- no hay escolta ni aparicion conjunta. Cada especie aparece por su cuenta.
--
-- Escalera por vida efectiva (casco + escudo) y TTK con el ION-1 (120 dps):
--   Tabano    4.200 -> 35 s
--   Erizo     4.800 -> 40 s
--   Falce     5.400 -> 45 s
--   Bastion   6.000 -> 50 s
--   Tenaza    6.600 -> 55 s
--   Abisal    7.200 -> 60 s
--   Triada    7.800 -> 65 s
--   Anemona   8.400 -> 70 s
--   Prisma    9.000 -> 75 s
--   Geoda     9.600 -> 80 s
--   Egida    10.200 -> 85 s
--   Monolito 10.800 -> 90 s   <- nuevo, el siguiente peldano
-- Mucho mas casco que escudo (7000/3800): es un bloque de blindaje. Creditos
-- por punto de vida efectiva 0,35. Velocidad 120, el mas lento del mapa.
-- Dano 32, el mas alto. NO agresivo, como los otros once: el 1-1 es el mapa
-- de entrada. Solo 2: es el mas duro y el mas grande en pantalla.
--
-- Stats PROVISIONALES por escalera. Requiere reiniciar el game server y el
-- cliente con data/npcs/monolito.json + assets/npcs/monolito.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO npc_catalog
  (code, display_name, species, threat_tier, max_hp, max_shield, speed, damage, is_aggressive,
   respawn_seconds, aggro_radius, reward_experience, reward_honor, reward_credits, cargo_drop_min, cargo_drop_max) VALUES
  ('monolito', 'Monolito-18', 'monolito', 'BASE', 7000, 3800, 120, 32, 0, 180, 550, 4600, 19, 3780, 210, 390);

INSERT INTO map_npc_spawn (map_id, npc_catalog_id, amount) VALUES
  ((SELECT id FROM map WHERE code='1-1'), (SELECT id FROM npc_catalog WHERE code='monolito'), 2);

INSERT INTO schema_migration (version) VALUES ('2026.12.31.5');
