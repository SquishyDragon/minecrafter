# Mission 202 permanent south-wall prototype, west of the primary gate.
# Footprint: x=-224..-213, z=-290..-286. Patrol deck: y=85.

# Foundation and five-block defensive mass.
fill -224 60 -290 -213 76 -286 minecraft:deepslate_bricks
fill -224 77 -290 -213 84 -286 minecraft:stone_bricks

# Dark exterior face and structural end caps.
fill -224 77 -290 -213 84 -290 minecraft:polished_deepslate
fill -224 77 -290 -224 84 -286 minecraft:deepslate_bricks
fill -213 77 -290 -213 84 -286 minecraft:deepslate_bricks

# Walkway and parapets.
fill -224 85 -290 -213 85 -286 minecraft:stone_brick_slab[type=top]
fill -224 86 -290 -213 86 -290 minecraft:stone_brick_wall
fill -224 86 -286 -213 86 -286 minecraft:stone_brick_wall

# Alternating crenellations on both faces.
setblock -224 87 -290 minecraft:deepslate_brick_wall
setblock -222 87 -290 minecraft:deepslate_brick_wall
setblock -220 87 -290 minecraft:deepslate_brick_wall
setblock -218 87 -290 minecraft:deepslate_brick_wall
setblock -216 87 -290 minecraft:deepslate_brick_wall
setblock -214 87 -290 minecraft:deepslate_brick_wall
setblock -224 87 -286 minecraft:stone_brick_wall
setblock -222 87 -286 minecraft:stone_brick_wall
setblock -220 87 -286 minecraft:stone_brick_wall
setblock -218 87 -286 minecraft:stone_brick_wall
setblock -216 87 -286 minecraft:stone_brick_wall
setblock -214 87 -286 minecraft:stone_brick_wall

# Interior lighting and copper identification accents.
setblock -222 86 -288 minecraft:lantern
setblock -216 86 -288 minecraft:lantern
setblock -224 81 -290 minecraft:cut_copper
setblock -213 81 -290 minecraft:cut_copper

tellraw @a [{"text":"Permanent south-wall prototype constructed west of the primary gate. ","color":"green"},{"text":"Review from outside and from the patrol deck before replication.","color":"gray"}]
