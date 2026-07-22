# Macro arguments include low2/high2, one block above each connected deck.
$fill $(x1) $(low) $(z1) $(x2) $(roof) $(z2) minecraft:stone_bricks
$fill $(ix1) $(low) $(iz1) $(ix2) $(high) $(iz2) minecraft:air
$fill $(cx) $(low) $(cz) $(cx) $(high) $(cz) minecraft:scaffolding
$fill $(cx) $(low) $(z1) $(cx) $(low2) $(z2) minecraft:air
$fill $(cx) $(high) $(z1) $(cx) $(high2) $(z2) minecraft:air
$fill $(x1) $(low) $(cz) $(x2) $(low2) $(cz) minecraft:air
$fill $(x1) $(high) $(cz) $(x2) $(high2) $(cz) minecraft:air
$fill $(x1) $(roof) $(z1) $(x2) $(roof) $(z2) minecraft:deepslate_tiles
