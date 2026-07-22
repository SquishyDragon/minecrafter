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
import net.minecraft.world.level.Level;
import net.minecraft.server.level.ServerPlayer;

import java.util.function.Consumer;

public final class MinecrafterRules implements ModInitializer {
    private static final String STARTER_UNLOCKED_TAG = "minecrafter.starter_unlocked";
    private static final String STARTER_PROMPTED_TAG = "minecrafter.starter_prompted";
    private static final double BEGINNER_WILDERNESS_RADIUS = 128.0;
    private static final double BEGINNER_WILDERNESS_RADIUS_SQUARED =
        BEGINNER_WILDERNESS_RADIUS * BEGINNER_WILDERNESS_RADIUS;
    private static final int BEGINNER_WILDERNESS_MAX_LEVEL = 10;
    private static final double SAFE_ZONE_BOUNDARY = 22.0;
    private static final double CITY_CENTER_X = -160.0;
    private static final double CITY_CENTER_Z = -160.0;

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

        ServerTickEvents.END_SERVER_TICK.register(server ->
            server.getPlayerList().getPlayers().forEach(player -> {
                enforceStarterLock(player);
                displayZoneLabel(player);
            })
        );
    }

    private static void applyWildSpawnRules(SpawnEvent<PokemonEntity> event) {
        PokemonEntity entity = event.getEntity();
        Pokemon pokemon = entity.getPokemon();
        if (!pokemon.isWild() || !entity.level().dimension().equals(Level.OVERWORLD)) {
            return;
        }

        double relativeX = entity.getX() - CITY_CENTER_X;
        double relativeZ = entity.getZ() - CITY_CENTER_Z;
        if (isInsideSafeZone(relativeX, relativeZ)) {
            event.cancel();
            return;
        }

        double distanceSquared = relativeX * relativeX + relativeZ * relativeZ;
        if (distanceSquared <= BEGINNER_WILDERNESS_RADIUS_SQUARED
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
        } else if (isInsideSafeZone(
            player.getX() - CITY_CENTER_X,
            player.getZ() - CITY_CENTER_Z
        )) {
            label = "\u00a7a[ SAFE ZONE ]";
        } else {
            double relativeX = player.getX() - CITY_CENTER_X;
            double relativeZ = player.getZ() - CITY_CENTER_Z;
            double distanceSquared = relativeX * relativeX + relativeZ * relativeZ;
            label = distanceSquared <= BEGINNER_WILDERNESS_RADIUS_SQUARED
                ? "\u00a7e[ BEGINNER ZONE ]"
                : "\u00a7c[ DANGER ZONE ]";
        }

        player.displayClientMessage(Component.literal(label), true);
    }

    private static boolean isInsideSafeZone(double relativeX, double relativeZ) {
        return Math.abs(relativeX) <= SAFE_ZONE_BOUNDARY
            && Math.abs(relativeZ) <= SAFE_ZONE_BOUNDARY;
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
