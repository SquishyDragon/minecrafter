package dev.minecrafter.rules;

import com.cobblemon.mod.common.Cobblemon;
import com.cobblemon.mod.common.api.events.CobblemonEvents;
import com.cobblemon.mod.common.api.events.entity.SpawnEvent;
import com.cobblemon.mod.common.api.events.starter.StarterChosenEvent;
import com.cobblemon.mod.common.api.storage.party.PlayerPartyStore;
import com.cobblemon.mod.common.api.storage.player.GeneralPlayerData;
import com.cobblemon.mod.common.api.storage.player.PlayerInstancedDataStoreTypes;
import com.cobblemon.mod.common.entity.pokemon.PokemonEntity;
import com.cobblemon.mod.common.pokemon.Pokemon;
import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.minecraft.network.chat.Component;
import net.minecraft.core.BlockPos;
import net.minecraft.world.level.Level;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.world.phys.AABB;

import java.util.function.Consumer;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

public final class MinecrafterRules implements ModInitializer {
    private static final String STARTER_UNLOCKED_TAG = "minecrafter.starter_unlocked";
    private static final String STARTER_PROMPTED_TAG = "minecrafter.starter_prompted";
    private static final String TUTORIAL_LEFT_CITY_TAG = "minecrafter.tutorial_left_city";
    private static final String TUTORIAL_COMPLETE_TAG = "minecrafter.tutorial_complete";
    private static final double FRONTIER_DEPTH = 96.0;
    private static final double FRONTIER_DEPTH_SQUARED = FRONTIER_DEPTH * FRONTIER_DEPTH;
    private static final int BEGINNER_WILDERNESS_MAX_LEVEL = 10;
    private static final double SANCTUARY_MIN_X = -285.0;
    private static final double SANCTUARY_MAX_X = -131.0;
    private static final double SANCTUARY_MIN_Z = -285.0;
    private static final double SANCTUARY_MAX_Z = -131.0;
    private static final double WILD_AGGRO_RADIUS = 12.0;
    private static final double AUTO_BATTLE_RADIUS_SQUARED = 3.0 * 3.0;
    private static final int AGGRO_SCAN_INTERVAL_TICKS = 10;
    private static final int FAILED_BATTLE_COOLDOWN_TICKS = 40;
    private static final Map<UUID, Long> NEXT_BATTLE_ATTEMPT = new HashMap<>();

    @Override
    public void onInitialize() {
        CobblemonEvents.POKEMON_FAINTED.subscribe((Consumer<com.cobblemon.mod.common.api.events.pokemon.PokemonFaintedEvent>) event -> {
            ServerPlayer owner = event.getPokemon().getOwnerPlayer();
            if (owner == null || owner.getServer() == null) {
                return;
            }

            // Defer until Cobblemon has finished updating every party member for this faint.
            owner.getServer().execute(() -> killIfPartyIsExhausted(owner));
        });

        CobblemonEvents.STARTER_CHOSEN.subscribe((Consumer<StarterChosenEvent>) event ->
            event.getPlayer().addTag(STARTER_UNLOCKED_TAG)
        );

        CobblemonEvents.POKEMON_ENTITY_SPAWN.subscribe((Consumer<SpawnEvent<PokemonEntity>>)
            MinecrafterRules::applyWildSpawnRules
        );

        ServerTickEvents.END_SERVER_TICK.register(server -> {
            removeWildPokemonFromSafeZone(server.overworld());
            updateAggressiveWildPokemon(server.overworld());
            server.getPlayerList().getPlayers().forEach(player -> {
                enforceStarterLock(player);
                updateTutorial(player);
                displayZoneLabel(player);
            });
        });
    }

    private static void updateAggressiveWildPokemon(ServerLevel level) {
        long gameTime = level.getGameTime();
        if (gameTime % AGGRO_SCAN_INTERVAL_TICKS != 0) {
            return;
        }

        level.players().forEach(player -> {
            if (!player.isAlive() || player.isCreative() || player.isSpectator()
                || !player.getTags().contains(STARTER_UNLOCKED_TAG)
                || isInsideSanctuary(player.getX(), player.getZ())) {
                return;
            }

            level.getEntitiesOfClass(
                PokemonEntity.class,
                player.getBoundingBox().inflate(WILD_AGGRO_RADIUS),
                entity -> entity.getPokemon().isWild()
                    && !entity.isBattling()
                    && !entity.isBusy()
                    && entity.getTicksLived() >= 40
                    && !isInsideSanctuary(entity.getX(), entity.getZ())
            ).stream().min((first, second) -> Double.compare(
                first.distanceToSqr(player),
                second.distanceToSqr(player)
            )).ifPresent(entity -> {
                double distanceSquared = entity.distanceToSqr(player);
                if (distanceSquared <= AUTO_BATTLE_RADIUS_SQUARED
                    && gameTime >= NEXT_BATTLE_ATTEMPT.getOrDefault(entity.getUUID(), 0L)) {
                    if (!entity.forceBattle(player)) {
                        NEXT_BATTLE_ATTEMPT.put(
                            entity.getUUID(),
                            gameTime + FAILED_BATTLE_COOLDOWN_TICKS
                        );
                    }
                    return;
                }

                entity.getNavigation().moveTo(player, 1.2);
            });
        });

        NEXT_BATTLE_ATTEMPT.entrySet().removeIf(entry ->
            entry.getValue() + 200 < gameTime
        );
    }

    private static void applyWildSpawnRules(SpawnEvent<PokemonEntity> event) {
        PokemonEntity entity = event.getEntity();
        Pokemon pokemon = entity.getPokemon();
        if (!pokemon.isWild()
            || !event.getSpawnablePosition().getWorld().dimension().equals(Level.OVERWORLD)) {
            return;
        }

        // Cobblemon fires this event before the entity's final coordinates are guaranteed.
        // Its SpawnablePosition is the authoritative location selected by the spawner.
        BlockPos spawnPosition = event.getSpawnablePosition().getPosition();
        if (isInsideSanctuary(spawnPosition.getX(), spawnPosition.getZ())) {
            event.cancel();
            return;
        }

        if (distanceSquaredFromSanctuary(spawnPosition.getX(), spawnPosition.getZ())
                <= FRONTIER_DEPTH_SQUARED
            && pokemon.getLevel() > BEGINNER_WILDERNESS_MAX_LEVEL) {
            pokemon.setLevel(BEGINNER_WILDERNESS_MAX_LEVEL);
        }
    }

    private static void displayZoneLabel(ServerPlayer player) {
        // The introductory objective owns the action bar until starter acquisition is complete.
        if (!player.getTags().contains(STARTER_UNLOCKED_TAG)) {
            return;
        }

        String label;
        if (!player.level().dimension().equals(Level.OVERWORLD)) {
            label = "\u00a7c[ DANGER ZONE ]";
        } else if (isInsideSanctuary(player.getX(), player.getZ())) {
            label = "\u00a7a[ SANCTUARY ]";
        } else {
            label = distanceSquaredFromSanctuary(player.getX(), player.getZ())
                    <= FRONTIER_DEPTH_SQUARED
                ? "\u00a7e[ FRONTIER ]"
                : "\u00a7c[ WILDERNESS ]";
        }

        if (!player.getTags().contains(TUTORIAL_LEFT_CITY_TAG)) {
            label += " \u00a77| \u00a76Objective: Leave the city through a gate";
        } else if (!player.getTags().contains(TUTORIAL_COMPLETE_TAG)) {
            label += " \u00a77| \u00a76Objective: Return safely to the city";
        }

        player.displayClientMessage(Component.literal(label), true);
    }

    private static void updateTutorial(ServerPlayer player) {
        if (!player.getTags().contains(STARTER_UNLOCKED_TAG)
            || player.getTags().contains(TUTORIAL_COMPLETE_TAG)
            || !player.level().dimension().equals(Level.OVERWORLD)) {
            return;
        }

        boolean insideCityWalls = isInsideSanctuary(player.getX(), player.getZ());

        if (!player.getTags().contains(TUTORIAL_LEFT_CITY_TAG) && !insideCityWalls) {
            player.addTag(TUTORIAL_LEFT_CITY_TAG);
            player.sendSystemMessage(Component.literal(
                "\u00a7eObjective updated: Explore the frontier, then return safely to the city."
            ));
        } else if (player.getTags().contains(TUTORIAL_LEFT_CITY_TAG) && insideCityWalls) {
            player.addTag(TUTORIAL_COMPLETE_TAG);
            player.sendSystemMessage(Component.literal(
                "\u00a7aTutorial complete: You earned a starter, left the city, and returned safely."
            ));
        }
    }

    private static boolean isInsideSanctuary(double x, double z) {
        return x >= SANCTUARY_MIN_X && x <= SANCTUARY_MAX_X
            && z >= SANCTUARY_MIN_Z && z <= SANCTUARY_MAX_Z;
    }

    private static double distanceSquaredFromSanctuary(double x, double z) {
        double deltaX = Math.max(Math.max(SANCTUARY_MIN_X - x, 0.0), x - SANCTUARY_MAX_X);
        double deltaZ = Math.max(Math.max(SANCTUARY_MIN_Z - z, 0.0), z - SANCTUARY_MAX_Z);
        return deltaX * deltaX + deltaZ * deltaZ;
    }

    private static void removeWildPokemonFromSafeZone(ServerLevel level) {
        AABB searchArea = new AABB(
            SANCTUARY_MIN_X,
            level.getMinBuildHeight(),
            SANCTUARY_MIN_Z,
            SANCTUARY_MAX_X + 1.0,
            level.getMaxBuildHeight(),
            SANCTUARY_MAX_Z + 1.0
        );

        level.getEntitiesOfClass(PokemonEntity.class, searchArea, entity -> {
            // Let a newly created entity exist for two ticks so clients receive its spawn
            // before its removal. Removing it in the creation tick can leave a visual ghost.
            if (!entity.getPokemon().isWild() || entity.getTicksLived() < 2) {
                return false;
            }

            return isInsideSanctuary(entity.getX(), entity.getZ());
        }).forEach(PokemonEntity::discard);
    }

    private static void enforceStarterLock(ServerPlayer player) {
        if (player.getTags().contains(STARTER_UNLOCKED_TAG)
            || player.getTags().contains(STARTER_PROMPTED_TAG)) {
            return;
        }

        GeneralPlayerData data = Cobblemon.INSTANCE.getPlayerDataManager().getGenericData(player);
        if (data.getStarterSelected() || data.getStarterLocked()) {
            return;
        }

        data.setStarterLocked(true);
        data.sendToPlayer(player);
        Cobblemon.INSTANCE.getPlayerDataManager().saveSingle(
            data,
            PlayerInstancedDataStoreTypes.INSTANCE.getGENERAL()
        );
    }

    private static void killIfPartyIsExhausted(ServerPlayer player) {
        if (!player.isAlive()) {
            return;
        }

        PlayerPartyStore party = Cobblemon.INSTANCE.getStorage().getParty(player);
        boolean hasPokemon = false;

        for (Pokemon pokemon : party) {
            hasPokemon = true;
            if (!pokemon.isFainted()) {
                return;
            }
        }

        // An empty party belongs to pre-starter gameplay and must not cause a death loop.
        if (hasPokemon) {
            player.kill();
        }
    }
}
