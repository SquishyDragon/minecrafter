# Safe Zone

Mission 104 makes the protected city a clear Pokémon-free sanctuary while preserving normal Cobblemon behavior outside it.

## Rules

- The permanent Sanctuary is the walled capital interior from `x = -285…-131` and `z = -285…-131` in the Overworld.
- Natural wild-Pokémon spawn events inside that square are canceled by the server.
- Wild Pokémon can spawn immediately outside the walls in the Frontier.
- Owned Pokémon are not affected, so players can still send out their party inside the city.
- A wild Pokémon that wanders across the safe-zone boundary is immediately despawned without a death animation.
- Cleanup waits two server ticks (about one tenth of a second) before removal so the client receives spawn and removal packets in order instead of retaining a visual ghost.
- The server checks only the small safe-zone bounding box, avoiding a world-wide entity scan.
- The persistent green, yellow, and red action-bar labels communicate Sanctuary, Frontier, and Wilderness.

The spawn check shares one boundary helper with the HUD. This prevents the displayed safe zone and the actual spawning rule from drifting apart as the server evolves. It reads Cobblemon's authoritative `SpawnablePosition`; the entity itself may not yet contain its final coordinates when the cancellable event fires.

## Acceptance test

1. Connect and confirm the green `SANCTUARY` label appears anywhere inside the walls.
2. Remain inside the protected square long enough for several Cobblemon spawn attempts.
3. Confirm no wild Pokémon originate inside the square.
4. Send out an owned Pokémon and confirm it still appears normally.
5. Cross the south gate and confirm the HUD changes to yellow `FRONTIER`.
6. Confirm wild Pokémon continue to spawn outside the safe zone.
7. Return to the city and confirm Adventure mode and the green label resume.

Mission 104 is accepted only after this player-facing test passes.

## Validation status

Player-validated July 22, 2026:

- Wild Pokemon do not spawn inside the protected city: pass
- Owned Pokemon remain usable inside the city: pass
- Wild encounters continue outside the safe-zone boundary: pass
