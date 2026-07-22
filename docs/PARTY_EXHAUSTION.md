# Party Exhaustion Rule

When a player-owned Pokémon faints, the server checks the owner's active party. If the party contains at least one Pokémon and every member is fainted, the player dies through Minecraft's normal death flow.

## Behavior

- A normal Minecraft death screen is shown.
- Normal inventory drop and experience-loss rules apply.
- Brand-new players with an empty party are unaffected.
- The check occurs only in response to a Pokémon faint event, so respawning with an exhausted party does not create a death loop.
- Wild and NPC-owned Pokémon fainting cannot kill a player.
- PC contents do not count; only the active party determines whether the player can continue.

The rule is implemented by the server-only `minecrafter-rules` Fabric mod. Clients do not install this JAR.

## Acceptance test

1. Store valuable items and carry a party with one low-health Pokémon.
2. Enter a Pokémon battle and allow the final usable party member to faint.
3. Confirm the normal Minecraft death screen appears.
4. Respawn and confirm there is no repeated death.
5. Repeat later with at least two usable party members and confirm the first faint does not kill the player.

## Validation

Player-validated July 22, 2026:

- Final usable party Pokémon faint triggers the normal Minecraft death screen: pass
- Player can respawn normally afterward: pass
- Server starts with `minecrafter_rules` 0.1.0 and project validation succeeds: pass

The multiple-usable-Pokémon negative case remains a recommended regression test when Mission 102 introduces the formal starter-acquisition flow.
