# DESTRUCTIVE TEST HELPER: clears party and PC, then resets the introductory objective.
pokemonrestart true
tag @s remove minecrafter.starter_unlocked
tag @s remove minecrafter.starter_prompted
tag @s remove minecrafter.starter_instructed
tp @s 0 65 0
tellraw @s [{"text":"Starter test state reset. Your party and PC were cleared.","color":"red"}]
