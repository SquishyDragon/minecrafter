# Cobblemon Installation

Minecrafter uses a minimal, pinned Cobblemon installation rather than the full official modpack.

## Installed versions

| Component | Version |
| --- | --- |
| Minecraft Java Edition | 1.21.1 |
| Fabric Loader | 0.19.3 |
| Fabric API | 0.116.8+1.21.1 |
| Cobblemon | 1.7.3+1.21.1 |

Cobblemon and Fabric API are required on both the client and server. Cobblemon bundles Fabric Language Kotlin. Exact artifact URLs and SHA-512 checksums are pinned in `manifests/cobblemon.env`.

## Start and connect

1. Start the server from the repository root with `scripts/start-server.sh`.
2. Open the official Minecraft Launcher.
3. Select the **Fabric Loader 1.21.1** installation. Do not select the vanilla Minecrafter profile.
4. Launch the game, choose **Multiplayer**, and connect to `localhost`.
5. Stop the server afterward by entering `stop` in its console.

The vanilla 1.21.1 launcher profile remains available. The shared client `mods/` folder is ignored by vanilla Minecraft and loaded only by Fabric.

## Reinstall the pinned mods

Run:

```bash
scripts/install-cobblemon.sh
```

The script downloads both artifacts, verifies their SHA-512 checksums, and installs identical files into the local server and official launcher's client mod directories. It removes only older JARs matching the managed Cobblemon Fabric and Fabric API filename patterns; unrelated client mods are preserved.

The Fabric client profile itself is created by Fabric Installer 1.1.1. The launcher must be closed while creating or changing that profile.

## Validation record

Validated July 22, 2026:

- Server launches Cobblemon 1.7.3: pass
- Fabric API 0.116.8 loads: pass
- Cobblemon Showdown service starts: pass
- 1,025 Pokémon species load: pass
- Spawn pools initialize and optimize: pass
- Fabric/Cobblemon client authenticates and joins: pass
- Player receives `The World of Cobblemon!` advancement: pass
- Player disconnect and server shutdown save cleanly: pass
- Natural Pokémon are visually observed in the world: pass (player-confirmed)

On the first Cobblemon login, the server reported that `.old` backup files for the new player's Cobblemon and Pokédex data were missing. This occurred before those files had ever existed. The player joined successfully and current data saved on normal shutdown. Reappearance after established player data exists should be investigated before continuing play.

Some startup messages about optional mixin targets, absent data fixers, and README resource paths are emitted by the official Cobblemon artifact. They did not prevent registry loading, spawning-system initialization, multiplayer login, or clean shutdown. Treat new exceptions or failure to reach the server's `Done` state as actionable.
