# Reusable 13x13 South Ward house shell.
$fill $(x1) 68 -244 $(x2) 69 -232 minecraft:stone
$fill $(x1) 70 -244 $(x2) 70 -232 minecraft:stone_bricks
$fill $(x1) 71 -244 $(x2) 75 -232 minecraft:spruce_planks
$fill $(ix1) 71 -243 $(ix2) 74 -233 minecraft:air
$fill $(x1) 71 -244 $(x1) 75 -244 minecraft:stripped_dark_oak_log[axis=y]
$fill $(x2) 71 -244 $(x2) 75 -244 minecraft:stripped_dark_oak_log[axis=y]
$fill $(x1) 71 -232 $(x1) 75 -232 minecraft:stripped_dark_oak_log[axis=y]
$fill $(x2) 71 -232 $(x2) 75 -232 minecraft:stripped_dark_oak_log[axis=y]
$fill $(doorx) 71 -232 $(doorx) 72 -232 minecraft:air
$setblock $(doorx) 71 -232 minecraft:spruce_door[facing=north,half=lower,hinge=left]
$setblock $(doorx) 72 -232 minecraft:spruce_door[facing=north,half=upper,hinge=left]
$fill $(win1) 72 -232 $(win2) 73 -232 minecraft:glass_pane
$fill $(back1) 72 -244 $(back2) 73 -244 minecraft:glass_pane
$fill $(x1) 72 -240 $(x1) 73 -236 minecraft:glass_pane
$fill $(x2) 72 -240 $(x2) 73 -236 minecraft:glass_pane
$fill $(ix1) 75 -243 $(ix2) 75 -233 minecraft:oak_planks
$fill $(x1) 76 -244 $(x2) 80 -232 minecraft:spruce_planks
$fill $(ix1) 76 -243 $(ix2) 79 -233 minecraft:air
$fill $(x1) 76 -244 $(x1) 80 -244 minecraft:stripped_dark_oak_log[axis=y]
$fill $(x2) 76 -244 $(x2) 80 -244 minecraft:stripped_dark_oak_log[axis=y]
$fill $(x1) 76 -232 $(x1) 80 -232 minecraft:stripped_dark_oak_log[axis=y]
$fill $(x2) 76 -232 $(x2) 80 -232 minecraft:stripped_dark_oak_log[axis=y]
$fill $(win1) 77 -232 $(win2) 78 -232 minecraft:glass_pane
$fill $(back1) 77 -244 $(back2) 78 -244 minecraft:glass_pane
$fill $(x1) 77 -240 $(x1) 78 -236 minecraft:glass_pane
$fill $(x2) 77 -240 $(x2) 78 -236 minecraft:glass_pane
$fill $(roof1) 81 -245 $(roof2) 81 -231 minecraft:dark_oak_slab[type=bottom]
$setblock $(lampx) 79 -238 minecraft:lantern[hanging=true]
$setblock $(signx) 72 -232 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"SOUTH WARD","color":"dark_green"}','{"text":"RESIDENCE","color":"dark_blue"}','{"text":"Future household","color":"gray"}','{"text":"","color":"black"}']}}
$setblock $(lampx) 74 -238 minecraft:lantern[hanging=true]
