# mex-orbit-data-base

El esquema de la base de datos y su historia completa: **toda alteración a la BD nace aquí, versionada, con su reversa.**

> **MexOrbit** es nombre temporal del proyecto. Documentación en español; **esquema en inglés, comentarios SQL en español**.

## Decisiones tomadas

- **Motor: MySQL.** La mejora estructural es el esquema y la disciplina — no el motor.
- **UNA sola base de datos** compartida por `mex-orbit-game-server` y `mex-orbit-api` (la frontera es de *escritura por dominio*: la simulación escribe lo suyo, la plataforma lo suyo — se documenta por tabla).
- **El esquema se diseña desde cero**: NPCs separados de naves de jugador, cero JSON-en-varchar para datos estructurados, claves foráneas reales, nombres en inglés. La BD `darkorbit` legada es referencia de dominio, no punto de partida.

## Convención de versionado

Cada cambio es una carpeta fechada con consecutivo del día, siempre con **rollout y rollback**:

```
2026.08.24.1/
  rollout.sql     -- aplica el cambio
  rollback.sql    -- lo revierte exactamente
2026.08.24.2/
  rollout.sql
  rollback.sql
```

Reglas:
1. **Ningún cambio a la BD sin su carpeta** — ni "un ALTER rapidito" en producción. La carpeta ES el cambio.
2. **El rollback se escribe junto con el rollout**, no cuando duele.
3. Los scripts son **idempotentes** donde sea posible (`IF NOT EXISTS`, `ON DUPLICATE KEY`).
4. Cada carpeta lleva al inicio del `rollout.sql` un comentario: qué cambia, por qué, y qué repos/versiones lo requieren.
5. Los datos semilla del juego (catálogo de items, NPCs, mapas, recetas — los números del guideline) también entran por aquí, como migraciones de datos.

## Qué NO es

- No es un dump: nada de baselines binarios como método de despliegue (la lección de los `darkorbit_baseline_*.sql` del legado). El estado actual de la BD = la suma ordenada de las migraciones.
- No contiene lógica de acceso (eso vive en cada servicio); aquí vive la **estructura y su historia**.

## Relación con otros repos

| Repo | Relación |
|---|---|
| `mex-orbit-game-server` / `mex-orbit-api` | Consumidores del esquema; sus despliegues declaran qué versión de migración requieren |
| `mex-orbit-docs` | El pilar 02-base-de-datos define el esquema; aquí se ejecuta |

## Migraciones aplicadas

| Versión | Qué trae |
|---|---|
| `2026.08.25.1` | Estructura núcleo del vertical slice + semilla del catálogo (items, naves, NPCs, mapa 1-1, recetas, precios) |
| `2026.08.25.2` | Stats jugables del Vex (800/400): el seed original daba un TTK de >3 min con el ION-1 |
| `2026.08.25.3` | El portal del 1-1 + el mapa vecino `1-2` que exige su FK. `map_portal.target_map_id` es FK real, así que **crear un portal implica crear su destino**: `1-2` queda declarado sin estación ni spawns, y el salto llega en E3 |
| `2026.08.25.4` | Vexor y Skarn en el 1-1: el bestiario pasa a tres (15 Vex, 8 Vexor, 5 Skarn). Stats derivados del TTK con el ION-1 del arranque |
| `2026.08.25.5` | Ferox y Skarnox: el bestiario del 1-1 llega a cinco (15/8/5/4/2). Escalera de TTK 10 · 20 · 27 · 33 · 47 s. **Deuda anotada**: 47 s es largo porque el ION-1 es el único láser del catálogo — la cima pide una segunda grada de láser, no bichos más flojos |
| `2026.08.25.6` | Enciende `is_aggressive` en el Ferox (el único cazador del 1-1) y añade `CARGO_LOST` al ledger, para asentar la bodega que se queda flotando al morir |
| `2026.08.25.7` | Primera calibración del daño de los NPCs (25–75). Los valores previos nunca se probaron contra un jugador: al encender la IA, el autotest moría en ~15 s contra un solo Ferox |
| `2026.08.25.8` | Bodega de la Phoenix 100 → 300. Con 100 te llenabas cada dos Vex y las cajas del Ferox/Skarnox ni cabían: el sobrante se evaporaba al expirar la caja, y los materiales solo salen de esas cajas |
| `2026.08.25.9` | Gravit y Mordax: el bestiario del 1-1 llega a siete (48 bichos). Ninguno sube el techo del mapa — caen dentro de la banda existente (15 s y 30 s de TTK) |
| `2026.08.25.10` | Gravon y Vorax: nueve especies en el 1-1 (54 bichos) + columna `flee_hp_pct`. El Vorax huye por debajo del 30% de casco — primer NPC con conducta, no solo estadísticas |
| `2026.08.25.11` | Interruptor `npc_combat_enabled` en `server_setting`, **apagado** por ahora: los NPC vagabundean, fichan y persiguen, pero no hacen daño |
| `2026.08.26.1` | El sistema estelar: 29 mapas y 42 puertas (84 portales), extraidos del arte del mapa estelar y validados por el recuento J1..J42 y la simetria de las tres facciones |
| `2026.08.26.2` | La llegada del salto pasa a ser la posicion EXACTA del portal de vuelta, y `map_server` dice donde vive cada mapa (hoy todos al mismo sitio; partirlos manana es cambiar filas) |
| `2026.08.28.1` | Diales de la **relevancia por rango**: `render_range_entities` (2000), `render_range_objects` (1250) y `render_range_hysteresis_pct` (10). El cliente deja de recibir el sector entero |
| `2026.08.28.2` | Se **enciende** `npc_combat_enabled` y el daño de todas las especies baja a **10**. Los 25-85 se calibraron contra un jugador al que no se podia perseguir; con la persecucion arreglada, la dificultad esta sin medir y 10 es el suelo plano desde el que calibrar |
| `2026.09.03.1` | **Temporal**: el 1-1 se queda solo con la serie ACI; las nueve especies anteriores salen del reparto (siguen en el catálogo; el rollback devuelve sus cantidades) |
| `2026.09.02.6` | **ACI-05** (nombre temporal): decimocuarta especie del 1-1, ojo superior a proa (2100/1500, velocidad 280, 3 unidades), entre Skarn y Ferox (TTK 30 s). Stats provisionales |
| `2026.09.02.5` | **ACI-04** (nombre temporal): decimotercera especie del 1-1, esfera blindada con tenazas (1800/1300, velocidad 250, 4 unidades), entre ACI-03 y Skarn (TTK 25,8 s). Stats provisionales |
| `2026.09.02.4` | **ACI-03** (nombre temporal): duodécima especie del 1-1, media luna rápida (1500/1100, velocidad 340, 4 unidades), entre Vexor y Skarn (TTK 21,7 s). Stats provisionales |
| `2026.09.02.3` | **ACI-02** (nombre temporal): undécima especie del 1-1, platillo con tentáculos (1200/800, velocidad 260, 5 unidades), entre Gravit y Vexor (TTK 16,7 s). Stats provisionales |
| `2026.09.02.2` | Renombre TEMPORAL `drony` → `aci-01` (code, especie y nombre visible) hasta decidir el nombre definitivo; va con `data/npcs/aci-01.json` y `assets/npcs/aci-01.glb` del cliente |
| `2026.09.02.1` | **Drony**: décima especie del 1-1 (mecánica, 900/600, velocidad 320, 6 unidades). Entra en la escalera entre Vex y Gravit (TTK 12,5 s). Stats provisionales, calibrados por la escalera, no en vivo |
| `2026.09.01.1` | `player_ship_state.pos_x/pos_y` pasan a **INT con signo**: la zona radiactiva vive mas alla del limite por los cuatro lados y por el lado del 0 eso es negativo. Va de la mano del protocolo (`sint`) — game server, cliente y esta migracion se despliegan **juntos** |
| `2026.12.29.2` | **Tábano-07**: decimoquinta especie y tope del 1-1 (2400/1800, 35 s de TTK), caza rápido (360), carroñero, 3 en el mapa. Números **provisionales** por escalera. La `2026.12.29.1`, que lo metía por error en `ship_catalog` como nave de jugador, se retiró sin llegar a producción. **Trampa:** `migrate.ps1` pasa el SQL por PowerShell 5.1, que lo lee como ANSI: una tilde en un dato llega rota («TÃ¡bano»); el nombre va en hexadecimal (`_utf8mb4 x'…'`) |
| `2026.12.29.3` | **Temporal**: el 1-1 se queda solo con el Tábano-07 (3 en el mapa); la serie ACI sale del reparto (sigue en el catálogo; el rollback devuelve sus cantidades, 6/5/4/4/3) |
| `2026.12.29.4` | **Temporal**: los Tábanos del 1-1 suben de 3 a **20**. Y su velocidad baja de 360 a **300**: a 360 la Phoenix (320) no los alcanzaba y el autotest fallaba la caza («no logró ponerse a tiro en 45 s») |
| `2026.12.29.5` | **Erizo-08**: decimosexta especie, NPC orgánico por código. 3600/1200 (40 s de TTK, el peldaño tras el Tábano), lento (180), carroñero, **6** en el 1-1 junto a los 20 Tábanos. Números **provisionales** por escalera |
| `2026.12.30.1` | **Falce-09**: decimoséptima especie, NPC bilateral por código. 3800/1600 (45 s de TTK, el peldaño tras el Erizo), velocidad 260, no agresivo, **4** en el 1-1 junto a los 20 Tábanos y los 6 Erizos. Números **provisionales** por escalera |
| `2026.12.30.2` | **Bastión-10**: decimoctava especie, NPC mecánico por código. 3200/2800 (50 s de TTK, el peldaño tras el Falce), el más lento (140), no agresivo, **3** en el 1-1 junto a los 20 Tábanos, 6 Erizos y 4 Falces. Números **provisionales** por escalera |
| `2026.12.30.3` | **Tenaza-11**: decimonovena especie, NPC mecánico bilateral por código. 3900/2700 (55 s de TTK, el peldaño tras el Bastión), velocidad 220, daño 18, no agresivo, **3** en el 1-1 junto a los 20 Tábanos, 6 Erizos, 4 Falces y 3 Bastiones. Números **provisionales** por escalera |
| `2026.12.30.4` | **Abisal-12**: vigésima especie, NPC mixto (bicho en coraza) por código. 4200/3000 (60 s de TTK, el peldaño tras el Tenaza), velocidad 240, daño 20, no agresivo, **3** en el 1-1 junto a los 20 Tábanos, 6 Erizos, 4 Falces, 3 Bastiones y 3 Tenazas. Números **provisionales** por escalera |
| `2026.12.30.5` | **Tríada-13**: vigesimoprimera especie, NPC de simetría triple por código. 4300/3500 (65 s de TTK, el peldaño tras el Abisal), velocidad 200, daño 22, no agresivo, **3** en el 1-1 junto a los 20 Tábanos, 6 Erizos, 4 Falces, 3 Bastiones, 3 Tenazas y 3 Abisales. Números **provisionales** por escalera |
| `2026.12.31.1` | **Anémona-14**: vigesimosegunda especie, NPC orgánico radial por código. 4400/4000 (70 s de TTK, el peldaño tras la Tríada), velocidad 180, daño 24, no agresiva, **3** en el 1-1 junto a los 20 Tábanos, 6 Erizos, 4 Falces, 3 Bastiones, 3 Tenazas, 3 Abisales y 3 Tríadas. Números **provisionales** por escalera |
| `2026.12.31.2` | **Prisma-15**: vigesimotercera especie, NPC mineral por código. 4000/5000 (75 s de TTK, el peldaño tras la Anémona; el único con más escudo que casco), velocidad 190, daño 26, no agresivo, **3** en el 1-1 junto a las otras ocho especies por código. Números **provisionales** por escalera |
| `2026.12.31.3` | **Geoda-16**: vigesimocuarta especie, NPC mineral por código. 5600/4000 (80 s de TTK, el peldaño tras el Prisma; más casco que escudo), velocidad 170, daño 28, no agresivo, **3** en el 1-1 junto a las otras nueve especies por código. Números **provisionales** por escalera |
| `2026.12.31.4` | **Égida-17**: vigesimoquinta especie, NPC mecánico por código. 4600/5600 (85 s de TTK, el peldaño tras la Geoda; más escudo que casco), velocidad 200, daño 30, no agresiva, **3** en el 1-1 junto a las otras diez especies por código. Números **provisionales** por escalera |
| `2026.12.31.5` | **Monolito-18**: vigesimosexta especie, NPC mecánico por código. 7000/3800 (90 s de TTK, el peldaño tras la Égida; mucho más casco que escudo), velocidad 120 (el más lento), daño 32, no agresivo, **2** en el 1-1 junto a las otras once especies por código. Las Égidas son sus protectoras por diseño, pero la migración **no** las ata (sin escolta). Números **provisionales** por escalera |
| `2026.12.31.6` | **Retiro de las catorce especies anteriores** (vex, vexor, skarn, ferox, skarnox, gravit, mordax, gravon, vorax, aci-01…aci-05): fuera de `npc_catalog`. No tenían apariciones en ningún mapa. Quedan las doce hechas por código. Sus modelos y fichas viven solo en `mex-orbit-art`. El rollback las repone con sus ids y números |
| `2026.12.31.7` | **Nimbo-03**: segunda nave de `ship_catalog`, la primera hecha por código. Mismos números que la Phoenix (4000 / 0 / 320, 1 láser, 1 generador, 1 extra, bodega 300), **provisionales**. La migración solo la mete en el catálogo; no se la da a nadie |
| `2026.12.31.8` | **Manta-04**, una nave con tres diseños: entran como TRES naves de `ship_catalog` (`manta`, `manta_fuego`, `manta_polar`) porque el juego no tiene sistema de diseños; **provisional**, cómo se elige el diseño está por decidir. Mismos números que la Phoenix (4000 / 0 / 320, 1 láser, 1 generador, 1 extra, bodega 300), también provisionales. La migración solo las mete en el catálogo; no se las da a nadie |
| `2026.12.31.9` | **Ascua**, otra nave con tres diseños: como la Manta, entran como TRES naves de `ship_catalog` (`ascua`, `ascua_fuego`, `ascua_polar`), **provisional**. Mismos números que la Phoenix, también provisionales. La migración solo las mete en el catálogo; no se las da a nadie |

Correr una versión contra el MySQL de dev:

```bash
.\tools\migrate.ps1 -Version 2026.08.25.3
```

## Estado

Esquema núcleo del vertical slice en pie y en uso por `mex-orbit-api` y `mex-orbit-game-server`.

## Despliegue

Producción usa la base `astrion` en el MySQL del servidor (3306, no el 3307 de dev) con un usuario
propio, `astrion`. Nunca `root`: es el mismo patrón que ya seguía el prototipo.

Los tres comandos se corren **en el servidor**, sobre el clon de
`/home/astrion/mex-orbit-v1/mex-orbit-data-base`. MySQL solo escucha en `127.0.0.1` y así debe
seguir, así que no hay forma de correrlos desde el PC sin un túnel — y correrlos aquí sin `DB=`
apuntaría a la base de dev, que es exactamente el accidente que esta nota evita.

```bash
ssh root@74.208.108.67
cd /home/astrion/mex-orbit-v1/mex-orbit-data-base
git pull

DB=astrion ./tools/migrate.sh --estado     # qué falta, sin tocar nada
DB=astrion ./tools/migrate.sh              # aplica todas las pendientes, en orden
mysql astrion < deploy/produccion.sql      # y SIEMPRE esto después
```

`migrate.ps1` sigue existiendo para dev y aplica **una** versión; `migrate.sh` aplica **todas las
pendientes**, y esa es la razón de que exista: en producción nadie va a teclear treinta versiones a
mano sin saltarse una. El orden sale del nombre de la carpeta con `sort -V`, no con un `sort`
normal — ya hay una `2026.08.25.10`, y un `sort` normal la pondría antes que la `.2`.

### `deploy/produccion.sql` no es opcional

Lleva lo que depende de la **máquina** y no del esquema. Hoy es `map_server`: la migración lo siembra
en `127.0.0.1:5200` sin TLS, que es correcto en dev y **una bomba en producción**. El host del salto
de sector sale de esa tabla, no del que usó el cliente para entrar, así que el juego entraría bien y
fallaría justo al cambiar de mapa.

Es el fallo más caro de diagnosticar de todo el despliegue, porque no aparece hasta el segundo mapa
y todo lo demás funciona. Por eso el script termina contando cuántas filas siguen apuntando a dev:
la respuesta correcta es cero.

Es idempotente, y hay que correrlo **después de cada migración que toque `map` o `map_server`**.

## Probar una nave en dev

Una nave del catálogo no la lleva nadie hasta que una cuenta la tiene **activa** en `player_ship`. Eso es un
cambio de datos de la cuenta, no una migración. En la base local de dev (puerto 3307), con el game server
parado o reiniciándolo después:

```sql
UPDATE player_ship SET is_active = 0 WHERE account_id = <cuenta>;
INSERT INTO player_ship (account_id, ship_catalog_id, is_active)
  SELECT <cuenta>, id, 1 FROM ship_catalog WHERE code = 'nimbo';
```

Para volver a la anterior: `is_active = 1` en su fila y `0` en la otra. El equipo es por cuenta, no por nave:
no se pierde al cambiar. El 31-dic-2026 las dos cuentas de dev (la de juego y la del autotest) quedaron con
la Nimbo activa y la Phoenix guardada.
