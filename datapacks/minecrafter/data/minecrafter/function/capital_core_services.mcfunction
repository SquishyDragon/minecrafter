# Mission 205 Core Services district, x=-186..-132 z=-226..-190.

# Maintained pedestrian ground across the district and its plaza connection.
fill -189 70 -226 -132 70 -190 minecraft:dirt_path

# East-west service avenue connecting directly to the central plaza.
fill -190 68 -211 -132 69 -205 minecraft:stone
fill -190 70 -211 -132 70 -205 minecraft:polished_andesite
fill -190 70 -208 -132 70 -208 minecraft:stone_bricks
setblock -184 70 -208 minecraft:cut_copper
setblock -160 70 -208 minecraft:cut_copper
setblock -136 70 -208 minecraft:cut_copper

# Cobblemon Center shell, north side.
fill -186 68 -226 -160 69 -213 minecraft:stone
fill -186 70 -226 -160 70 -213 minecraft:smooth_quartz
fill -186 71 -226 -160 77 -213 minecraft:white_concrete
fill -185 71 -225 -161 76 -214 minecraft:air
fill -186 74 -226 -160 75 -226 minecraft:red_concrete
fill -186 74 -213 -160 75 -213 minecraft:red_concrete
fill -186 74 -226 -186 75 -213 minecraft:red_concrete
fill -160 74 -226 -160 75 -213 minecraft:red_concrete
fill -186 71 -226 -186 77 -226 minecraft:polished_deepslate
fill -160 71 -226 -160 77 -226 minecraft:polished_deepslate
fill -186 71 -213 -186 77 -213 minecraft:polished_deepslate
fill -160 71 -213 -160 77 -213 minecraft:polished_deepslate
fill -187 78 -227 -159 78 -212 minecraft:deepslate_tile_slab[type=bottom]

# Center entrance, windows, emblem, counter, waiting seats, and future healing pads.
fill -174 71 -213 -172 73 -213 minecraft:air
setblock -174 71 -213 minecraft:iron_door[facing=south,half=lower,hinge=left]
setblock -174 72 -213 minecraft:iron_door[facing=south,half=upper,hinge=left]
setblock -172 71 -213 minecraft:iron_door[facing=south,half=lower,hinge=right]
setblock -172 72 -213 minecraft:iron_door[facing=south,half=upper,hinge=right]
setblock -175 71 -212 minecraft:stone_button[face=floor,facing=north]
setblock -171 71 -212 minecraft:stone_button[face=floor,facing=north]
setblock -176 72 -213 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"COBBLEMON","color":"dark_red"}','{"text":"CENTER","color":"dark_red"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}
fill -183 72 -213 -178 73 -213 minecraft:glass_pane
fill -168 72 -213 -163 73 -213 minecraft:glass_pane
fill -179 72 -226 -167 73 -226 minecraft:glass_pane
fill -183 72 -223 -163 72 -222 minecraft:quartz_block
fill -182 73 -223 -164 73 -223 minecraft:red_carpet
setblock -173 73 -222 minecraft:yellow_carpet
setblock -178 71 -218 minecraft:red_carpet
setblock -173 71 -218 minecraft:white_carpet
setblock -168 71 -218 minecraft:red_carpet
setblock -183 71 -215 minecraft:spruce_stairs[facing=north]
setblock -182 71 -215 minecraft:spruce_stairs[facing=north]
setblock -164 71 -215 minecraft:spruce_stairs[facing=north]
setblock -163 71 -215 minecraft:spruce_stairs[facing=north]
setblock -173 76 -213 minecraft:redstone_lamp[lit=true]
setblock -173 75 -213 minecraft:white_concrete
setblock -173 74 -213 minecraft:red_concrete
setblock -174 75 -213 minecraft:red_concrete
setblock -172 75 -213 minecraft:red_concrete
setblock -173 73 -221 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"COBBLEMON CENTER","color":"dark_red"}','{"text":"Healing services","color":"black"}','{"text":"reserved for later","color":"gray"}','{"text":"","color":"black"}']}}

# Information and spawn-support pavilion, northeast corner.
fill -157 68 -226 -133 69 -213 minecraft:stone
fill -157 70 -226 -133 70 -213 minecraft:stone_bricks
fill -157 71 -226 -133 75 -213 minecraft:dark_oak_planks
fill -156 71 -225 -134 74 -214 minecraft:air
fill -157 71 -226 -157 75 -226 minecraft:stripped_spruce_log[axis=y]
fill -133 71 -226 -133 75 -226 minecraft:stripped_spruce_log[axis=y]
fill -157 71 -213 -157 75 -213 minecraft:stripped_spruce_log[axis=y]
fill -133 71 -213 -133 75 -213 minecraft:stripped_spruce_log[axis=y]
fill -158 76 -227 -132 76 -212 minecraft:oxidized_cut_copper_slab[type=bottom]
fill -147 71 -213 -143 73 -213 minecraft:air
setblock -149 72 -213 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"CITY","color":"dark_blue"}','{"text":"INFORMATION","color":"dark_blue"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}
fill -154 72 -213 -150 73 -213 minecraft:glass_pane
fill -140 72 -213 -136 73 -213 minecraft:glass_pane
fill -154 71 -223 -136 72 -222 minecraft:spruce_planks
setblock -152 73 -222 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"CITY INFORMATION","color":"dark_blue"}','{"text":"Plaza: west","color":"black"}','{"text":"Starter: northeast","color":"dark_green"}','{"text":"Gate: southwest","color":"dark_red"}']}}
setblock -145 73 -222 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"SPAWN SUPPORT","color":"gold"}','{"text":"Future guides","color":"gray"}','{"text":"Future assistance","color":"gray"}','{"text":"","color":"black"}']}}
setblock -138 73 -222 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"CORE SERVICES","color":"dark_aqua"}','{"text":"Center: west","color":"dark_red"}','{"text":"Mart: southwest","color":"dark_green"}','{"text":"Storage: east","color":"dark_gray"}']}}
setblock -145 71 -218 minecraft:yellow_carpet
setblock -152 74 -218 minecraft:lantern[hanging=true]
setblock -138 74 -218 minecraft:lantern[hanging=true]

# Cobblemon Mart shell, southwest side.
fill -186 68 -204 -162 69 -190 minecraft:stone
fill -186 70 -204 -162 70 -190 minecraft:smooth_stone
fill -186 71 -204 -162 76 -190 minecraft:sandstone
fill -185 71 -203 -163 75 -191 minecraft:air
fill -186 71 -204 -186 76 -204 minecraft:stripped_dark_oak_log[axis=y]
fill -162 71 -204 -162 76 -204 minecraft:stripped_dark_oak_log[axis=y]
fill -186 71 -190 -186 76 -190 minecraft:stripped_dark_oak_log[axis=y]
fill -162 71 -190 -162 76 -190 minecraft:stripped_dark_oak_log[axis=y]
fill -186 74 -204 -162 75 -204 minecraft:green_concrete
fill -187 77 -205 -161 77 -189 minecraft:dark_oak_slab[type=bottom]
fill -175 71 -204 -173 73 -204 minecraft:air
setblock -175 71 -204 minecraft:dark_oak_door[facing=north,half=lower,hinge=left]
setblock -175 72 -204 minecraft:dark_oak_door[facing=north,half=upper,hinge=left]
setblock -173 71 -204 minecraft:dark_oak_door[facing=north,half=lower,hinge=right]
setblock -173 72 -204 minecraft:dark_oak_door[facing=north,half=upper,hinge=right]
setblock -171 72 -204 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"COBBLEMON","color":"dark_green"}','{"text":"MART","color":"dark_green"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}
fill -183 72 -204 -179 73 -204 minecraft:glass_pane
fill -169 72 -204 -165 73 -204 minecraft:glass_pane
fill -183 71 -193 -165 72 -192 minecraft:dark_oak_planks
fill -183 73 -193 -165 73 -193 minecraft:green_carpet
fill -182 71 -200 -181 72 -198 minecraft:spruce_planks
fill -177 71 -200 -176 72 -198 minecraft:spruce_planks
fill -172 71 -200 -171 72 -198 minecraft:spruce_planks
fill -167 71 -200 -166 72 -198 minecraft:spruce_planks
setblock -174 75 -204 minecraft:emerald_block
setblock -174 73 -193 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"COBBLEMON MART","color":"dark_green"}','{"text":"Shop systems","color":"black"}','{"text":"reserved for later","color":"gray"}','{"text":"","color":"black"}']}}

# Storage depot, southeast side; barrels are empty architectural props.
fill -159 68 -204 -133 69 -190 minecraft:stone
fill -159 70 -204 -133 70 -190 minecraft:stone_bricks
fill -159 71 -204 -133 76 -190 minecraft:deepslate_bricks
fill -158 71 -203 -134 75 -191 minecraft:air
fill -159 73 -204 -133 74 -204 minecraft:polished_deepslate
fill -160 77 -205 -132 77 -189 minecraft:deepslate_tile_slab[type=bottom]
fill -148 71 -204 -144 74 -204 minecraft:air
setblock -148 71 -204 minecraft:iron_door[facing=north,half=lower,hinge=left]
setblock -148 72 -204 minecraft:iron_door[facing=north,half=upper,hinge=left]
setblock -144 71 -204 minecraft:iron_door[facing=north,half=lower,hinge=right]
setblock -144 72 -204 minecraft:iron_door[facing=north,half=upper,hinge=right]
setblock -142 72 -204 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"CITY","color":"dark_gray"}','{"text":"STORAGE","color":"dark_gray"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}
fill -156 72 -204 -152 73 -204 minecraft:iron_bars
fill -140 72 -204 -136 73 -204 minecraft:iron_bars
fill -156 71 -200 -153 73 -192 minecraft:barrel[facing=up]
fill -150 71 -200 -147 73 -192 minecraft:barrel[facing=up]
fill -144 71 -200 -141 73 -192 minecraft:barrel[facing=up]
fill -138 71 -200 -135 73 -192 minecraft:barrel[facing=up]
fill -151 75 -201 -141 75 -191 minecraft:chain
setblock -156 75 -197 minecraft:lantern[hanging=true]
setblock -136 75 -197 minecraft:lantern[hanging=true]
setblock -146 75 -204 minecraft:iron_block
setblock -146 73 -203 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"CITY STORAGE","color":"dark_gray"}','{"text":"Empty staging","color":"black"}','{"text":"Inventory later","color":"gray"}','{"text":"","color":"black"}']}}

# Avenue lamps and district sign.
setblock -184 71 -208 minecraft:deepslate_brick_wall
setblock -184 72 -208 minecraft:deepslate_brick_wall
setblock -184 73 -208 minecraft:lantern
setblock -160 71 -208 minecraft:deepslate_brick_wall
setblock -160 72 -208 minecraft:deepslate_brick_wall
setblock -160 73 -208 minecraft:lantern
setblock -136 71 -208 minecraft:deepslate_brick_wall
setblock -136 72 -208 minecraft:deepslate_brick_wall
setblock -136 73 -208 minecraft:lantern
tellraw @a {"text":"Mission 205 Core Services district constructed.","color":"green"}
