package dev.minecrafter.rules;

import com.cobblemon.mod.common.Cobblemon;
import com.cobblemon.mod.common.api.events.CobblemonEvents;
import com.cobblemon.mod.common.api.events.starter.StarterChosenEvent;
import com.cobblemon.mod.common.api.storage.party.PlayerPartyStore;
import com.cobblemon.mod.common.api.storage.player.GeneralPlayerData;
import com.cobblemon.mod.common.api.storage.player.PlayerInstancedDataStoreTypes;
import com.cobblemon.mod.common.pokemon.Pokemon;
import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.minecraft.server.level.ServerPlayer;

import java.util.function.Consumer;

public final class MinecrafterRules implements ModInitializer {
    private static final String STARTER_UNLOCKED_TAG = "minecrafter.starter_unlocked";
    private static final String STARTER_PROMPTED_TAG = "minecrafter.starter_prompted";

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

        ServerTickEvents.END_SERVER_TICK.register(server ->
            server.getPlayerList().getPlayers().forEach(MinecrafterRules::enforceStarterLock)
        );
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
