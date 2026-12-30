-- ============================================================
-- Migración 2026.12.29.3 — El 1-1 se queda solo con el Tábano-07 (temporal)
--
-- Mientras se afina el Tábano, la serie ACI (aci-01 a aci-05) sale del reparto
-- del 1-1. Sigue en npc_catalog: el rollback devuelve los spawns con las
-- cantidades que tenían (6/5/4/4/3). Quedan 3 Tábanos en el mapa.
-- Requiere reiniciar el game server (carga el reparto al arrancar) y cambiar
-- la presa del autotest del cliente (cazaba aci-01/aci-02).
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

DELETE s FROM map_npc_spawn s
JOIN npc_catalog n ON n.id = s.npc_catalog_id
JOIN map m ON m.id = s.map_id
WHERE m.code = '1-1'
  AND n.code <> 'tabano';

INSERT INTO schema_migration (version) VALUES ('2026.12.29.3');
