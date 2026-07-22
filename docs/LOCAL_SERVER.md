# Local Server

Mission 003 produced a local Fabric server using Minecraft 1.21.1, Fabric Loader 0.19.3, Fabric Installer 1.1.1, and a project-local Temurin Java 21.0.11 LTS runtime.

## Start the server

From the repository root, run:

```bash
scripts/start-server.sh
```

Wait for a log entry ending in `Done (...)! For help, type "help"`. The terminal must remain open while the server is running.

The startup script allocates 1 GiB initially and permits the server to use up to 4 GiB. This is a conservative development default and should be reviewed after Cobblemon is installed and real memory use is measured.

## Connect locally

On this Mac, add a multiplayer server with the address:

```text
localhost
```

From another computer on the same trusted home network, use this Mac's private LAN IP address with the default port, for example `192.168.1.25:25565`. Find the current address in **System Settings → Wi-Fi → Details → TCP/IP**. The address can change unless the router reserves it.

The joining client must use Minecraft Java Edition 1.21.1 with the same required Fabric mods as the server. Follow [Cobblemon installation](COBBLEMON.md) for the installed client profile.

Do not configure router port forwarding or expose port 25565 to the internet during the MVP. macOS may ask whether Java should accept incoming network connections; allow it only for trusted private networks if the second computer needs to connect.

## Stop the server

At the running server console, enter:

```text
stop
```

Wait for the process to exit. Closing the terminal, force-quitting Java, shutting down the laptop, or allowing the battery to die can lose recent data or damage the world.

## Reinstall generated server files

The current machine is already installed. For a fresh runtime, first install a Temurin Java 21 JDK at:

```text
server/runtime/temurin-21.jdk
```

Its Java executable must consequently exist at `server/runtime/temurin-21.jdk/Contents/Home/bin/java`. Then run:

```bash
scripts/install-server.sh
```

The installer validates the Java major version and Fabric installer checksum before generating the server. It does not overwrite world data deliberately; reinstall or upgrade operations must never be used as a substitute for backups.

## Generated data

The `server/` runtime is ignored by Git except for its README. It includes downloaded binaries, the private Java runtime, server configuration, logs, and the world. World data will be protected by the backup workflow in Mission 005.

The EULA has been accepted in `server/eula.txt` for this private server. Anyone recreating or distributing the server remains responsible for complying with the [Minecraft EULA](https://www.minecraft.net/eula).

## Mission 003 validation

Validated on July 21, 2026:

- Project-local Temurin Java 21.0.11 LTS launches: pass
- Fabric Loader 0.19.3 loads Minecraft 1.21.1: pass
- Server contacts Minecraft authentication services: pass
- Server binds to TCP port 25565: pass
- New world and spawn region generate: pass
- Server reaches the ready state: pass (`Done` in 1.968 seconds)
- Console `stop` saves all dimensions and exits cleanly: pass
- Player connection: requires a Minecraft Java client and remains a manual acceptance test
