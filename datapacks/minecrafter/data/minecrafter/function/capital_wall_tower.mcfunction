# Macro arguments: x1, x2, z1, z2, base_y, roof_y, inner_x1, inner_x2, inner_z1, inner_z2
$fill $(x1) 40 $(z1) $(x2) $(base_y) $(z2) minecraft:deepslate_bricks
$fill $(x1) $(base_y) $(z1) $(x2) $(roof_y) $(z2) minecraft:stone_bricks
$fill $(inner_x1) $(base_y) $(inner_z1) $(inner_x2) $(roof_y) $(inner_z2) minecraft:air
$fill $(x1) $(roof_y) $(z1) $(x2) $(roof_y) $(z2) minecraft:deepslate_tiles
$fill $(inner_x1) $(roof_y) $(inner_z1) $(inner_x2) $(roof_y) $(inner_z2) minecraft:stone_bricks
