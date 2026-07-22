# Minecrafter

A Cobblemon-based Minecraft RPG where humanity survives behind massive walls while players venture into a dangerous world to reclaim civilization.

Wild Pokémon outside the Sanctuary pursue eligible players and initiate battles automatically at close range; the walled capital remains peaceful.

The project is being developed as a sequence of small, testable missions. The first milestone is an MVP that proves this loop:

> Spawn → Earn Starter → Leave City → Encounter Wild Pokémon → Return Safely

## Project status

Phase 0 is complete. Missions 001–005 established the repository, selected and documented the architecture, validated the local Fabric server, integrated Cobblemon 1.7.3, and established a tested development and backup workflow.

Phase 1 MVP is complete. Mission 101 established the fixed spawn courtyard, 10-block protection buffer, mode transitions, safe respawning, and hostile-monster policy.
Mission 102 is complete: the persistent objective, M-key lock, terminal-gated selector, starter acquisition, and repeatable destructive test reset have passed player testing.
Mission 103 is complete: the relocated plains courtyard anchors a labeled beginner wilderness, caps nearby wild Pokemon at level 10, and restores normal difficulty beyond 128 blocks.
Mission 104 is complete: wild Pokemon spawns are blocked inside the protected city while owned Pokemon and nearby wilderness encounters remain available.
Mission 105 is complete: a persistent introductory quest teaches movement, starter acquisition, leaving through a physical gate, and returning safely.
Mission 106 is complete: the full local MVP loop has passed end-to-end player validation.

Phase 2 is in progress. Mission 200 is complete: the coordinate-based capital architecture, districts, headquarters, League campus, housing capacity, and gameplay-zone migration plan are approved.
Mission 201 is complete: temporary in-world markers validated the approved capital footprint, district separation, headquarters, League campus, housing capacity, and gate placement at player scale.
Mission 202 is complete: permanent terraced walls, towers, patrol access, the south gate, graded construction ground, and wall-based Sanctuary/Frontier/Wilderness boundaries are installed and player-approved.
Mission 203 is complete: the player-approved central plaza now provides the capital spawn, four-way navigation, memorial, gardens, information kiosks, lighting, and reserved future civic-NPC positions.
Mission 204 is complete: the Starter District adds a terminal pavilion, plaza route, practice yard, Upper Ward housing shell, and staging shelter while preserving the player-validated starter flow.
Mission 205 is complete: the player-approved Core Services district provides the Cobblemon Center, Cobblemon Mart, city storage, information support, signed entrances, maintained paths, and a connected service avenue.
Mission 206 is complete: the player-approved Government District provides the Command Hall, administrative archive, capital barracks, guard mustering yard, signed entrances, and formal government avenue.
Mission 207 is complete: the player-approved Residential District provides modular two-story South Ward housing, shared streets and yards, a reserved lot, the Last Lantern Inn, and a blacksmith workshop.
Mission 208 is complete: the player-approved Cobblemon Adventure HQ provides a gate-facing expedition lodge, briefing hall, map room, quest-board gallery, supply staging, and copper observation tower.
Mission 209 is complete: Cobblemon Research HQ provides a research atrium, Pokédex archive, laboratory, specimen gallery, lecture hall, and rooftop observatory.
Mission 210 is complete: the League campus provides Champion Stadium, Elite Hall, public training grounds, and four reserved gym plots.
Mission 211 is complete: the capital now has a continuous departure spine, district connectors, maintained paths, civic lamps, and cross-city wayfinding.
Mission 212 is complete: restrained environmental vignettes now communicate repair, remembrance, patrols, expeditions, research, communal life, and continual preparation.
Mission 213 is implementation-complete: temporary markers are removed, lighting seams are closed, regression checks pass, and Phase 2 awaits consolidated player review.

See [Project setup](docs/PROJECT_SETUP.md) for the verified environment, prerequisites, and initial workflow.
See [Architecture](docs/ARCHITECTURE.md) for the stack decision and project boundaries.
See [Local server](docs/LOCAL_SERVER.md) for installation, startup, connection, and shutdown instructions.
See [Cobblemon installation](docs/COBBLEMON.md) for pinned mod versions and the modded client workflow.
See [Development workflow](docs/DEVELOPMENT_WORKFLOW.md) for testing, backups, recovery, and Git practices.
See [Spawn area](docs/SPAWN_AREA.md) for the Mission 101 behavior and acceptance test.
See [Party exhaustion](docs/PARTY_EXHAUSTION.md) for the last-usable-Pokémon death rule.
See [Starter acquisition](docs/STARTER_ACQUISITION.md) for the Mission 102 objective and reset procedure.
See [Wilderness](docs/WILDERNESS.md) for the Mission 103 level boundary and acceptance test.
See [Safe zone](docs/SAFE_ZONE.md) for the Mission 104 spawn boundary and acceptance test.
See [Introductory quest](docs/INTRODUCTORY_QUEST.md) for the Mission 105 tutorial flow and reset procedure.
See [MVP validation](docs/MVP_VALIDATION.md) for the Mission 106 acceptance record and deferred LAN-client check.
See [Phase 2](docs/PHASE_2.md) for the capital-development scope and mission sequence.
See [Capital blueprint](docs/CAPITAL_BLUEPRINT.md) for the approved Mission 200 site plan.
See [Capital site marking](docs/CAPITAL_SITE_MARKING.md) for the Mission 201 marker commands and scale-review route.
See [Defensive walls](docs/DEFENSIVE_WALLS.md) for the Mission 202 prototype and acceptance test.
See [Central plaza](docs/CENTRAL_PLAZA.md) for the Mission 203 layout, build function, and acceptance test.
See [Starter District](docs/STARTER_DISTRICT.md) for the Mission 204 architecture and regression test.
See [Core Services](docs/CORE_SERVICES.md) for the Mission 205 district layout and validation scope.
See [Government District](docs/GOVERNMENT_DISTRICT.md) for the Mission 206 civic and defensive administration layout.
See [Residential District](docs/RESIDENTIAL_DISTRICT.md) for the Mission 207 housing module, inn, workshop, and validation scope.
See [Cobblemon Adventure HQ](docs/ADVENTURE_HQ.md) for the Mission 208 expedition architecture and validation scope.
See [Cobblemon Research HQ](docs/RESEARCH_HQ.md) for the Mission 209 knowledge and Pokédex architecture.
See [League District](docs/LEAGUE_DISTRICT.md) for the Mission 210 stadium, Elite Hall, and training-campus architecture.
See [Infrastructure](docs/INFRASTRUCTURE.md) for the Mission 211 road, lighting, and wayfinding network.
See [Environmental storytelling](docs/ENVIRONMENTAL_STORYTELLING.md) for the Mission 212 world-building vignettes.
See [Phase 2 review](docs/PHASE_2_REVIEW.md) for the Mission 213 review route and regression checklist.
