# Mission 204 Starter District. Preserves the functional MVP courtyard and terminal.

# Five-block starter route from the central plaza toward the courtyard's south gate.
fill -192 70 -192 -186 70 -186 minecraft:polished_andesite
fill -188 70 -188 -182 70 -182 minecraft:polished_andesite
fill -184 70 -184 -178 70 -178 minecraft:polished_andesite
fill -180 70 -180 -174 70 -174 minecraft:polished_andesite
fill -176 70 -176 -160 70 -172 minecraft:polished_andesite
setblock -188 70 -188 minecraft:cut_copper
setblock -180 70 -180 minecraft:cut_copper
setblock -168 70 -174 minecraft:cut_copper

# South courtyard gate arch and district identification.
setblock -163 71 -173 minecraft:polished_deepslate
setblock -163 72 -173 minecraft:stone_bricks
setblock -163 73 -173 minecraft:stone_bricks
setblock -157 71 -173 minecraft:polished_deepslate
setblock -157 72 -173 minecraft:stone_bricks
setblock -157 73 -173 minecraft:stone_bricks
fill -162 74 -173 -158 74 -173 minecraft:stone_bricks
setblock -161 75 -173 minecraft:cut_copper
setblock -160 75 -173 minecraft:cut_copper
setblock -159 75 -173 minecraft:cut_copper
setblock -160 73 -172 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"STARTER WARD","color":"dark_green"}','{"text":"Every journey","color":"black"}','{"text":"begins here","color":"dark_blue"}','{"text":"","color":"black"}']}}

# Covered starter pavilion around the existing gold terminal at -160 71 -168.
setblock -164 71 -171 minecraft:stripped_spruce_log[axis=y]
fill -164 72 -171 -164 75 -171 minecraft:stripped_spruce_log[axis=y]
setblock -156 71 -171 minecraft:stripped_spruce_log[axis=y]
fill -156 72 -171 -156 75 -171 minecraft:stripped_spruce_log[axis=y]
setblock -164 71 -164 minecraft:stripped_spruce_log[axis=y]
fill -164 72 -164 -164 75 -164 minecraft:stripped_spruce_log[axis=y]
setblock -156 71 -164 minecraft:stripped_spruce_log[axis=y]
fill -156 72 -164 -156 75 -164 minecraft:stripped_spruce_log[axis=y]
fill -165 76 -172 -155 76 -163 minecraft:deepslate_tile_slab[type=bottom]
fill -163 75 -170 -157 75 -165 minecraft:cut_copper_slab[type=bottom]
setblock -164 75 -171 minecraft:lantern[hanging=true]
setblock -156 75 -171 minecraft:lantern[hanging=true]
setblock -164 75 -164 minecraft:lantern[hanging=true]
setblock -156 75 -164 minecraft:lantern[hanging=true]
setblock -160 71 -168 minecraft:light_weighted_pressure_plate
setblock -160 72 -164 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"STARTER TERMINAL","color":"gold"}','{"text":"Step onto gold","color":"black"}','{"text":"Choose your partner","color":"dark_green"}','{"text":"","color":"black"}']}}

# Beginner practice yard east of the courtyard.
fill -145 68 -174 -133 69 -156 minecraft:stone
fill -145 70 -174 -133 70 -156 minecraft:coarse_dirt
fill -144 70 -173 -134 70 -157 minecraft:packed_mud
fill -145 71 -174 -133 71 -174 minecraft:spruce_fence
fill -145 71 -156 -133 71 -156 minecraft:spruce_fence
fill -133 71 -174 -133 71 -156 minecraft:spruce_fence
fill -145 71 -174 -145 71 -163 minecraft:spruce_fence
fill -145 71 -158 -145 71 -156 minecraft:spruce_fence
setblock -145 71 -162 minecraft:spruce_fence_gate[facing=east,open=false]
setblock -145 71 -161 minecraft:spruce_fence_gate[facing=east,open=false]
setblock -145 71 -160 minecraft:spruce_fence_gate[facing=east,open=false]
setblock -145 71 -159 minecraft:spruce_fence_gate[facing=east,open=false]
fill -148 70 -162 -143 70 -159 minecraft:polished_andesite

# Non-entity training dummies and simple obstacle markers.
setblock -141 71 -171 minecraft:oak_fence
setblock -141 72 -171 minecraft:hay_block[axis=y]
setblock -141 73 -171 minecraft:carved_pumpkin[facing=west]
setblock -136 71 -171 minecraft:oak_fence
setblock -136 72 -171 minecraft:hay_block[axis=y]
setblock -136 73 -171 minecraft:carved_pumpkin[facing=west]
setblock -141 71 -159 minecraft:oak_log[axis=y]
setblock -139 71 -159 minecraft:oak_log[axis=y]
setblock -137 71 -159 minecraft:oak_log[axis=y]
setblock -135 71 -159 minecraft:oak_log[axis=y]
setblock -139 71 -165 minecraft:yellow_carpet
setblock -137 71 -165 minecraft:lime_carpet
setblock -145 72 -166 minecraft:spruce_wall_sign[facing=west]{front_text:{messages:['{"text":"PRACTICE YARD","color":"dark_red"}','{"text":"Movement","color":"black"}','{"text":"Partner handling","color":"dark_green"}','{"text":"Future lessons","color":"gray"}']}}

# Reusable two-story Upper Ward housing shell; deliberately no beds/workstations/villagers.
fill -145 68 -153 -134 69 -134 minecraft:stone
fill -145 70 -153 -134 70 -134 minecraft:stone_bricks
fill -145 71 -153 -134 76 -134 minecraft:spruce_planks
fill -144 71 -152 -135 75 -135 minecraft:air
fill -145 71 -153 -145 76 -153 minecraft:stripped_dark_oak_log[axis=y]
fill -134 71 -153 -134 76 -153 minecraft:stripped_dark_oak_log[axis=y]
fill -145 71 -134 -145 76 -134 minecraft:stripped_dark_oak_log[axis=y]
fill -134 71 -134 -134 76 -134 minecraft:stripped_dark_oak_log[axis=y]
fill -140 71 -153 -139 72 -153 minecraft:air
setblock -140 71 -153 minecraft:spruce_door[facing=south,half=lower,hinge=left]
setblock -140 72 -153 minecraft:spruce_door[facing=south,half=upper,hinge=left]
setblock -139 71 -153 minecraft:spruce_door[facing=south,half=lower,hinge=right]
setblock -139 72 -153 minecraft:spruce_door[facing=south,half=upper,hinge=right]
fill -143 73 -153 -142 74 -153 minecraft:glass_pane
fill -137 73 -153 -136 74 -153 minecraft:glass_pane
fill -145 73 -147 -145 74 -142 minecraft:glass_pane
fill -134 73 -147 -134 74 -142 minecraft:glass_pane
fill -143 73 -134 -142 74 -134 minecraft:glass_pane
fill -137 73 -134 -136 74 -134 minecraft:glass_pane
fill -146 77 -154 -133 77 -133 minecraft:dark_oak_slab[type=bottom]
fill -144 71 -150 -135 71 -136 minecraft:oak_planks
setblock -143 72 -149 minecraft:lantern
setblock -136 72 -149 minecraft:lantern
setblock -140 73 -152 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"UPPER WARD HOUSE","color":"dark_blue"}','{"text":"Future residents","color":"gray"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}

# Small supply-staging shelter; containers remain decorative and empty.
fill -171 71 -149 -164 71 -147 minecraft:stone_bricks
fill -171 72 -149 -171 74 -147 minecraft:stripped_spruce_log[axis=y]
fill -164 72 -149 -164 74 -147 minecraft:stripped_spruce_log[axis=y]
fill -172 75 -150 -163 75 -146 minecraft:dark_oak_slab[type=bottom]
setblock -169 72 -148 minecraft:barrel[facing=up]
setblock -167 72 -148 minecraft:barrel[facing=up]
setblock -165 72 -148 minecraft:barrel[facing=up]
setblock -168 74 -148 minecraft:lantern[hanging=true]
setblock -171 72 -146 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"EXPEDITION STAGING","color":"dark_green"}','{"text":"Supplies decorative","color":"gray"}','{"text":"Services later","color":"black"}','{"text":"","color":"black"}']}}

tellraw @a {"text":"Mission 204 Starter District constructed.","color":"green"}
