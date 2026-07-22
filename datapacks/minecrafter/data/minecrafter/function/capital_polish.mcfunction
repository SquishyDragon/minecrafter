# Mission 213 conservative polish: remove temporary markers and close lighting seams.
kill @e[type=minecraft:armor_stand,tag=minecrafter.layout_marker]
setblock -228 71 -186 minecraft:deepslate_brick_wall
setblock -228 72 -186 minecraft:lantern
setblock -188 71 -186 minecraft:deepslate_brick_wall
setblock -188 72 -186 minecraft:lantern
setblock -188 71 -228 minecraft:deepslate_brick_wall
setblock -188 72 -228 minecraft:lantern
setblock -228 71 -228 minecraft:deepslate_brick_wall
setblock -228 72 -228 minecraft:lantern
setblock -208 71 -226 minecraft:spruce_sign[rotation=8]{front_text:{messages:['{"text":"CAPITAL PLAZA","color":"gold"}','{"text":"North: Research","color":"dark_aqua"}','{"text":"South: Gate","color":"dark_red"}','{"text":"Services east","color":"dark_green"}']}}
tellraw @a {"text":"Mission 213 capital polish applied.","color":"green"}
