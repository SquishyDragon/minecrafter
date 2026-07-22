# Macro arguments: x1, x2, outer_x, z1, z2, body_y, body_top, deck_y, parapet_y
$fill $(x1) 40 $(z1) $(x2) $(body_y) $(z2) minecraft:deepslate_bricks
$fill $(x1) $(body_y) $(z1) $(x2) $(body_top) $(z2) minecraft:stone_bricks
$fill $(outer_x) $(body_y) $(z1) $(outer_x) $(body_top) $(z2) minecraft:polished_deepslate
$fill $(x1) $(deck_y) $(z1) $(x2) $(deck_y) $(z2) minecraft:stone_brick_slab[type=top]
$fill $(x1) $(parapet_y) $(z1) $(x1) $(parapet_y) $(z2) minecraft:stone_brick_wall
$fill $(x2) $(parapet_y) $(z1) $(x2) $(parapet_y) $(z2) minecraft:stone_brick_wall
