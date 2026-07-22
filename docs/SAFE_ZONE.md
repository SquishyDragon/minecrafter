# Safe Zone

Mission 104 makes the protected city a clear Pokémon-free sanctuary while preserving normal Cobblemon behavior outside it.

## Rules

- The safe zone is the square from `x = -182…-138` and `z = -182…-138` in the Overworld.
- Natural wild-Pokémon spawn events inside that square are canceled by the server.
- Wild Pokémon can spawn immediately outside the square in the beginner wilderness.
- Owned Pokémon are not affected, so players can still send out their party inside the city.
- A Pokémon that naturally wanders across the boundary is not deleted. Mission 104 controls spawning rather than continuously removing entities.
- The persistent green, yellow, and red action-bar labels communicate safe, beginner, and danger areas.

The spawn check shares one boundary helper with the HUD. This prevents the displayed safe zone and the actual spawning rule from drifting apart as the server evolves.

## Acceptance test

1. Connect and confirm the green `SAFE ZONE` label appears in the courtyard.
2. Remain inside the protected square long enough for several Cobblemon spawn attempts.
3. Confirm no wild Pokémon originate inside the square.
4. Send out an owned Pokémon and confirm it still appears normally.
5. Cross the boundary and confirm the HUD changes to yellow `BEGINNER ZONE`.
6. Confirm wild Pokémon continue to spawn outside the safe zone.
7. Return to the city and confirm Adventure mode and the green label resume.

Mission 104 is accepted only after this player-facing test passes.

## Validation status

Player-validated July 22, 2026:

- Wild Pokemon do not spawn inside the protected city: pass
- Owned Pokemon remain usable inside the city: pass
- Wild encounters continue outside the safe-zone boundary: pass
