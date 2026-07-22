# Minecrafter Architecture

Status: accepted for the MVP on July 21, 2026.

## Selected stack

| Component | Selection | Policy |
| --- | --- | --- |
| Game | Minecraft Java Edition 1.21.1 | Pin for the entire MVP |
| Mod loader | Fabric | Pin the loader version in the server manifest |
| Core mod | Cobblemon 1.7.3 | Pin until an upgrade mission is tested separately |
| Mod API | Fabric API compatible with 1.21.1 | Pin the exact artifact in the manifest |
| Runtime | Eclipse Temurin OpenJDK 21 LTS, `aarch64` | Use the same Java major version locally and when hosted |
| Client distribution | A versioned Modrinth pack | Keep client and server mod versions synchronized |
| Server distribution | A minimal, generated runtime | Do not commit world data or downloaded JAR files |

Cobblemon's current installation guide targets Minecraft 1.21.1, and the current stable Cobblemon release is 1.7.3. Its official Fabric pack confirms that this combination supports both client and server. Java 21 is the runtime required by modern Minecraft versions in this range.

## Why Fabric

Both Fabric and NeoForge are first-class Cobblemon targets, so this is an architectural preference rather than a compatibility requirement.

Fabric is the default for Minecrafter because:

- The MVP needs Cobblemon, protection, quests, configuration, and operational tooling—not a large kitchen-sink content pack.
- Its small loader/API model keeps the initial dependency graph and server troubleshooting surface modest.
- The official Cobblemon Fabric pack demonstrates a maintained Minecraft 1.21.1/Cobblemon 1.7.3 combination.
- Server performance and administration mods commonly used with Fabric can be added individually after a demonstrated need.
- Fabric supports custom Java/Kotlin mods later, but the MVP can begin with commands, datapacks, and configuration.

NeoForge would be the better choice if a required RPG, world-generation, NPC, or quest mod is NeoForge-only. We should change loaders only in a dedicated migration mission, before valuable production world data exists. We should not use a Fabric-to-NeoForge compatibility bridge in the MVP; that adds another failure boundary without proving the gameplay loop.

## Why Minecraft 1.21.1

Minecrafter follows Cobblemon's stable target instead of the newest vanilla Minecraft release. Minecraft 1.21.1 currently provides the broadest relevant compatibility point for Cobblemon 1.7.x and its ecosystem. Choosing a newer Minecraft version would mean waiting for Cobblemon and every required addon to catch up; choosing 1.20.1 would start the project on the older Cobblemon line and Java 17 without an MVP benefit.

Version upgrades are projects, not routine startup actions. An upgrade must be tested against a copied world and client pack before changing the pinned baseline.

## Runtime architecture

```text
Son's Minecraft client
  └── versioned Fabric client pack
        └── local network connection
              └── Fabric dedicated server on this Mac
                    ├── Cobblemon and approved server mods
                    ├── version-controlled config and datapacks
                    ├── replaceable generated runtime
                    └── mutable world and player data with backups
```

The server is authoritative. Gameplay rules should live in server configuration or datapacks when possible. Client-only visual and performance mods belong only in the client pack. Mods required on both sides must use identical versions.

During MVP development the server should be reachable only from the local machine or trusted home network. Internet exposure, router port forwarding, public identity/permission design, and remote administration are explicitly out of scope until a security and operations mission is completed.

## Project boundaries

The repository should evolve toward:

```text
Minecrafter/
├── config/                  # Reviewed server/mod configuration
├── datapacks/minecrafter/   # Quests, rules, functions, and data-driven content
├── docs/                    # Architecture and operating instructions
├── manifests/               # Exact server and client dependency versions/checksums
├── scripts/                 # Install, start, stop, validate, and backup commands
└── server/                  # Generated local runtime; mostly ignored
```

World saves, player data, logs, crash reports, downloaded mod JARs, secrets, and backups must not be committed. The manifests and scripts make the runtime reproducible; backups make mutable data recoverable.

## Extension strategy

Use the least complex layer that cleanly solves a validated requirement:

1. Vanilla/Cobblemon configuration.
2. Datapack, resource pack, or server commands.
3. A focused, actively maintained existing mod.
4. A small custom Fabric mod only when the earlier layers cannot provide a maintainable solution.

For example, starter acquisition should first be prototyped with Cobblemon commands and an advancement/function-driven tutorial. A custom mod is justified only if that prototype cannot reliably track state or provide the desired player experience.

## Initial dependencies

Mission 003 should install only the dedicated Fabric server and its loader/API requirements. Mission 004 should then add Cobblemon and only its declared dependencies. The large official client modpack is a useful compatibility reference, but using its entire mod list would introduce unrelated UI, shader, map, and quality-of-life dependencies before they are needed.

Protection, permissions, quests, backups, and performance tooling remain candidate capabilities—not selected dependencies. Each should be evaluated when its mission begins.

The MVP disables vanilla hostile-monster spawning globally while retaining Easy difficulty, passive animals, hunger, and Pokémon spawning. This keeps the experience focused on Cobblemon without the broader gameplay changes caused by Peaceful difficulty.

## Risks and controls

| Risk | Control |
| --- | --- |
| Client/server mod mismatch | Generate both from pinned manifests and validate on startup |
| A mod update corrupts or changes the world | Disable automatic updates; test upgrades on a backup copy |
| Laptop sleep interrupts the server | Document power settings and graceful shutdown in Mission 003 |
| World/player data is lost | Automated, timestamped backups with restore testing in Mission 005 |
| The mod list grows without purpose | Require every dependency to support an accepted mission |
| Loader choice blocks a future essential mod | Reassess before MVP content and before production world investment |

## Mission 002 validation

- Minecraft version determined and justified: pass
- Mod loader determined and justified: pass
- Java runtime determined: pass
- Core dependencies and version policy identified: pass
- Development tooling and folder organization proposed: pass
- Installation and runtime validation: intentionally deferred to Mission 003
