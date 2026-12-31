-- ============================================================
-- Migracion 2026.12.31.6 - el catalogo se queda con las doce especies hechas por codigo
--
-- Pedido por el usuario el 31-dic-2026: fuera del cliente y del server las
-- especies anteriores (las de Meshy): vex, vexor, skarn, ferox, skarnox,
-- gravit, mordax, gravon, vorax y aci-01..aci-05. Sus modelos y fichas quedan
-- solo en mex-orbit-art (source/3d-models/*.glb y fichas-cliente/).
--
-- Ninguna tenia apariciones en ningun mapa desde la 2026.12.29.3; el DELETE
-- de map_npc_spawn va por si acaso. Quedan: tabano, erizo, falce, bastion,
-- tenaza, abisal, triada, anemona, prisma, geoda, egida y monolito.
--
-- Requiere reiniciar el game server y el cliente sin esas fichas.
-- ============================================================

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

DELETE s FROM map_npc_spawn s
JOIN npc_catalog n ON n.id = s.npc_catalog_id
WHERE n.code IN ('vex','vexor','skarn','ferox','skarnox','gravit','mordax','gravon','vorax',
                 'aci-01','aci-02','aci-03','aci-04','aci-05');

DELETE FROM npc_catalog
WHERE code IN ('vex','vexor','skarn','ferox','skarnox','gravit','mordax','gravon','vorax',
               'aci-01','aci-02','aci-03','aci-04','aci-05');

INSERT INTO schema_migration (version) VALUES ('2026.12.31.6');
