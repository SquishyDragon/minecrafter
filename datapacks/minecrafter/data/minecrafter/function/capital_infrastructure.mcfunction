# Mission 211 citywide roads and infrastructure.
# Main departure spine, preserving the plaza and completed buildings.
fill -211 68 -284 -205 69 -227 minecraft:stone
fill -211 70 -284 -205 70 -227 minecraft:polished_andesite
fill -208 70 -284 -208 70 -227 minecraft:stone_bricks
fill -211 68 -189 -205 69 -185 minecraft:stone
fill -211 70 -189 -205 70 -185 minecraft:polished_andesite

# District connectors and maintained path seams.
fill -233 70 -211 -227 70 -205 minecraft:polished_andesite
fill -189 70 -211 -187 70 -205 minecraft:polished_andesite
fill -229 70 -162 -226 70 -156 minecraft:stone_bricks
fill -190 70 -189 -186 70 -185 minecraft:polished_andesite
fill -189 70 -188 -175 70 -174 minecraft:dirt_path
fill -190 70 -228 -187 70 -226 minecraft:dirt_path
fill -229 70 -228 -226 70 -190 minecraft:dirt_path

# Repeating civic lamp posts on the departure spine.
setblock -212 71 -276 minecraft:deepslate_brick_wall
setblock -212 72 -276 minecraft:lantern
setblock -204 71 -260 minecraft:deepslate_brick_wall
setblock -204 72 -260 minecraft:lantern
setblock -212 71 -244 minecraft:deepslate_brick_wall
setblock -212 72 -244 minecraft:lantern
setblock -204 71 -232 minecraft:deepslate_brick_wall
setblock -204 72 -232 minecraft:lantern
setblock -212 71 -186 minecraft:deepslate_brick_wall
setblock -212 72 -186 minecraft:lantern

# Cross-city wayfinding at major junctions.
setblock -204 71 -228 minecraft:spruce_sign[rotation=12]{front_text:{messages:['{"text":"NORTH: PLAZA","color":"dark_blue"}','{"text":"SOUTH: GATE","color":"dark_red"}','{"text":"EAST: ADVENTURE","color":"dark_green"}','{"text":"WEST: LEAGUE","color":"dark_purple"}']}}
setblock -188 71 -208 minecraft:spruce_sign[rotation=4]{front_text:{messages:['{"text":"CORE SERVICES","color":"dark_aqua"}','{"text":"Cobblemon Center","color":"dark_red"}','{"text":"Mart & Storage","color":"dark_green"}','{"text":"","color":"black"}']}}
setblock -228 71 -208 minecraft:spruce_sign[rotation=12]{front_text:{messages:['{"text":"LEAGUE CAMPUS","color":"dark_red"}','{"text":"Government north","color":"dark_blue"}','{"text":"Stadium south","color":"gold"}','{"text":"","color":"black"}']}}
setblock -208 71 -188 minecraft:spruce_sign[rotation=8]{front_text:{messages:['{"text":"RESEARCH HQ","color":"dark_aqua"}','{"text":"Starter Ward east","color":"dark_green"}','{"text":"Government west","color":"dark_red"}','{"text":"","color":"black"}']}}
tellraw @a {"text":"Mission 211 roads and infrastructure completed.","color":"green"}
