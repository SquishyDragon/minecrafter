# Mark players inside the courtyard plus its 10-block square safety buffer.
tag @a remove minecrafter.spawn_inside

# Introduce the starter objective once, and open Cobblemon's selector at the terminal.
execute as @a[tag=!minecrafter.starter_unlocked,tag=!minecrafter.starter_instructed] run function minecrafter:starter_intro
execute as @a[tag=!minecrafter.starter_unlocked] run title @s actionbar {"text":"Objective: Step onto the gold plate to choose your starter Pokémon","color":"gold"}
execute in minecraft:overworld positioned -160 70 -168 as @a[distance=..1.25,tag=!minecrafter.starter_unlocked,tag=!minecrafter.starter_prompted] run function minecrafter:starter_prompt
execute in minecraft:overworld positioned -160 70 -168 as @a[distance=2..,tag=!minecrafter.starter_unlocked] run tag @s remove minecrafter.starter_prompted
execute in minecraft:overworld positioned -182 -64 -182 run tag @a[dx=44,dy=383,dz=44] add minecrafter.spawn_inside
tag @a[tag=minecrafter.spawn_inside,gamemode=survival] add minecrafter.spawn_protected
gamemode adventure @a[tag=minecrafter.spawn_protected,gamemode=survival]

# Restore Survival after a protected player leaves the buffered area.
gamemode survival @a[tag=minecrafter.spawn_protected,tag=!minecrafter.spawn_inside,gamemode=adventure]
tag @a[tag=minecrafter.spawn_protected,tag=!minecrafter.spawn_inside] remove minecrafter.spawn_protected

# Make the buffered spawn area safe without changing wilderness difficulty.
effect give @a[tag=minecrafter.spawn_protected] minecraft:resistance 2 4 true
effect give @a[tag=minecrafter.spawn_protected] minecraft:regeneration 2 1 true
tag @a remove minecrafter.spawn_inside
