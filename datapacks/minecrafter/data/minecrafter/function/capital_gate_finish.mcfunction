# Keep the primary south-gate passage clear.
fill -210 74 -292 -206 82 -284 minecraft:air

# Keep the gate passage unobstructed after city grading; no interior ramp.
fill -210 74 -292 -206 79 -284 minecraft:air
fill -210 71 -283 -206 79 -272 minecraft:air
fill -210 70 -283 -206 70 -272 minecraft:grass_block

# Raised iron portcullis and suspension chains.
fill -210 80 -291 -206 82 -291 minecraft:iron_bars
setblock -210 79 -291 minecraft:iron_bars
setblock -206 79 -291 minecraft:iron_bars
setblock -210 83 -291 minecraft:chain[axis=y]
setblock -208 83 -291 minecraft:chain[axis=y]
setblock -206 83 -291 minecraft:chain[axis=y]

# Heavy timber leaves stored open against the gatehouse walls.
fill -212 74 -289 -212 80 -285 minecraft:dark_oak_planks
fill -204 74 -289 -204 80 -285 minecraft:dark_oak_planks
fill -212 76 -289 -212 76 -285 minecraft:polished_deepslate
fill -204 76 -289 -204 76 -285 minecraft:polished_deepslate
fill -212 79 -289 -212 79 -285 minecraft:polished_deepslate
fill -204 79 -289 -204 79 -285 minecraft:polished_deepslate

# Copper crest above the wilderness-facing arch.
fill -210 87 -293 -206 89 -293 minecraft:cut_copper
setblock -208 88 -294 minecraft:lantern[hanging=true]

tellraw @a [{"text":"Primary south gate completed with raised portcullis and open timber leaves.","color":"green"}]
