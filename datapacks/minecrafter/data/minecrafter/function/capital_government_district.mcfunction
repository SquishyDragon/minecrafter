# Mission 206 Government District, x=-284..-230 z=-186..-132.

# Maintained district ground and formal east-west government avenue.
fill -284 70 -186 -230 70 -132 minecraft:dirt_path
fill -284 68 -162 -226 69 -156 minecraft:stone
fill -284 70 -162 -226 70 -156 minecraft:stone_bricks
fill -284 70 -160 -226 70 -158 minecraft:polished_andesite
setblock -276 70 -159 minecraft:cut_copper
setblock -252 70 -159 minecraft:cut_copper
setblock -232 70 -159 minecraft:cut_copper

# Command Hall, northeast: dominant civic landmark facing the avenue.
fill -258 68 -155 -232 69 -133 minecraft:stone
fill -258 70 -155 -232 70 -133 minecraft:polished_deepslate
fill -258 71 -155 -232 80 -133 minecraft:stone_bricks
fill -257 71 -154 -233 79 -134 minecraft:air
fill -258 71 -155 -258 80 -155 minecraft:deepslate_bricks
fill -232 71 -155 -232 80 -155 minecraft:deepslate_bricks
fill -258 71 -133 -258 80 -133 minecraft:deepslate_bricks
fill -232 71 -133 -232 80 -133 minecraft:deepslate_bricks
fill -258 76 -155 -232 77 -155 minecraft:polished_deepslate
fill -258 76 -133 -232 77 -133 minecraft:polished_deepslate
fill -259 81 -156 -231 81 -132 minecraft:deepslate_tile_slab[type=bottom]
fill -249 82 -149 -241 85 -139 minecraft:cut_copper
fill -248 83 -148 -242 84 -140 minecraft:air
fill -250 86 -150 -240 86 -138 minecraft:oxidized_cut_copper_slab[type=bottom]
setblock -245 87 -144 minecraft:lantern

# Command Hall entrance, windows, council floor, and future command positions.
fill -247 71 -155 -243 74 -155 minecraft:air
setblock -247 71 -155 minecraft:dark_oak_door[facing=south,half=lower,hinge=left]
setblock -247 72 -155 minecraft:dark_oak_door[facing=south,half=upper,hinge=left]
setblock -243 71 -155 minecraft:dark_oak_door[facing=south,half=lower,hinge=right]
setblock -243 72 -155 minecraft:dark_oak_door[facing=south,half=upper,hinge=right]
setblock -249 72 -155 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"COMMAND","color":"dark_red"}','{"text":"HALL","color":"dark_red"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}
fill -255 72 -155 -251 74 -155 minecraft:glass_pane
fill -239 72 -155 -235 74 -155 minecraft:glass_pane
fill -255 72 -133 -251 74 -133 minecraft:glass_pane
fill -239 72 -133 -235 74 -133 minecraft:glass_pane
fill -254 71 -150 -236 71 -138 minecraft:dark_oak_planks
fill -252 72 -148 -238 72 -140 minecraft:spruce_planks
fill -249 73 -145 -241 73 -142 minecraft:polished_andesite
setblock -245 74 -142 minecraft:red_carpet
setblock -248 72 -150 minecraft:red_carpet
setblock -242 72 -150 minecraft:red_carpet
setblock -255 78 -144 minecraft:lantern[hanging=true]
setblock -235 78 -144 minecraft:lantern[hanging=true]
setblock -245 78 -151 minecraft:lantern[hanging=true]
setblock -245 73 -141 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"CAPITAL COMMAND","color":"dark_red"}','{"text":"Council positions","color":"black"}','{"text":"reserved for later","color":"gray"}','{"text":"","color":"black"}']}}

# Administrative archive, southeast.
fill -258 68 -186 -232 69 -163 minecraft:stone
fill -258 70 -186 -232 70 -163 minecraft:smooth_stone
fill -258 71 -186 -232 77 -163 minecraft:stone_bricks
fill -257 71 -185 -233 76 -164 minecraft:air
fill -258 74 -186 -232 75 -186 minecraft:dark_oak_planks
fill -258 74 -163 -232 75 -163 minecraft:dark_oak_planks
fill -259 78 -187 -231 78 -162 minecraft:dark_oak_slab[type=bottom]
fill -247 71 -163 -243 73 -163 minecraft:air
setblock -247 71 -163 minecraft:spruce_door[facing=north,half=lower,hinge=left]
setblock -247 72 -163 minecraft:spruce_door[facing=north,half=upper,hinge=left]
setblock -243 71 -163 minecraft:spruce_door[facing=north,half=lower,hinge=right]
setblock -243 72 -163 minecraft:spruce_door[facing=north,half=upper,hinge=right]
setblock -241 72 -163 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"ADMINISTRATIVE","color":"dark_blue"}','{"text":"ARCHIVE","color":"dark_blue"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}
fill -255 72 -163 -251 73 -163 minecraft:glass_pane
fill -239 72 -163 -235 73 -163 minecraft:glass_pane
fill -255 72 -186 -251 73 -186 minecraft:glass_pane
fill -239 72 -186 -235 73 -186 minecraft:glass_pane
fill -255 71 -182 -252 75 -166 minecraft:bookshelf
fill -238 71 -182 -235 75 -166 minecraft:bookshelf
fill -249 71 -182 -241 72 -180 minecraft:dark_oak_planks
fill -249 71 -174 -241 72 -172 minecraft:dark_oak_planks
fill -249 71 -166 -241 72 -164 minecraft:dark_oak_planks
setblock -245 76 -181 minecraft:lantern[hanging=true]
setblock -245 76 -173 minecraft:lantern[hanging=true]
setblock -245 76 -166 minecraft:lantern[hanging=true]
setblock -245 73 -180 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"CITY RECORDS","color":"dark_blue"}','{"text":"Administrative use","color":"black"}','{"text":"Systems later","color":"gray"}','{"text":"","color":"black"}']}}

# Barracks, southwest, with empty bunk frames and equipment racks.
fill -283 68 -186 -261 69 -163 minecraft:stone
fill -283 70 -186 -261 70 -163 minecraft:deepslate_bricks
fill -283 71 -186 -261 77 -163 minecraft:stone_bricks
fill -282 71 -185 -262 76 -164 minecraft:air
fill -283 74 -186 -261 75 -186 minecraft:polished_deepslate
fill -283 74 -163 -261 75 -163 minecraft:polished_deepslate
fill -284 78 -187 -260 78 -162 minecraft:deepslate_tile_slab[type=bottom]
fill -274 71 -163 -270 73 -163 minecraft:air
setblock -274 71 -163 minecraft:iron_door[facing=north,half=lower,hinge=left]
setblock -274 72 -163 minecraft:iron_door[facing=north,half=upper,hinge=left]
setblock -270 71 -163 minecraft:iron_door[facing=north,half=lower,hinge=right]
setblock -270 72 -163 minecraft:iron_door[facing=north,half=upper,hinge=right]
setblock -268 72 -163 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"CAPITAL","color":"dark_red"}','{"text":"BARRACKS","color":"dark_red"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}
fill -280 72 -163 -277 73 -163 minecraft:iron_bars
fill -267 72 -163 -264 73 -163 minecraft:iron_bars
fill -280 72 -186 -277 73 -186 minecraft:iron_bars
fill -267 72 -186 -264 73 -186 minecraft:iron_bars
fill -280 71 -182 -276 72 -180 minecraft:spruce_planks
fill -268 71 -182 -264 72 -180 minecraft:spruce_planks
fill -280 71 -175 -276 72 -173 minecraft:spruce_planks
fill -268 71 -175 -264 72 -173 minecraft:spruce_planks
fill -280 71 -168 -276 72 -166 minecraft:spruce_planks
fill -268 71 -168 -264 72 -166 minecraft:spruce_planks
fill -273 71 -182 -271 74 -166 minecraft:barrel[facing=up]
setblock -280 76 -174 minecraft:lantern[hanging=true]
setblock -264 76 -174 minecraft:lantern[hanging=true]
setblock -272 76 -183 minecraft:lantern[hanging=true]

# Guard mustering yard and compact watch platform, northwest.
fill -283 68 -155 -261 69 -133 minecraft:stone
fill -283 70 -155 -261 70 -133 minecraft:packed_mud
fill -283 71 -155 -261 71 -155 minecraft:deepslate_brick_wall
fill -283 71 -133 -261 71 -133 minecraft:deepslate_brick_wall
fill -283 71 -155 -283 71 -133 minecraft:deepslate_brick_wall
fill -261 71 -155 -261 71 -150 minecraft:deepslate_brick_wall
fill -261 71 -146 -261 71 -133 minecraft:deepslate_brick_wall
fill -261 71 -149 -261 71 -147 minecraft:air
setblock -261 71 -149 minecraft:dark_oak_fence_gate[facing=east]
setblock -261 71 -148 minecraft:dark_oak_fence_gate[facing=east]
setblock -261 71 -147 minecraft:dark_oak_fence_gate[facing=east]
fill -280 71 -152 -276 73 -136 minecraft:barrel[facing=up]
fill -268 71 -152 -264 72 -149 minecraft:hay_block
setblock -272 71 -144 minecraft:red_carpet
setblock -272 71 -140 minecraft:white_carpet
setblock -272 71 -136 minecraft:red_carpet
fill -282 71 -140 -278 77 -136 minecraft:deepslate_bricks
fill -281 72 -139 -279 76 -137 minecraft:air
fill -283 78 -141 -277 78 -135 minecraft:deepslate_tiles
setblock -280 79 -138 minecraft:lantern
setblock -261 72 -151 minecraft:spruce_wall_sign[facing=east]{front_text:{messages:['{"text":"MUSTERING YARD","color":"dark_red"}','{"text":"Guard training","color":"black"}','{"text":"Future patrols","color":"gray"}','{"text":"","color":"black"}']}}

# Avenue lamps and east-side district marker.
setblock -276 71 -159 minecraft:deepslate_brick_wall
setblock -276 72 -159 minecraft:deepslate_brick_wall
setblock -276 73 -159 minecraft:lantern
setblock -252 71 -159 minecraft:deepslate_brick_wall
setblock -252 72 -159 minecraft:deepslate_brick_wall
setblock -252 73 -159 minecraft:lantern
setblock -232 71 -159 minecraft:deepslate_brick_wall
setblock -232 72 -159 minecraft:deepslate_brick_wall
setblock -232 73 -159 minecraft:lantern
setblock -230 72 -159 minecraft:spruce_wall_sign[facing=east]{front_text:{messages:['{"text":"GOVERNMENT","color":"dark_red"}','{"text":"Command: north","color":"black"}','{"text":"Admin: south","color":"dark_blue"}','{"text":"Barracks: west","color":"dark_gray"}']}}
tellraw @a {"text":"Mission 206 Government District constructed.","color":"green"}
