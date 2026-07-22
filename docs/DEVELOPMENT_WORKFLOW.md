# Development Workflow

Minecrafter advances one mission at a time. Every mission should produce one understandable, testable improvement and leave the server in a recoverable state.

## Daily workflow

1. Confirm the intended mission and its acceptance criteria.
2. Run `scripts/validate-project.sh` before changing the project.
3. If the mission can affect world/player data, stop the server and run `scripts/backup-server.sh`.
4. Make the smallest configuration, datapack, script, or mod change that satisfies the mission.
5. Start the server with `scripts/start-server.sh` and wait for `Done`.
6. Test with the Fabric Loader 1.21.1 client profile.
7. Disconnect and enter `stop` in the server console.
8. Run `scripts/validate-project.sh` again and update the relevant documentation.
9. Review `git diff` and commit only the mission's reproducible source files.

Never edit the world or server files while the server is running. Never kill the Java process as the normal shutdown method.

## Testing levels

Use the least expensive test that establishes the requirement, then perform the manual player test when gameplay is involved.

| Level | Purpose | Example |
| --- | --- | --- |
| Static | Catch malformed scripts, whitespace errors, tracked generated files, and artifact drift | `scripts/validate-project.sh` |
| Startup | Prove the selected mods initialize and the server reaches `Done` | Start, inspect logs, then `stop` |
| Connection | Prove client/server versions and authentication agree | Join `localhost` with the Fabric profile |
| Gameplay | Prove the actual player experience | Observe a wild Pokémon or complete a tutorial step |
| Recovery | Prove data can be recovered | `scripts/verify-backup.sh <archive>` |

A successful startup does not replace a gameplay test. Record player-observed results in the mission document.

## Backup strategy

Backups are offline, local, timestamped `tar.gz` archives in the ignored `backups/` directory. Each archive has a SHA-256 checksum file. The archive contains:

- the complete world, including vanilla and Cobblemon player data;
- Cobblemon/server configuration;
- `server.properties`;
- whitelist, operator, and ban lists.

Create and verify a backup with:

```bash
scripts/backup-server.sh
scripts/verify-backup.sh backups/minecrafter-YYYYMMDDTHHMMSSZ.tar.gz
```

The backup script refuses to run while the server listens on port 25565. Verification checks the checksum, extracts into a temporary directory, and confirms that `world/level.dat` exists. It does not overwrite the live world.

Local backups protect against bad edits but not laptop loss. Before inviting external players or investing significant build time, copy verified archives to a separate encrypted disk or trusted cloud backup. Do not commit backups to Git.

No automatic retention deletion is implemented yet. Review old archives manually only after confirming newer backups restore successfully.

## Restore procedure

Restoring overwrites live state and must remain a deliberate manual operation for the MVP:

1. Stop the server and verify it is no longer listening on port 25565.
2. Verify the chosen archive with `scripts/verify-backup.sh`.
3. Create one final backup of the current state.
4. Move the current `server/world` and configuration files aside rather than deleting them.
5. Extract the verified archive under `server/`.
6. Start the server and perform connection and gameplay tests.
7. Keep the pre-restore state until the restored server is accepted.

Codex should resolve exact paths and request confirmation before performing an actual restore.

## Recommended Git workflow

- Keep `main` stable and testable.
- Create one short-lived branch per mission using `codex/mission-NNN-description`.
- Do not combine unrelated cleanup with mission work.
- Commit manifests, scripts, configuration templates, datapacks, and documentation.
- Never commit runtime binaries, Java, logs, crash reports, worlds, player data, or backups.
- Run validation and the mission's acceptance test before merging.
- Use a concise commit message such as `Complete Mission 005 developer workflow`.

For this one-developer MVP, pull requests are optional. They become useful when another adult contributes or when a change deserves a durable review record.

## Mission completion checklist

- Acceptance criteria are demonstrably satisfied.
- Server starts and stops cleanly after the change.
- Relevant player workflow is manually tested.
- Backup exists before risky world changes.
- Static validation passes.
- Documentation matches reality.
- Git diff contains no generated data or unrelated changes.

## Mission 005 validation

Validated July 22, 2026:

- Development and local testing workflow documented: pass
- Static project validation script executes successfully: pass
- Offline backup script refuses live-server backups: pass (tested against active port 25565)
- First world/configuration backup created with SHA-256 checksum: pass
- First backup extracted in isolation and `world/level.dat` verified: pass
- Restore procedure documented without automating destructive replacement: pass
- Recommended Git workflow documented: pass
