# Project Setup

This document records the development baseline for Minecrafter. The technology choices made in Mission 002 are recorded in [Architecture](ARCHITECTURE.md).

## Verified baseline

Verified on July 21, 2026:

| Component | Status |
| --- | --- |
| Host | Apple silicon (`arm64`) Mac running macOS 26.5.2 |
| Repository | Git repository on branch `main` |
| Remote | `origin` points to `https://github.com/SquishyDragon/minecrafter.git` |
| Working tree | Clean at the start of Mission 001 |
| Git | 2.55.0; author name and email are configured |
| Homebrew | Available at `/opt/homebrew/bin/brew` |
| Docker CLI | Available at `/usr/local/bin/docker` (daemon not yet validated) |
| VS Code CLI | Available at `/opt/homebrew/bin/code` |
| Java | Temurin 21.0.11 LTS installed as a project-local ARM64 runtime |

The system-wide `java` command remains unconfigured by design. Server scripts use the project-local runtime at `server/runtime/temurin-21.jdk`, avoiding administrator-level changes to macOS.

## Current repository structure

```text
Minecrafter/
├── docs/
│   └── PROJECT_SETUP.md
└── README.md
```

The repository is intentionally small. Server, configuration, mod, and tooling directories should be added only after Mission 002 determines the actual stack. A likely shape is:

```text
Minecrafter/
├── config/       # Version-controlled server and mod configuration
├── docs/         # Setup, operations, testing, and design notes
├── scripts/      # Repeatable local server and backup commands
└── server/       # Runtime files; generated data and secrets ignored by Git
```

This is a proposal, not a committed interface. The chosen server tooling may justify a different layout.

## Initial setup

1. Clone the repository and enter its directory.
2. Confirm that Git reports the expected branch with `git status --short --branch`.
3. Recreate the ignored project-local Temurin Java 21 runtime when setting up a new clone.
4. Run `scripts/install-server.sh` to create the pinned local Fabric server.
5. Follow [Local server](LOCAL_SERVER.md) to start, connect to, and stop it.

## Git baseline

The current model is a protected, stable `main` branch with one short-lived branch per mission. Branch names should use the `codex/` prefix when Codex performs the work, for example `codex/mission-002-technology-research`. Each mission should leave behind one independently testable improvement and updated documentation.

No secrets, world saves, generated server files, logs, crash reports, or backups should be committed. A stack-specific `.gitignore` will be added when Mission 003 introduces those files, avoiding speculative ignore rules now.

## Mission 001 validation

- Repository structure inspected: pass
- Local development environment inspected: pass
- Git branch, remote, version, and author configuration verified: pass
- Project setup documented: pass
- Local server readiness: blocked by Java selection/installation, intentionally deferred to Missions 002–003
