# Spawn Area

Mission 101 establishes a small, consistent, protected spawn courtyard. It was relocated during Mission 103 to a plains area centered at overworld coordinates `-160 70 -160`.

## Behavior

- The exact world spawn is the center of the courtyard; random spawn radius is disabled.
- The 25×25 courtyard has a solid floor, perimeter wall, gates in each cardinal direction, and lighting.
- Tutorial gate crossings use the physical courtyard boundary, 12 blocks from the center; they do not use the larger protection boundary.
- Survival players entering the square from `x = -182…-138` and `z = -182…-138` receive a server-managed tag and switch to Adventure mode, preventing block modification. This extends exactly 10 blocks beyond each courtyard wall.
- Tagged players receive short, continuously renewed Resistance and Regeneration effects while inside.
- Crossing beyond the buffered square restores Survival mode and removes the server-managed tag.
- Creative and Spectator players are not changed, preserving administrative workflows.
- Wilderness difficulty remains `easy`; this mission does not suppress wild Pokémon or define the future city boundary.
- Vanilla hostile-monster spawning is disabled globally. Passive animals and Cobblemon spawning remain enabled; wilderness Pokémon balancing belongs to Mission 103.

The rule is implemented by the version-controlled `datapacks/minecrafter` datapack and installed into the generated world by `scripts/install-datapacks.sh`.

## Spawn construction

The initial courtyard is a deliberately plain stone-brick MVP structure. It exists to test location, safety, protection, respawning, and exits—not to establish final city art direction. Replacing it with a designed city is future content work.

The original prototype was constructed at world origin. The active courtyard now sits on a leveled plains foundation, and its world spawn, starter terminal, protection coordinates, HUD, and wilderness rules share the same fixed center.

## Manual acceptance test

1. Join using the Fabric 1.21.1 client.
2. Confirm arrival at the courtyard center and Adventure mode inside.
3. Confirm blocks cannot be broken inside.
4. Walk through a gate and confirm Adventure mode remains active for the next 10 blocks.
5. Cross beyond the 10-block buffer and confirm Survival mode returns.
6. Confirm a wilderness block can be broken and replaced.
7. Return inside and confirm Adventure mode returns.
8. Use an empty inventory or accept item loss, then run `/kill` as an operator or die naturally.
9. Confirm respawn occurs at the courtyard center in Adventure mode.

Respawn is intentionally a manual player test. Do not grant operator status permanently merely to test it; the server console can run `kill <player>` after the player has prepared.

## Mission 101 validation

Player-validated July 22, 2026:

- Player spawns consistently at the courtyard center: pass
- Adventure mode prevents block modification in the protected area: pass
- Protection remains active for 10 blocks beyond every courtyard wall: pass
- Leaving the buffer restores Survival mode: pass
- Returning restores Adventure mode: pass
- Controlled death returns the player to the courtyard: pass
- Respawn does not create a repeated-death loop: pass
- Vanilla hostile-monster spawning is disabled while Pokémon continue spawning: pass
