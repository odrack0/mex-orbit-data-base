-- ============================================================
-- Migración 2026.12.29.2 — Tábano-07: decimoquinta especie, tope del 1-1
--
-- Caza de cuatro motores modelado por código (mex-orbit-art, tabano-volumenes.py).
-- Es un NPC, no una nave de jugador: la 2026.12.29.1, que lo metía en
-- ship_catalog, se retiró sin llegar a producción.
--
-- Escalera del 1-1 por vida efectiva (casco + escudo) y TTK con el ION-1 (120 dps):
--   ACI-04   3.100 → 26 s
--   ACI-05   3.600 → 30 s
--   Tábano   4.200 → 35 s   ← nuevo, el más duro del mapa
-- Créditos por punto de vida efectiva 0,36. Velocidad 360: es un caza, el más
-- rápido del 1-1 (ACI-03 va a 340). Daño 10. Carroñero (is_aggressive 0).
--
-- Stats PROVISIONALES por escalera. Requiere reiniciar el game server y el
-- cliente con data/npcs/tabano.json + assets/npcs/tabano.glb.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

-- display_name va en hexadecimal ('Tábano-07' en UTF-8): migrate.ps1 pasa el archivo por
-- PowerShell 5.1, que lo lee como ANSI, y una tilde escrita tal cual llega rota al servidor.
INSERT INTO npc_catalog
  (code, display_name, species, threat_tier, max_hp, max_shield, speed, damage, is_aggressive,
   respawn_seconds, aggro_radius, reward_experience, reward_honor, reward_credits, cargo_drop_min, cargo_drop_max) VALUES
  ('tabano', _utf8mb4 x'54C3A162616E6F2D3037', 'tabano', 'BASE', 2400, 1800, 360, 10, 0, 70, 550, 1850, 8, 1500, 100, 170);

INSERT INTO map_npc_spawn (map_id, npc_catalog_id, amount) VALUES
  ((SELECT id FROM map WHERE code='1-1'), (SELECT id FROM npc_catalog WHERE code='tabano'), 3);

INSERT INTO schema_migration (version) VALUES ('2026.12.29.2');
