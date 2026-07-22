# Mission 209 Cobblemon Research HQ.
fill -226 70 -189 -190 70 -186 minecraft:polished_andesite
fill -224 68 -184 -192 69 -136 minecraft:stone
fill -224 70 -184 -192 70 -136 minecraft:smooth_quartz
fill -224 71 -184 -192 80 -136 minecraft:white_concrete
fill -223 71 -183 -193 79 -137 minecraft:air
fill -224 74 -184 -192 75 -184 minecraft:oxidized_cut_copper
fill -224 74 -136 -192 75 -136 minecraft:oxidized_cut_copper
fill -225 81 -185 -191 81 -135 minecraft:smooth_quartz_slab[type=bottom]

# South entrance and identity.
fill -210 71 -184 -206 74 -184 minecraft:air
setblock -210 71 -184 minecraft:iron_door[facing=south,half=lower,hinge=left]
setblock -210 72 -184 minecraft:iron_door[facing=south,half=upper,hinge=left]
setblock -206 71 -184 minecraft:iron_door[facing=south,half=lower,hinge=right]
setblock -206 72 -184 minecraft:iron_door[facing=south,half=upper,hinge=right]
setblock -212 72 -184 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"COBBLEMON","color":"dark_aqua"}','{"text":"RESEARCH HQ","color":"dark_blue"}','{"text":"","color":"black"}','{"text":"","color":"black"}']}}
fill -220 72 -184 -215 74 -184 minecraft:light_blue_stained_glass_pane
fill -201 72 -184 -196 74 -184 minecraft:light_blue_stained_glass_pane

# Central atrium and research reception.
fill -220 71 -180 -196 71 -171 minecraft:polished_diorite
fill -218 72 -177 -198 73 -175 minecraft:smooth_quartz
setblock -208 72 -173 minecraft:light_blue_carpet
setblock -208 74 -175 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"RESEARCH DESK","color":"dark_aqua"}','{"text":"Future assignments","color":"black"}','{"text":"and researchers","color":"gray"}','{"text":"","color":"black"}']}}
setblock -218 78 -176 minecraft:sea_lantern
setblock -198 78 -176 minecraft:sea_lantern

# West Pokédex archive.
fill -223 71 -168 -210 71 -139 minecraft:dark_oak_planks
fill -222 72 -166 -220 77 -141 minecraft:bookshelf
fill -216 72 -166 -214 77 -141 minecraft:bookshelf
fill -212 72 -166 -210 77 -141 minecraft:bookshelf
fill -219 72 -163 -211 73 -161 minecraft:smooth_quartz
fill -219 72 -153 -211 73 -151 minecraft:smooth_quartz
fill -219 72 -143 -211 73 -141 minecraft:smooth_quartz
setblock -215 74 -161 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"POKEDEX ARCHIVE","color":"dark_blue"}','{"text":"Species records","color":"black"}','{"text":"Research quests later","color":"gray"}','{"text":"","color":"black"}']}}

# East laboratory and specimen gallery.
fill -206 71 -168 -193 71 -139 minecraft:smooth_stone
fill -204 72 -165 -195 73 -163 minecraft:smooth_quartz
fill -204 72 -157 -195 73 -155 minecraft:smooth_quartz
fill -204 72 -149 -195 73 -147 minecraft:smooth_quartz
fill -203 74 -164 -196 76 -164 minecraft:cyan_stained_glass
fill -203 74 -156 -196 76 -156 minecraft:lime_stained_glass
fill -203 74 -148 -196 76 -148 minecraft:orange_stained_glass
setblock -200 74 -162 minecraft:light_blue_carpet
setblock -200 74 -154 minecraft:green_carpet
setblock -200 74 -146 minecraft:yellow_carpet
setblock -200 74 -166 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"SPECIMEN GALLERY","color":"dark_aqua"}','{"text":"Displays reserved","color":"black"}','{"text":"No live specimens","color":"gray"}','{"text":"","color":"black"}']}}

# North lecture theater and future research NPC positions.
fill -221 71 -138 -195 71 -137 minecraft:polished_deepslate
fill -219 72 -143 -197 72 -141 minecraft:spruce_stairs[facing=north]
fill -217 73 -146 -199 73 -144 minecraft:spruce_stairs[facing=north]
fill -215 74 -149 -201 74 -147 minecraft:spruce_stairs[facing=north]
fill -214 72 -137 -202 76 -137 minecraft:dark_oak_planks
setblock -208 73 -138 minecraft:spruce_wall_sign[facing=south]{front_text:{messages:['{"text":"LECTURE HALL","color":"dark_blue"}','{"text":"Future classes","color":"black"}','{"text":"and discoveries","color":"gray"}','{"text":"","color":"black"}']}}
setblock -212 72 -152 minecraft:light_blue_carpet
setblock -208 72 -152 minecraft:cyan_carpet
setblock -204 72 -152 minecraft:blue_carpet

# Rooftop copper observatory landmark.
fill -214 81 -161 -202 87 -149 minecraft:waxed_cut_copper
fill -213 82 -160 -203 86 -150 minecraft:air
fill -215 88 -162 -201 88 -148 minecraft:oxidized_cut_copper_slab[type=bottom]
setblock -208 89 -155 minecraft:sea_lantern
tellraw @a {"text":"Mission 209 Cobblemon Research HQ constructed.","color":"green"}
