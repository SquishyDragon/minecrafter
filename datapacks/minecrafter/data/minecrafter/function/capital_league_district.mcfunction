# Mission 210 League and Training District.
fill -284 70 -284 -230 70 -190 minecraft:dirt_path

# Champion Stadium outer shell and stepped spectator bowl.
fill -282 68 -282 -234 69 -240 minecraft:stone
fill -282 70 -282 -234 76 -240 minecraft:stone_bricks
fill -280 71 -280 -236 75 -242 minecraft:air
fill -278 71 -278 -238 71 -244 minecraft:polished_andesite
fill -276 72 -276 -240 72 -246 minecraft:quartz_stairs[facing=south]
fill -274 73 -274 -242 73 -248 minecraft:quartz_stairs[facing=south]
fill -272 74 -272 -244 74 -250 minecraft:quartz_stairs[facing=south]
fill -270 70 -270 -246 70 -252 minecraft:grass_block
fill -268 70 -266 -248 70 -256 minecraft:packed_mud
fill -266 70 -264 -250 70 -258 minecraft:polished_deepslate
fill -264 70 -262 -252 70 -260 minecraft:white_concrete
setblock -258 70 -261 minecraft:gold_block
fill -283 77 -283 -233 77 -239 minecraft:deepslate_tile_slab[type=bottom]

# Stadium gate, signage, and champion dais.
fill -261 71 -282 -255 75 -282 minecraft:air
setblock -263 73 -282 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"CHAMPION","color":"gold"}','{"text":"STADIUM","color":"dark_red"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}
fill -261 76 -282 -255 78 -282 minecraft:cut_copper
setblock -258 79 -282 minecraft:lantern
fill -263 71 -260 -253 72 -258 minecraft:polished_deepslate
setblock -258 73 -259 minecraft:yellow_carpet
setblock -258 74 -258 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"CHAMPION DAIS","color":"gold"}','{"text":"Battle systems","color":"black"}','{"text":"reserved for later","color":"gray"}','{"text":"","color":"black"}']}}

# Elite Hall on the northwestern frontage.
fill -282 68 -236 -258 69 -192 minecraft:stone
fill -282 70 -236 -258 70 -192 minecraft:polished_deepslate
fill -282 71 -236 -258 79 -192 minecraft:deepslate_bricks
fill -281 71 -235 -259 78 -193 minecraft:air
fill -283 80 -237 -257 80 -191 minecraft:deepslate_tile_slab[type=bottom]
fill -272 71 -192 -268 74 -192 minecraft:air
setblock -274 72 -192 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"ELITE HALL","color":"dark_purple"}','{"text":"Opponent chambers","color":"black"}','{"text":"reserved for later","color":"gray"}','{"text":"","color":"black"}']}}
fill -279 71 -232 -261 71 -226 minecraft:red_carpet
fill -279 71 -222 -261 71 -216 minecraft:blue_carpet
fill -279 71 -212 -261 71 -206 minecraft:green_carpet
fill -279 71 -202 -261 71 -196 minecraft:yellow_carpet
setblock -270 72 -229 minecraft:purple_carpet
setblock -270 72 -219 minecraft:purple_carpet
setblock -270 72 -209 minecraft:purple_carpet
setblock -270 72 -199 minecraft:purple_carpet

# Public training grounds and four reserved gym plots.
fill -256 68 -236 -230 69 -192 minecraft:stone
fill -256 70 -236 -230 70 -192 minecraft:packed_mud
fill -256 71 -236 -230 71 -236 minecraft:spruce_fence
fill -256 71 -192 -230 71 -192 minecraft:spruce_fence
fill -256 71 -236 -256 71 -192 minecraft:spruce_fence
fill -230 71 -236 -230 71 -192 minecraft:spruce_fence
fill -244 71 -236 -242 71 -236 minecraft:air
setblock -244 71 -236 minecraft:spruce_fence_gate[facing=north]
setblock -243 71 -236 minecraft:spruce_fence_gate[facing=north]
setblock -242 71 -236 minecraft:spruce_fence_gate[facing=north]
fill -253 70 -233 -246 70 -218 minecraft:red_concrete
fill -240 70 -233 -233 70 -218 minecraft:blue_concrete
fill -253 70 -214 -246 70 -196 minecraft:green_concrete
fill -240 70 -214 -233 70 -196 minecraft:yellow_concrete
setblock -249 71 -225 minecraft:red_carpet
setblock -236 71 -225 minecraft:blue_carpet
setblock -249 71 -205 minecraft:green_carpet
setblock -236 71 -205 minecraft:yellow_carpet
setblock -256 72 -231 minecraft:spruce_wall_sign[facing=west]{front_text:{messages:['{"text":"TRAINING CAMPUS","color":"dark_red"}','{"text":"Gyms & practice","color":"black"}','{"text":"Systems reserved","color":"gray"}','{"text":"","color":"black"}']}}

# League avenue connection to the plaza.
fill -233 68 -211 -226 69 -205 minecraft:stone
fill -233 70 -211 -226 70 -205 minecraft:polished_andesite
setblock -232 71 -208 minecraft:spruce_sign[rotation=4]{front_text:{messages:['{"text":"LEAGUE CAMPUS","color":"dark_red"}','{"text":"Stadium south","color":"gold"}','{"text":"Elite Hall west","color":"dark_purple"}','{"text":"","color":"black"}']}}
tellraw @a {"text":"Mission 210 League and Training District constructed.","color":"green"}
