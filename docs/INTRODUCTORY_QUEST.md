# Introductory Quest

Mission 105 joins the existing MVP systems into one minimal tutorial:

> Learn movement → Earn a starter → Leave the city → Return safely

## Flow

1. A new player receives basic movement controls in chat and a persistent objective directing them to the gold starter plate.
2. After choosing a starter, the action bar combines the green zone label with `Objective: Leave the city through a gate`.
3. Crossing through a physical courtyard gate, 12 blocks from the city center, persistently records `minecrafter.tutorial_left_city`, explains the wilderness, and changes the action-bar objective to `Return safely to the city`.
4. Re-entering through a courtyard gate records `minecrafter.tutorial_complete` and displays a completion message.
5. After completion, the action bar returns to the normal zone-only HUD.

The quest uses player tags because its two milestones are small, server-authoritative, and must survive reconnects. A general-purpose quest dependency would add unnecessary configuration and compatibility surface at this stage.

## Repeatable test reset

The existing destructive starter reset also clears both tutorial milestones:

```mcfunction
execute as ConnorPlayze run function minecrafter:starter_reset
```

This clears the player's party and PC. Create a backup first and use it only for disposable test state.

## Acceptance test

1. Create a backup and run the reset function for the test player.
2. Confirm the movement instructions and starter objective appear.
3. Walk to the gold plate and select a starter.
4. Confirm the action bar directs the player to leave through a gate.
5. Cross through a gate and confirm the objective changes immediately, while the HUD remains green throughout the separate 10-block safety buffer.
6. Re-enter the courtyard through a gate and confirm the tutorial-complete message appears.
7. Reconnect and confirm the tutorial remains complete and the zone-only HUD appears.
8. Confirm wild Pokémon cannot follow the player into the green safe zone; owned Pokémon remain usable there.

Mission 105 is accepted only after this player-facing test passes.

## Validation status

Player-validated July 22, 2026:

- Movement and starter objectives: pass
- Objective advances immediately at the physical gate boundary: pass
- Green safety buffer remains distinct from the gate boundary: pass
- Returning through a gate completes the tutorial: pass
- Wild Pokemon entering the safe zone despawn without a client ghost: pass
