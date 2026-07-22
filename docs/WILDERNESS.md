# Wilderness

Mission 103 establishes a beginner-friendly wilderness around the spawn city without replacing Cobblemon's normal spawning system.

## Rules

- Cobblemon remains responsible for species, biome, time, rarity, and spawn placement.
- Wild Pokemon within a 128-block horizontal radius of the city center at `-160, -160` are capped at level 10 when they spawn.
- Lower-level Pokemon are unchanged.
- Beyond 128 blocks, Cobblemon's normal level selection applies. This creates a simple reason to explore farther when the player is ready for stronger encounters.
- After starter acquisition, a persistent color-coded action-bar label identifies the current area: green `SAFE ZONE`, yellow `BEGINNER ZONE`, or red `DANGER ZONE`.
- The safe zone is the 44×44 square centered at `-160, -160`. The beginner zone is the remaining area within a 128-block horizontal radius of that center. Everything farther away, plus other dimensions, is labeled as danger.
- Starters, owned Pokemon, command-created owned Pokemon, and Pokemon outside the Overworld are not modified.
- The protected city's no-Pokemon-spawn rule is intentionally part of Mission 104. Until that mission is complete, a wild Pokemon can still appear inside the protected area.

The rule lives in the server-only `minecrafter-rules` Fabric mod because Cobblemon's spawn event provides a focused, authoritative integration point. It runs once per wild spawn rather than scanning entities every tick.

## Acceptance test

1. Start the server and connect with the Fabric/Cobblemon client.
2. Leave the protected area at one of its city gates.
3. Confirm the HUD changes from green `SAFE ZONE` to yellow `BEGINNER ZONE` at the boundary.
4. Explore within 128 blocks of the city center and inspect several naturally spawned Pokemon.
5. Confirm that wild Pokemon in this beginner region never exceed level 10.
6. Confirm that encounters still occur and that vanilla hostile monsters do not appear.
7. Travel beyond 128 blocks; confirm the HUD changes to red `DANGER ZONE` and normal, potentially higher-level encounters occur.
8. Return to the courtyard and confirm the green label returns.

Mission 103 is accepted only after this player-facing test passes.

## Validation status

Player-validated July 22, 2026:

- Relocated courtyard is flat and inside a plains biome: pass
- Safe, beginner, and danger HUD labels transition at their boundaries: pass
- Beginner wilderness and return-to-city loop: pass
