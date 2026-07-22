# Capital City Blueprint

Status: approved July 22, 2026. This blueprint is the coordinate authority for Phase 2 construction.

## Site survey

The existing starter courtyard is centered at `-160, 70, -160`. A 96-block survey around it found relatively level plains to the west and south, generally near Y63–70. Terrain rises sharply to the northeast, reaching approximately Y92–96 at sampled points.

The capital therefore expands primarily southwest across the plains while incorporating the lower northeastern rise as an intentional Upper Ward. The steepest terrain should be terraced or retained as a backdrop instead of being flattened into one platform.

## Footprint

| Element | Coordinates |
| --- | --- |
| Capital center / central plaza | `x=-208, z=-208` |
| Interior and wall footprint | `x=-288…-128`, `z=-288…-128` |
| Total footprint | 161×161 blocks |
| Existing starter courtyard | centered at `x=-160, z=-160` |
| Primary wilderness gate | south wall, centered at `x=-208, z=-288` |
| Reserved north gate | north wall, centered at `x=-208, z=-128` |
| Reserved west service gate | west wall, centered at `x=-288, z=-208` |
| Reserved east expansion gate | east wall, centered at `x=-128, z=-208` |

Only the south gate is a player-facing wilderness exit in the initial capital. Other gate positions are architecturally reserved and may remain sealed until a later mission needs them.

## Top-down plan

North is toward decreasing Z.

```text
                         NORTH WALL / RESERVED GATE
        x=-288  +-------------------------------------------------------+  x=-128
                | Government     | RESEARCH HQ   | Upper / Starter Ward |
                | Command Hall   | Laboratories  | Existing courtyard   |
                | Barracks       | Pokédex wing  | Onboarding yard      |
                |----------------+---------------+----------------------|
                | LEAGUE CAMPUS  | CENTRAL PLAZA | Core Services        |
 WEST SERVICE   | Homes / Inn    | Spawn / lore  | Cobblemon Center      | EAST EXPANSION
 GATE (sealed)  | Neighborhood   | Wayfinding    | Cobblemon Mart/storage| GATE (sealed)
                |----------------+---------------+----------------------|
                | Gyms / Elite   | SOUTH GATE    | ADVENTURE HQ         |
                | Champion Bowl  | Quest staging | Briefing / maps      |
                | Training yards | Main road     | Housing / crafts     |
                |----------------+-------===-----+----------------------|
                | Expansion lots | SOUTH GATEHOUSE | League access      |
                +-------------------------===---------------------------+
                          PRIMARY WILDERNESS ROAD
```

## District plot registry

Coordinates are planning envelopes. Roads, setbacks, and landscaping are included inside each envelope; buildings should not fill the entire rectangle.

| District | Planning envelope | Required content |
| --- | --- | --- |
| Central Plaza | `x=-226…-190`, `z=-226…-190` | spawn focus, information, memorial/lore feature, future NPC positions |
| Starter / Upper Ward | `x=-174…-132`, `z=-174…-132` | existing starter courtyard, onboarding route, training yard, terraced housing |
| Government District | `x=-284…-230`, `z=-186…-132` | Command Hall, barracks access, administrative shell |
| Cobblemon Research HQ | `x=-226…-190`, `z=-186…-132` | laboratories, Pokédex archive, specimen displays, future research quest positions |
| Core Services | `x=-186…-132`, `z=-226…-190` | Cobblemon Center, Cobblemon Mart, storage, information support |
| League and Training District | `x=-284…-230`, `z=-284…-190` | training campus, gym plots, Elite Hall, Champion Stadium, future opponent positions |
| Cobblemon Adventure HQ | `x=-186…-150`, `z=-284…-246` | expedition briefing hall, quest board space, map room, supply staging, future quest-giver positions |
| South Housing Ward | `x=-186…-132`, `z=-244…-230` | standard homes, shared yards, future villager population |
| Crafts and Inn Quarter | southeast street frontage outside the Adventure HQ plot | blacksmith, workshops, inn access, worker housing |
| Upper Ward Housing | distributed around the Starter District | terraced homes, small yards, future villager population |
| South Gate Approach | `x=-226…-190`, `z=-286…-228` | gatehouse approach, supply staging, departure signage |
| Reserved civic plots | distributed between completed footprints and along secondary streets | future systems; remain landscaped or visibly under construction |

Housing wards should contain varied but reusable home shells rather than one-off mansions. Phase 2 builds and furnishes the neighborhoods but does not add villagers yet. Door, bed, workstation, pathfinding, population, and village-mechanics behavior must be reviewed before villagers are introduced in a later phase.

The League and Training District is a permanent architectural reservation, not a Phase 2 battle-system commitment. Its plan includes:

- A public training yard for onboarding and practice.
- Modular plots for future themed gyms or challenge halls.
- An Elite Hall with reserved opponent chambers.
- A Champion Stadium sized as the district landmark.
- Spectator circulation, service access, and future NPC positions.

Phase 2 may construct shells, seating, practice fields, signs, and circulation. Gym progression, badges, opponent AI, rewards, Elite access, tournament logic, and Champion battles require later gameplay missions.

The two Cobblemon headquarters must remain visually and geographically distinct:

- **Cobblemon Adventure HQ** faces the south gate and supports departure: expedition maps, quest-board space, briefing rooms, equipment staging, and future adventure quest-givers.
- **Cobblemon Research HQ** occupies the northern civic section and supports knowledge: laboratories, Pokédex archives, specimen displays, lecture space, and future research/Pokédex quest-givers.

Phase 2 builds these as substantial navigable headquarters with reserved interaction points. Quest tracking, Pokédex objectives, rewards, NPC behavior, and research progression remain later gameplay scope.

Final plot corners may move by up to three blocks during Mission 201 to respect terrain, but district envelopes, major road axes, and wall coordinates require a Mission 200 blueprint amendment.

## Roads and navigation

- Primary north–south road: centered on `x=-208`, seven blocks wide, connecting the north reservation, plaza, and south gate.
- Primary east–west road: centered on `z=-208`, seven blocks wide, connecting the sealed service/expansion gates through the plaza.
- League avenue: seven blocks wide from the plaza toward the Champion Stadium, designed for crowds and clear sight lines.
- Expedition route: direct signed connection from the plaza through Adventure HQ staging to the south gate.
- Research walk: clear five-block route connecting the Starter District, Research HQ, and central plaza.
- Starter route: five blocks wide from the plaza northeast to the existing courtyard.
- District streets: five blocks wide.
- Alleys and service paths: three blocks wide.
- Every important destination must be reachable from the plaza without crossing another building plot.
- The south gate must be visible or strongly signposted from the plaza.

Roads should terrace with short stairs or slabs where needed. The city should follow the plains rather than become one enormous artificial platform.

## Permanent defenses

- Wall alignment follows the square footprint at `x/z=-288` and `x/z=-128`.
- Standard wall: five blocks deep, approximately 11–13 blocks above adjacent grade.
- Corner towers: approximately 13×13 footprint and 17–19 blocks tall.
- Patrol walkway: at least three clear blocks wide with continuous guard rails.
- Primary south gate opening: five blocks clear, centered on `x=-208`.
- Gatehouse should frame the transition without blocking mounted Pokémon evaluation in later phases.
- Exterior lighting should communicate safety without illuminating the entire Frontier.

## Architectural language

The capital uses a fortified frontier style:

- Stone brick and deepslate for foundations, walls, military buildings, and repairs.
- Spruce and dark oak for inhabited civic and residential structures.
- Copper accents for important public buildings and navigation landmarks.
- Lanterns, banners, limited greenery, and warmer wood inside the Sanctuary.
- Scaffolding, patched masonry, supply crates, and reused materials near defenses.

Avoid a single flat material across large surfaces. Permanent modules should define a repeatable palette before district construction begins.

## Scale guidelines

| Element | Guideline |
| --- | --- |
| Typical residence | 7–11 blocks wide; 7–10 blocks to roofline; usually one household-scale shell |
| Civic/service building | 13–19 blocks wide; 10–15 blocks to roofline |
| Landmark/Command Hall | no more than 18 blocks to main roofline, excluding tower accents |
| Champion Stadium | approximately 37–45 blocks wide; bowl and circulation planned before façade construction |
| Gym/challenge shell | approximately 15–23 blocks wide with reusable service clearances |
| Adventure HQ | approximately 25–33 blocks wide with a prominent gate-facing entrance |
| Research HQ | approximately 25–33 blocks wide with a distinct academic silhouette |
| Ground floor | minimum four clear blocks where public-facing |
| Doorways | two to three blocks wide on primary public buildings |
| Building setback | at least two blocks from secondary roads and three from primary roads |
| Repeated façade | break visual repetition every 7–9 blocks |

## Gameplay-zone migration

When the permanent wall is functional:

- **Sanctuary:** the permanent wall footprint, `x=-288…-128` and `z=-288…-128`.
- **Frontier:** the first 96 blocks outward from the nearest wall face.
- **Wilderness:** everything beyond that 96-block Frontier depth and all other dimensions.
- The action-bar labels become `SANCTUARY`, `FRONTIER`, and `WILDERNESS`.
- Protection and wild-Pokémon removal use the Sanctuary footprint.
- The tutorial uses only the physical south gate threshold, not the entire south wall.
- Beginner-level rules use distance from the wall footprint rather than distance from city center.

These runtime changes belong to the wall/gate implementation mission and must preserve the existing MVP until the new boundary is physically usable.

## Expansion plan

- Near-term empty lots remain inside the southeast interior and should be landscaped or shown under construction.
- Housing wards reserve enough plots for later villager population without introducing village mechanics in Phase 2.
- The League and Training District reserves complete endgame architecture without implementing progression systems.
- Adventure and Research HQ interaction spaces are reserved without implementing their quest systems.
- A future wall expansion should extend west or south across the flatter terrain.
- The northeastern rise becomes the Upper Ward; steep terrain at and beyond the wall must not be flattened speculatively.
- Reserved gates must not be opened until the adjoining route and gameplay purpose exist.
- Future districts should reuse the road widths, palette, plot setbacks, and structure modules defined here.

## Mission 200 approval checklist

- [x] 161×161 city footprint approved
- [x] Southwest-oriented site approved
- [x] Existing courtyard retained as Starter District approved
- [x] Central plaza at `-208, -208` approved
- [x] South gate selected as the initial wilderness gate
- [x] District arrangement approved
- [x] Three housing wards and future villager-home capacity approved
- [x] League and Training District, gym plots, Elite Hall, and Champion Stadium reservation approved
- [x] Separate Cobblemon Adventure HQ near the south gate approved
- [x] Separate Cobblemon Research HQ in the northern civic section approved
- [x] Fortified frontier palette approved
- [x] Sanctuary/96-block Frontier/Wilderness geometry approved
- [x] Expansion direction approved

Mission 201 may place temporary markers and paths for an in-game scale review. Permanent buildings and walls remain out of scope until their missions.
