-- Rollback de 2026.12.31.6 - vuelven al catalogo las catorce especies anteriores,
-- con los ids y numeros que tenian en dev el 31-dic-2026 (sin apariciones, como estaban).

SET NAMES utf8mb4 COLLATE utf8mb4_0900_ai_ci;

INSERT INTO npc_catalog
  (id, code, display_name, species, threat_tier, max_hp, max_shield, speed, damage, is_aggressive,
   flee_hp_pct, respawn_seconds, aggro_radius, reward_experience, reward_honor, reward_credits,
   cargo_drop_min, cargo_drop_max) VALUES
  (1,'vex','Vex','vex','BASE',800,400,270,10,0,0,30,500,400,2,400,30,60),
  (2,'vexor','Vexor','vex','BASE',1600,800,300,10,0,0,45,600,900,4,850,55,100),
  (3,'skarn','Skarn','skarn','BASE',2000,1200,210,10,0,0,60,550,1500,6,1300,80,140),
  (4,'ferox','Ferox','ferox','BASE',2400,1600,420,10,1,0,75,700,2100,8,1750,110,180),
  (5,'skarnox','Skarnox','skarn','BASE',3600,2000,190,10,0,0,90,500,3000,11,2600,150,240),
  (6,'gravit','Gravit','gravis','BASE',1000,800,170,10,0,0,35,400,650,3,600,45,80),
  (7,'mordax','Mordax','mordax','BASE',2200,1400,340,10,1,0,55,350,1800,7,1500,95,160),
  (8,'gravon','Gravon','gravis','BASE',2800,1700,160,10,0,0,80,450,2600,9,2000,130,210),
  (9,'vorax','Vorax','vorax','BASE',3000,1800,380,10,1,30,100,650,3000,12,2400,140,230),
  (10,'aci-01','ACI-01','aci-01','BASE',900,600,320,10,0,0,35,500,500,2,500,35,70),
  (11,'aci-02','ACI-02','aci-02','BASE',1200,800,260,10,0,0,40,500,700,3,650,50,90),
  (12,'aci-03','ACI-03','aci-03','BASE',1500,1100,340,10,0,0,50,550,1100,5,900,65,120),
  (13,'aci-04','ACI-04','aci-04','BASE',1800,1300,250,10,0,0,55,550,1300,6,1100,75,130),
  (14,'aci-05','ACI-05','aci-05','BASE',2100,1500,280,10,0,0,65,550,1600,7,1300,90,150);

DELETE FROM schema_migration WHERE version = '2026.12.31.6';
