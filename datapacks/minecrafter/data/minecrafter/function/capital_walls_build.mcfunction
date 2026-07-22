# Mission 202 permanent perimeter walls. Requires the approved 161x161 footprint.

# South wall terraces. The approved prototype occupies x=-224..-213.
function minecrafter:capital_wall_segment_x {x1:-288,x2:-225,z1:-290,z2:-286,outer_z:-290,body_y:70,body_top:79,deck_y:80,parapet_y:81}
function minecrafter:capital_wall_segment_x {x1:-212,x2:-211,z1:-290,z2:-286,outer_z:-290,body_y:74,body_top:83,deck_y:84,parapet_y:85}
function minecrafter:capital_wall_segment_x {x1:-205,x2:-128,z1:-290,z2:-286,outer_z:-290,body_y:74,body_top:83,deck_y:84,parapet_y:85}

# West wall terraces.
function minecrafter:capital_wall_segment_z {x1:-290,x2:-286,outer_x:-290,z1:-287,z2:-161,body_y:68,body_top:77,deck_y:78,parapet_y:79}
function minecrafter:capital_wall_segment_z {x1:-290,x2:-286,outer_x:-290,z1:-160,z2:-129,body_y:78,body_top:87,deck_y:88,parapet_y:89}

# North wall climbs toward the northeastern mountain.
function minecrafter:capital_wall_segment_x {x1:-288,x2:-225,z1:-130,z2:-126,outer_z:-126,body_y:78,body_top:87,deck_y:88,parapet_y:89}
function minecrafter:capital_wall_segment_x {x1:-224,x2:-193,z1:-130,z2:-126,outer_z:-126,body_y:80,body_top:89,deck_y:90,parapet_y:91}
function minecrafter:capital_wall_segment_x {x1:-192,x2:-177,z1:-130,z2:-126,outer_z:-126,body_y:86,body_top:95,deck_y:96,parapet_y:97}
function minecrafter:capital_wall_segment_x {x1:-176,x2:-161,z1:-130,z2:-126,outer_z:-126,body_y:106,body_top:115,deck_y:116,parapet_y:117}
function minecrafter:capital_wall_segment_x {x1:-160,x2:-128,z1:-130,z2:-126,outer_z:-126,body_y:112,body_top:121,deck_y:122,parapet_y:123}

# East wall descends from the mountain in deliberate terraces.
function minecrafter:capital_wall_segment_z {x1:-130,x2:-126,outer_x:-126,z1:-287,z2:-273,body_y:74,body_top:83,deck_y:84,parapet_y:85}
function minecrafter:capital_wall_segment_z {x1:-130,x2:-126,outer_x:-126,z1:-272,z2:-241,body_y:89,body_top:98,deck_y:99,parapet_y:100}
function minecrafter:capital_wall_segment_z {x1:-130,x2:-126,outer_x:-126,z1:-240,z2:-177,body_y:74,body_top:83,deck_y:84,parapet_y:85}
function minecrafter:capital_wall_segment_z {x1:-130,x2:-126,outer_x:-126,z1:-176,z2:-161,body_y:79,body_top:88,deck_y:89,parapet_y:90}
function minecrafter:capital_wall_segment_z {x1:-130,x2:-126,outer_x:-126,z1:-160,z2:-145,body_y:102,body_top:111,deck_y:112,parapet_y:113}
function minecrafter:capital_wall_segment_z {x1:-130,x2:-126,outer_x:-126,z1:-144,z2:-129,body_y:112,body_top:121,deck_y:122,parapet_y:123}

# Corner towers: southwest, northwest, southeast, and high northeast citadel.
function minecrafter:capital_wall_tower {x1:-294,x2:-282,z1:-294,z2:-282,base_y:70,roof_y:88,inner_x1:-291,inner_x2:-285,inner_z1:-291,inner_z2:-285}
function minecrafter:capital_wall_tower {x1:-294,x2:-282,z1:-134,z2:-122,base_y:78,roof_y:98,inner_x1:-291,inner_x2:-285,inner_z1:-131,inner_z2:-125}
function minecrafter:capital_wall_tower {x1:-134,x2:-122,z1:-294,z2:-282,base_y:74,roof_y:94,inner_x1:-131,inner_x2:-125,inner_z1:-291,inner_z2:-285}
function minecrafter:capital_wall_tower {x1:-134,x2:-122,z1:-134,z2:-122,base_y:112,roof_y:132,inner_x1:-131,inner_x2:-125,inner_z1:-131,inner_z2:-125}

# South gatehouse towers and overhead defensive bridge. Opening x=-210..-206 remains clear.
function minecrafter:capital_wall_tower {x1:-218,x2:-211,z1:-294,z2:-282,base_y:74,roof_y:94,inner_x1:-215,inner_x2:-214,inner_z1:-291,inner_z2:-285}
function minecrafter:capital_wall_tower {x1:-205,x2:-198,z1:-294,z2:-282,base_y:74,roof_y:94,inner_x1:-202,inner_x2:-201,inner_z1:-291,inner_z2:-285}
fill -210 83 -292 -206 86 -284 minecraft:stone_bricks
fill -210 83 -289 -206 88 -287 minecraft:air
fill -210 87 -292 -206 87 -284 minecraft:deepslate_tiles

# Gatehouse lamps and copper capital accents.
setblock -216 88 -281 minecraft:lantern[hanging=true]
setblock -200 88 -281 minecraft:lantern[hanging=true]
setblock -218 84 -294 minecraft:cut_copper
setblock -198 84 -294 minecraft:cut_copper

tellraw @a [{"text":"Capital perimeter walls, corner towers, and primary gatehouse constructed. ","color":"green"},{"text":"Terrace stairs and detail polish remain under Mission 202 validation.","color":"gray"}]
