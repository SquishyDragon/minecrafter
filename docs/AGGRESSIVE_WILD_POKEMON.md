# Aggressive Wild Pokémon

Wild Pokémon outside the capital Sanctuary actively notice eligible players within 12 blocks, pursue the nearest one, and use Cobblemon's native battle validation to start a battle within 3 blocks.

Rules:

- Only wild Pokémon participate; owned Pokémon are never affected.
- The Sanctuary remains peaceful and Pokémon-free.
- Players must have completed starter acquisition before they can be targeted.
- Creative and Spectator players are ignored.
- Scans run twice per second, and failed battle attempts are throttled.
- Cobblemon's native `PokemonEntity.forceBattle` method remains authoritative for party and battle-state validation.

Test in Survival mode outside the south gate with at least one usable Pokémon. Approach a wild Pokémon, confirm it pursues, and confirm battle begins automatically at close range. Return through the gate and confirm pursuit/battles stop.
