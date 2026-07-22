# Align the MVP starter courtyard with the capital's Y=70 surface datum.
# Preserve the perimeter walls while raising the interior walking surface one block.
fill -171 70 -171 -149 70 -149 minecraft:stone_bricks
setblock -160 71 -168 minecraft:light_weighted_pressure_plate

# Remove the oversized preserved terrain ring around the 25x25 courtyard footprint.
fill -174 60 -174 -173 67 -146 minecraft:stone
fill -174 68 -174 -173 69 -146 minecraft:dirt
fill -174 70 -174 -173 70 -146 minecraft:grass_block
fill -174 71 -174 -173 319 -146 minecraft:air
fill -147 60 -174 -146 67 -146 minecraft:stone
fill -147 68 -174 -146 69 -146 minecraft:dirt
fill -147 70 -174 -146 70 -146 minecraft:grass_block
fill -147 71 -174 -146 319 -146 minecraft:air
fill -172 60 -174 -148 67 -173 minecraft:stone
fill -172 68 -174 -148 69 -173 minecraft:dirt
fill -172 70 -174 -148 70 -173 minecraft:grass_block
fill -172 71 -174 -148 319 -173 minecraft:air
fill -172 60 -147 -148 67 -146 minecraft:stone
fill -172 68 -147 -148 69 -146 minecraft:dirt
fill -172 70 -147 -148 70 -146 minecraft:grass_block
fill -172 71 -147 -148 319 -146 minecraft:air
tellraw @a {"text":"Starter courtyard aligned with the capital construction datum.","color":"green"}
