# Give the south curtain a consistent visible deepslate base above the Y=70 city datum.
# The gatehouse envelope x=-218..-198 is excluded to preserve its structure and player edits.
fill -288 70 -290 -219 73 -286 minecraft:deepslate_bricks
fill -197 70 -290 -128 73 -286 minecraft:deepslate_bricks

# Restore the polished exterior foundation stripe.
fill -288 70 -290 -219 73 -290 minecraft:polished_deepslate
fill -197 70 -290 -128 73 -290 minecraft:polished_deepslate
tellraw @a {"text":"South wall foundation band aligned.","color":"green"}
