# Mission 208 Cobblemon Adventure HQ.
# Departure road from the primary gate approach to the west-facing entrance.
fill -208 68 -269 -185 69 -263 minecraft:stone
fill -208 70 -269 -185 70 -263 minecraft:polished_andesite
fill -208 70 -267 -185 70 -265 minecraft:stone_bricks
setblock -202 70 -266 minecraft:cut_copper
setblock -190 70 -266 minecraft:cut_copper

# Large expedition lodge shell.
fill -184 68 -281 -152 69 -249 minecraft:stone
fill -184 70 -281 -152 70 -249 minecraft:deepslate_bricks
fill -184 71 -281 -152 80 -249 minecraft:spruce_planks
fill -183 71 -280 -153 79 -250 minecraft:air
fill -184 71 -281 -184 80 -281 minecraft:stripped_dark_oak_log[axis=y]
fill -152 71 -281 -152 80 -281 minecraft:stripped_dark_oak_log[axis=y]
fill -184 71 -249 -184 80 -249 minecraft:stripped_dark_oak_log[axis=y]
fill -152 71 -249 -152 80 -249 minecraft:stripped_dark_oak_log[axis=y]
fill -184 75 -281 -152 76 -281 minecraft:polished_deepslate
fill -184 75 -249 -152 76 -249 minecraft:polished_deepslate
fill -185 81 -282 -151 81 -248 minecraft:deepslate_tile_slab[type=bottom]

# Copper observation/map tower.
fill -174 81 -275 -162 87 -263 minecraft:cut_copper
fill -173 82 -274 -163 86 -264 minecraft:air
fill -175 88 -276 -161 88 -262 minecraft:oxidized_cut_copper_slab[type=bottom]
setblock -168 89 -269 minecraft:lantern

# West-facing gate-side entrance and exterior identity.
fill -184 71 -269 -184 74 -263 minecraft:air
setblock -184 71 -268 minecraft:dark_oak_door[facing=west,half=lower,hinge=left]
setblock -184 72 -268 minecraft:dark_oak_door[facing=west,half=upper,hinge=left]
setblock -184 71 -264 minecraft:dark_oak_door[facing=west,half=lower,hinge=right]
setblock -184 72 -264 minecraft:dark_oak_door[facing=west,half=upper,hinge=right]
setblock -184 72 -271 minecraft:spruce_wall_sign[facing=west]{front_text:{messages:['{"text":"COBBLEMON","color":"dark_green"}','{"text":"ADVENTURE HQ","color":"gold"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}
fill -184 72 -279 -184 74 -274 minecraft:glass_pane
fill -184 72 -258 -184 74 -251 minecraft:glass_pane
fill -152 72 -279 -152 74 -251 minecraft:glass_pane

# Central briefing hall and future expedition-leader position.
fill -181 71 -277 -155 71 -260 minecraft:dark_oak_planks
fill -178 72 -274 -158 72 -272 minecraft:spruce_planks
fill -178 72 -266 -158 72 -264 minecraft:spruce_planks
setblock -168 72 -269 minecraft:green_carpet
setblock -168 73 -272 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"BRIEFING HALL","color":"dark_green"}','{"text":"Future expeditions","color":"black"}','{"text":"and quest leaders","color":"gray"}','{"text":"","color":"black"}']}}
setblock -180 78 -269 minecraft:lantern[hanging=true]
setblock -156 78 -269 minecraft:lantern[hanging=true]

# North map room with large abstract map wall.
fill -183 71 -259 -153 71 -250 minecraft:oak_planks
fill -182 72 -251 -154 77 -251 minecraft:smooth_stone
fill -179 73 -251 -175 76 -251 minecraft:green_concrete
fill -174 73 -251 -170 76 -251 minecraft:blue_concrete
fill -169 73 -251 -165 76 -251 minecraft:yellow_terracotta
fill -164 73 -251 -160 76 -251 minecraft:brown_terracotta
fill -159 73 -251 -155 76 -251 minecraft:gray_concrete
fill -178 72 -256 -158 73 -254 minecraft:dark_oak_planks
setblock -168 74 -254 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"EXPEDITION MAPS","color":"dark_blue"}','{"text":"Routes & landmarks","color":"black"}','{"text":"Future discoveries","color":"gray"}','{"text":"","color":"black"}']}}

# South quest-board gallery and reserved quest-giver pads.
fill -181 71 -280 -155 71 -278 minecraft:stone_bricks
fill -179 72 -280 -157 76 -280 minecraft:dark_oak_planks
setblock -176 73 -279 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"QUEST BOARD","color":"gold"}','{"text":"Adventure requests","color":"black"}','{"text":"System reserved","color":"gray"}','{"text":"","color":"black"}']}}
setblock -170 73 -279 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"FRONTIER REPORTS","color":"dark_green"}','{"text":"Future objectives","color":"black"}','{"text":"and rewards","color":"gray"}','{"text":"","color":"black"}']}}
setblock -174 72 -275 minecraft:yellow_carpet
setblock -168 72 -275 minecraft:lime_carpet
setblock -162 72 -275 minecraft:orange_carpet

# Supply staging room and gate-side exterior yard.
fill -181 71 -259 -174 74 -253 minecraft:barrel[facing=up]
fill -162 71 -259 -155 74 -253 minecraft:barrel[facing=up]
fill -183 70 -281 -175 70 -273 minecraft:packed_mud
fill -182 71 -280 -176 72 -278 minecraft:barrel[facing=up]
setblock -179 73 -277 minecraft:lantern[hanging=true]
setblock -182 72 -273 minecraft:spruce_wall_sign[facing=west]{front_text:{messages:['{"text":"SUPPLY STAGING","color":"dark_green"}','{"text":"Containers empty","color":"gray"}','{"text":"Distribution later","color":"black"}','{"text":"","color":"black"}']}}

# Departure-road lighting and signage.
setblock -202 71 -266 minecraft:deepslate_brick_wall
setblock -202 72 -266 minecraft:lantern
setblock -190 71 -266 minecraft:deepslate_brick_wall
setblock -190 72 -266 minecraft:lantern
setblock -205 71 -262 minecraft:spruce_sign[rotation=8]{front_text:{messages:['{"text":"ADVENTURE HQ ->","color":"dark_green"}','{"text":"Gate <-","color":"dark_red"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}
tellraw @a {"text":"Mission 208 Cobblemon Adventure HQ constructed.","color":"green"}
