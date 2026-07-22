# Wilderness

Mission 103 establishes a beginner-friendly wilderness around the spawn city without replacing Cobblemon's normal spawning system.

## Rules

- Cobblemon remains responsible for species, biome, time, rarity, and spawn placement.
- Wild Pokemon in the 96-block Frontier measured outward from the nearest capital wall are capped at level 10 when they spawn.
- Lower-level Pokemon are unchanged.
- Beyond the 96-block Frontier, Cobblemon's normal level selection applies. This creates a simple reason to explore farther when the player is ready for stronger encounters.
- After starter acquisition, a persistent color-coded action-bar label identifies the current area: green `SANCTUARY`, yellow `FRONTIER`, or red `WILDERNESS`.
- The Sanctuary is the permanent capital interior (`x/z = -285…-131`). Frontier distance is calculated from the nearest point on that rectangle, so the gameplay bands follow the walls rather than radiating from the old courtyard.
- Starters, owned Pokemon, command-created owned Pokemon, and Pokemon outside the Overworld are not modified.
- The protected city's no-Pokemon-spawn rule is intentionally part of Mission 104. Until that mission is complete, a wild Pokemon can still appear inside the protected area.

The rule lives in the server-only `minecrafter-rules` Fabric mod because Cobblemon's spawn event provides a focused, authoritative integration point. It runs once per wild spawn rather than scanning entities every tick.

## Acceptance test

1. Start the server and connect with the Fabric/Cobblemon client.
2. Leave the protected area at one of its city gates.
3. Confirm the HUD changes from green `SANCTUARY` to yellow `FRONTIER` at the south gate.
4. Explore within 96 blocks of the capital wall and inspect several naturally spawned Pokemon.
5. Confirm that wild Pokemon in this beginner region never exceed level 10.
6. Confirm that encounters still occur and that vanilla hostile monsters do not appear.
7. Travel beyond 96 blocks from the nearest wall; confirm the HUD changes to red `WILDERNESS` and normal, potentially higher-level encounters occur.
8. Return to the courtyard and confirm the green label returns.

Mission 103 is accepted only after this player-facing test passes.

## Validation status

Player-validated July 22, 2026:

- Relocated courtyard is flat and inside a plains biome: pass
- Safe, beginner, and danger HUD labels transition at their boundaries: pass
- Beginner wilderness and return-to-city loop: pass
