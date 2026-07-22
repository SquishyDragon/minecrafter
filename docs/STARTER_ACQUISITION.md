# Starter Acquisition

Mission 102 replaces Cobblemon's automatic join-time starter prompt with one minimal objective:

> Step onto the gold Starter Terminal plate inside the spawn courtyard.

Completing the objective opens Cobblemon's normal starter-selection interface. Cobblemon creates and stores the selected Pokémon; Minecrafter does not duplicate that logic.

## State model

- `minecrafter.starter_instructed` records that the player received the objective.
- An action-bar objective remains continuously visible until Cobblemon confirms a starter choice.
- `minecrafter.starter_prompted` prevents the selector from reopening every tick while the player stands on the terminal.
- Walking away allows another attempt if the player closed the selector without choosing.
- The server locks Cobblemon's starter state while the objective is incomplete, so the client's M key cannot bypass the terminal.
- The terminal temporarily permits selection; walking away without choosing restores the lock.
- The server-only rules mod listens for Cobblemon's `STARTER_CHOSEN` event and adds `minecrafter.starter_unlocked` only after a valid choice.
- Cobblemon's own `starterSelected` state remains the authority preventing duplicate starters.

Cobblemon's `allowStarterOnJoin` setting is disabled so the objective cannot be bypassed by the automatic first-login screen.

## Repeatable destructive test reset

From the server console, while the test player is online, run:

```text
execute as ConnorPlayze run function minecrafter:starter_reset
```

This intentionally calls Cobblemon's supported `pokemonrestart true` command. It clears the player's entire active party **and PC**, resets Cobblemon's starter state, clears the Minecrafter objective tags, and teleports the player to spawn. Always create a backup first, and never use it on valued player data merely to replay the tutorial.

## Acceptance test

1. Back up the server and explicitly reset a test player.
2. Rejoin or observe the objective message at spawn.
3. Confirm the starter selector does not open automatically.
4. Step onto the gold plate and confirm the objective-complete message and selector appear.
5. Choose a starter and confirm it appears in the active party.
6. Step off and back onto the terminal; confirm no second starter can be obtained.
7. Restart the server and confirm the selected starter and completed objective persist.

## Mission 102 validation

Player-validated July 22, 2026:

- Destructive reset clears party/PC and returns the player to spawn: pass
- Starter selector does not open automatically: pass
- M key cannot bypass the incomplete objective: pass
- Objective remains continuously visible before starter acquisition: pass
- Gold terminal opens Cobblemon's starter selector: pass
- Valid starter selection adds the Pokémon to the active party: pass
- Completed selection removes the persistent objective: pass
- Reset workflow is repeatable for MVP testing: pass
