# Mission 207 Residential District.
fill -186 70 -244 -132 70 -230 minecraft:dirt_path
fill -149 70 -284 -132 70 -230 minecraft:dirt_path
fill -186 70 -231 -132 70 -228 minecraft:packed_mud

# Three modular row houses.
function minecrafter:capital_row_house {x1:-186,x2:-174,ix1:-185,ix2:-175,doorx:-180,win1:-184,win2:-182,back1:-184,back2:-176,roof1:-187,roof2:-173,signx:-178,lampx:-180}
function minecrafter:capital_row_house {x1:-172,x2:-160,ix1:-171,ix2:-161,doorx:-166,win1:-170,win2:-168,back1:-170,back2:-162,roof1:-173,roof2:-159,signx:-164,lampx:-166}
function minecrafter:capital_row_house {x1:-158,x2:-146,ix1:-157,ix2:-147,doorx:-152,win1:-156,win2:-154,back1:-156,back2:-148,roof1:-159,roof2:-145,signx:-150,lampx:-152}
fill -184 71 -231 -182 71 -231 minecraft:oak_leaves[persistent=true]
setblock -183 72 -231 minecraft:poppy
setblock -169 71 -230 minecraft:flower_pot
fill -156 71 -231 -154 71 -231 minecraft:oak_leaves[persistent=true]
setblock -155 72 -231 minecraft:blue_orchid
# Shared stoops, awnings, and street trees make the row read as a neighborhood.
fill -183 73 -231 -177 73 -231 minecraft:dark_oak_slab[type=top]
fill -169 73 -231 -163 73 -231 minecraft:spruce_slab[type=top]
fill -155 73 -231 -149 73 -231 minecraft:dark_oak_slab[type=top]
setblock -186 71 -229 minecraft:oak_log[axis=y]
fill -186 72 -229 -186 74 -229 minecraft:oak_log[axis=y]
fill -188 75 -231 -184 77 -227 minecraft:oak_leaves[persistent=true]
setblock -146 71 -229 minecraft:oak_log[axis=y]
fill -146 72 -229 -146 74 -229 minecraft:oak_log[axis=y]
fill -148 75 -231 -144 77 -227 minecraft:oak_leaves[persistent=true]
setblock -176 71 -240 minecraft:spruce_stairs[facing=east]
setblock -162 71 -240 minecraft:spruce_stairs[facing=west]
setblock -148 71 -240 minecraft:spruce_stairs[facing=east]

# Shared yard and reserved fourth lot.
fill -184 70 -247 -148 70 -246 minecraft:packed_mud
setblock -181 71 -246 minecraft:oak_fence
setblock -177 71 -246 minecraft:oak_fence
fill -180 72 -246 -178 72 -246 minecraft:white_carpet
setblock -166 71 -246 minecraft:barrel[facing=up]
setblock -163 71 -246 minecraft:cauldron
setblock -151 71 -246 minecraft:composter[level=5]
fill -144 70 -244 -132 70 -232 minecraft:coarse_dirt
fill -144 71 -244 -132 71 -244 minecraft:oak_fence
fill -144 71 -232 -132 71 -232 minecraft:oak_fence
fill -144 71 -244 -144 71 -232 minecraft:oak_fence
fill -132 71 -244 -132 71 -232 minecraft:oak_fence
setblock -138 71 -238 minecraft:yellow_concrete
setblock -138 72 -238 minecraft:spruce_sign[rotation=8]{front_text:{messages:['{"text":"RESERVED LOT","color":"gold"}','{"text":"Future housing","color":"dark_green"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}

# The Last Lantern Inn.
fill -149 68 -283 -133 69 -264 minecraft:stone
fill -149 70 -283 -133 70 -264 minecraft:stone_bricks
fill -149 71 -283 -133 80 -264 minecraft:dark_oak_planks
fill -148 71 -282 -134 79 -265 minecraft:air
fill -149 75 -283 -133 75 -264 minecraft:spruce_planks
fill -148 75 -282 -134 75 -265 minecraft:oak_planks
fill -148 76 -282 -134 79 -265 minecraft:air
fill -150 81 -284 -132 81 -263 minecraft:dark_oak_slab[type=bottom]
fill -149 71 -276 -149 73 -272 minecraft:air
setblock -149 71 -275 minecraft:dark_oak_door[facing=west,half=lower,hinge=left]
setblock -149 72 -275 minecraft:dark_oak_door[facing=west,half=upper,hinge=left]
setblock -149 71 -273 minecraft:dark_oak_door[facing=west,half=lower,hinge=right]
setblock -149 72 -273 minecraft:dark_oak_door[facing=west,half=upper,hinge=right]
setblock -149 72 -277 minecraft:spruce_wall_sign[facing=west]{front_text:{messages:['{"text":"THE LAST","color":"gold"}','{"text":"LANTERN INN","color":"gold"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}
fill -149 72 -281 -149 73 -279 minecraft:glass_pane
fill -149 72 -269 -149 73 -267 minecraft:glass_pane
fill -133 72 -280 -133 73 -267 minecraft:glass_pane
fill -146 71 -280 -136 72 -278 minecraft:spruce_planks
fill -146 71 -268 -136 72 -266 minecraft:spruce_planks
fill -146 76 -280 -136 76 -278 minecraft:spruce_planks
fill -146 76 -268 -136 76 -266 minecraft:spruce_planks
setblock -141 79 -280 minecraft:lantern[hanging=true]
setblock -141 79 -267 minecraft:lantern[hanging=true]
setblock -141 72 -278 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"INN SHELL","color":"gold"}','{"text":"Lodging systems","color":"black"}','{"text":"reserved for later","color":"gray"}','{"text":"","color":"black"}']}}

# Blacksmith and crafts workshop.
fill -149 68 -260 -133 69 -246 minecraft:stone
fill -149 70 -260 -133 70 -246 minecraft:deepslate_bricks
fill -149 71 -260 -133 76 -246 minecraft:stone_bricks
fill -148 71 -259 -134 75 -247 minecraft:air
fill -150 77 -261 -132 77 -245 minecraft:deepslate_tile_slab[type=bottom]
fill -149 71 -255 -149 73 -251 minecraft:air
setblock -149 71 -254 minecraft:iron_door[facing=west,half=lower,hinge=left]
setblock -149 72 -254 minecraft:iron_door[facing=west,half=upper,hinge=left]
setblock -149 71 -252 minecraft:iron_door[facing=west,half=lower,hinge=right]
setblock -149 72 -252 minecraft:iron_door[facing=west,half=upper,hinge=right]
setblock -149 72 -256 minecraft:spruce_wall_sign[facing=west]{front_text:{messages:['{"text":"BLACKSMITH","color":"dark_gray"}','{"text":"& CRAFTS","color":"dark_red"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}
fill -149 72 -259 -149 73 -257 minecraft:iron_bars
fill -149 72 -249 -149 73 -247 minecraft:iron_bars
fill -145 71 -257 -141 72 -255 minecraft:polished_deepslate
setblock -143 73 -256 minecraft:anvil[facing=north]
fill -138 71 -258 -135 73 -255 minecraft:bricks
setblock -136 74 -256 minecraft:campfire[lit=true]
fill -146 71 -250 -136 73 -248 minecraft:barrel[facing=up]
setblock -141 75 -253 minecraft:lantern[hanging=true]
setblock -143 73 -249 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"WORKSHOP SHELL","color":"dark_gray"}','{"text":"Crafting services","color":"black"}','{"text":"reserved for later","color":"gray"}','{"text":"","color":"black"}']}}

setblock -180 71 -229 minecraft:oak_fence
setblock -180 72 -229 minecraft:lantern
setblock -166 71 -229 minecraft:oak_fence
setblock -166 72 -229 minecraft:lantern
setblock -152 71 -229 minecraft:oak_fence
setblock -152 72 -229 minecraft:lantern
tellraw @a {"text":"Mission 207 Residential District constructed.","color":"green"}
