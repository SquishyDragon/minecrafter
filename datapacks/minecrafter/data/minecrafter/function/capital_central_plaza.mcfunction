# Mission 203 permanent central plaza, centered at x=-208 z=-208.
kill @e[type=minecraft:armor_stand,tag=minecrafter.layout_marker]

# Civic foundation and paved square.
fill -226 68 -226 -190 69 -190 minecraft:stone
fill -226 70 -226 -190 70 -190 minecraft:stone_bricks
fill -226 70 -226 -190 70 -226 minecraft:polished_deepslate
fill -226 70 -190 -190 70 -190 minecraft:polished_deepslate
fill -226 70 -226 -226 70 -190 minecraft:polished_deepslate
fill -190 70 -226 -190 70 -190 minecraft:polished_deepslate

# Seven-block primary road axes and copper orientation studs.
fill -211 70 -226 -205 70 -190 minecraft:polished_andesite
fill -226 70 -211 -190 70 -205 minecraft:polished_andesite
fill -211 70 -211 -205 70 -205 minecraft:deepslate_tiles
setblock -208 70 -224 minecraft:cut_copper
setblock -208 70 -192 minecraft:cut_copper
setblock -224 70 -208 minecraft:cut_copper
setblock -192 70 -208 minecraft:cut_copper

# Four low garden courts keep the plaza warm without blocking circulation.
fill -223 70 -223 -214 70 -214 minecraft:moss_block
fill -202 70 -223 -193 70 -214 minecraft:moss_block
fill -223 70 -202 -214 70 -193 minecraft:moss_block
fill -202 70 -202 -193 70 -193 minecraft:moss_block
fill -222 71 -222 -215 71 -215 minecraft:oak_leaves[persistent=true]
fill -201 71 -222 -194 71 -215 minecraft:oak_leaves[persistent=true]
fill -222 71 -201 -215 71 -194 minecraft:oak_leaves[persistent=true]
fill -201 71 -201 -194 71 -194 minecraft:oak_leaves[persistent=true]
fill -221 71 -221 -216 71 -216 minecraft:air
fill -200 71 -221 -195 71 -216 minecraft:air
fill -221 71 -200 -216 71 -195 minecraft:air
fill -200 71 -200 -195 71 -195 minecraft:air
setblock -218 71 -218 minecraft:cornflower
setblock -198 71 -218 minecraft:orange_tulip
setblock -218 71 -198 minecraft:poppy
setblock -198 71 -198 minecraft:azure_bluet

# Memorial of the Last Refuge: compact roundabout and visible civic landmark.
fill -212 70 -212 -204 70 -204 minecraft:deepslate_tiles
fill -211 71 -211 -205 71 -205 minecraft:polished_deepslate
fill -210 72 -210 -206 72 -206 minecraft:stone_bricks
fill -209 73 -209 -207 77 -207 minecraft:chiseled_stone_bricks
setblock -208 78 -208 minecraft:cut_copper
setblock -208 79 -208 minecraft:soul_lantern
setblock -208 73 -205 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"THE LAST REFUGE","color":"gold"}','{"text":"We endure together","color":"dark_gray"}','{"text":"We reclaim beyond","color":"dark_green"}','{"text":"","color":"black"}']}}

# Benches facing the memorial.
setblock -216 71 -212 minecraft:spruce_stairs[facing=south,shape=straight]
setblock -215 71 -212 minecraft:spruce_stairs[facing=south,shape=straight]
setblock -201 71 -212 minecraft:spruce_stairs[facing=south,shape=straight]
setblock -200 71 -212 minecraft:spruce_stairs[facing=south,shape=straight]
setblock -216 71 -204 minecraft:spruce_stairs[facing=north,shape=straight]
setblock -215 71 -204 minecraft:spruce_stairs[facing=north,shape=straight]
setblock -201 71 -204 minecraft:spruce_stairs[facing=north,shape=straight]
setblock -200 71 -204 minecraft:spruce_stairs[facing=north,shape=straight]

# Information kiosks at the south arrival edge.
fill -220 71 -223 -214 73 -223 minecraft:dark_oak_planks
fill -202 71 -223 -196 73 -223 minecraft:dark_oak_planks
setblock -219 72 -222 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"NORTH","color":"dark_blue"}','{"text":"Research HQ","color":"black"}','{"text":"Starter Ward","color":"dark_green"}','{"text":"","color":"black"}']}}
setblock -217 72 -222 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"WEST","color":"dark_red"}','{"text":"League Campus","color":"black"}','{"text":"Training Grounds","color":"black"}','{"text":"","color":"black"}']}}
setblock -201 72 -222 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"EAST","color":"dark_aqua"}','{"text":"Core Services","color":"black"}','{"text":"Market Ward","color":"black"}','{"text":"","color":"black"}']}}
setblock -199 72 -222 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"SOUTH","color":"dark_green"}','{"text":"Adventure HQ","color":"black"}','{"text":"Primary Gate","color":"dark_red"}','{"text":"","color":"black"}']}}

# Four lantern posts and restrained copper civic accents.
setblock -224 71 -224 minecraft:deepslate_brick_wall
setblock -224 72 -224 minecraft:deepslate_brick_wall
setblock -224 73 -224 minecraft:copper_block
setblock -224 74 -224 minecraft:lantern
setblock -192 71 -224 minecraft:deepslate_brick_wall
setblock -192 72 -224 minecraft:deepslate_brick_wall
setblock -192 73 -224 minecraft:copper_block
setblock -192 74 -224 minecraft:lantern
setblock -224 71 -192 minecraft:deepslate_brick_wall
setblock -224 72 -192 minecraft:deepslate_brick_wall
setblock -224 73 -192 minecraft:copper_block
setblock -224 74 -192 minecraft:lantern
setblock -192 71 -192 minecraft:deepslate_brick_wall
setblock -192 72 -192 minecraft:deepslate_brick_wall
setblock -192 73 -192 minecraft:copper_block
setblock -192 74 -192 minecraft:lantern

# Reserved future civic-NPC positions; carpets communicate space without adding systems.
setblock -220 71 -208 minecraft:yellow_carpet
setblock -196 71 -208 minecraft:light_blue_carpet
setblock -208 71 -220 minecraft:green_carpet
setblock -208 71 -196 minecraft:red_carpet

setworldspawn -208 71 -220
tellraw @a {"text":"Mission 203 central plaza constructed.","color":"green"}
