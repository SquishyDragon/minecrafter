# Enclosed access towers connect major wall terraces.
function minecrafter:capital_wall_access_tower {x1:-291,x2:-285,z1:-163,z2:-157,low:78,low2:79,high:88,high2:89,roof:92,ix1:-289,ix2:-287,iz1:-161,iz2:-159,cx:-288,cz:-160}
function minecrafter:capital_wall_access_tower {x1:-227,x2:-221,z1:-131,z2:-125,low:88,low2:89,high:90,high2:91,roof:94,ix1:-225,ix2:-223,iz1:-129,iz2:-127,cx:-224,cz:-128}
function minecrafter:capital_wall_access_tower {x1:-195,x2:-189,z1:-131,z2:-125,low:90,low2:91,high:96,high2:97,roof:100,ix1:-193,ix2:-191,iz1:-129,iz2:-127,cx:-192,cz:-128}
function minecrafter:capital_wall_access_tower {x1:-179,x2:-173,z1:-131,z2:-125,low:96,low2:97,high:116,high2:117,roof:120,ix1:-177,ix2:-175,iz1:-129,iz2:-127,cx:-176,cz:-128}
function minecrafter:capital_wall_access_tower {x1:-163,x2:-157,z1:-131,z2:-125,low:116,low2:117,high:122,high2:123,roof:126,ix1:-161,ix2:-159,iz1:-129,iz2:-127,cx:-160,cz:-128}
function minecrafter:capital_wall_access_tower {x1:-131,x2:-125,z1:-275,z2:-269,low:84,low2:85,high:99,high2:100,roof:103,ix1:-129,ix2:-127,iz1:-273,iz2:-271,cx:-128,cz:-272}
function minecrafter:capital_wall_access_tower {x1:-131,x2:-125,z1:-243,z2:-237,low:84,low2:85,high:99,high2:100,roof:103,ix1:-129,ix2:-127,iz1:-241,iz2:-239,cx:-128,cz:-240}
function minecrafter:capital_wall_access_tower {x1:-131,x2:-125,z1:-179,z2:-173,low:84,low2:85,high:89,high2:90,roof:93,ix1:-129,ix2:-127,iz1:-177,iz2:-175,cx:-128,cz:-176}
function minecrafter:capital_wall_access_tower {x1:-131,x2:-125,z1:-163,z2:-157,low:89,low2:90,high:112,high2:113,roof:116,ix1:-129,ix2:-127,iz1:-161,iz2:-159,cx:-128,cz:-160}
function minecrafter:capital_wall_access_tower {x1:-131,x2:-125,z1:-147,z2:-141,low:112,low2:113,high:122,high2:123,roof:126,ix1:-129,ix2:-127,iz1:-145,iz2:-143,cx:-128,cz:-144}

# Roof safety parapets for corner and gatehouse towers.
fill -294 89 -294 -282 89 -294 minecraft:stone_brick_wall
fill -294 89 -282 -282 89 -282 minecraft:stone_brick_wall
fill -294 89 -294 -294 89 -282 minecraft:stone_brick_wall
fill -282 89 -294 -282 89 -282 minecraft:stone_brick_wall
fill -294 99 -134 -282 99 -134 minecraft:stone_brick_wall
fill -294 99 -122 -282 99 -122 minecraft:stone_brick_wall
fill -294 99 -134 -294 99 -122 minecraft:stone_brick_wall
fill -282 99 -134 -282 99 -122 minecraft:stone_brick_wall
fill -134 95 -294 -122 95 -294 minecraft:stone_brick_wall
fill -134 95 -282 -122 95 -282 minecraft:stone_brick_wall
fill -134 95 -294 -134 95 -282 minecraft:stone_brick_wall
fill -122 95 -294 -122 95 -282 minecraft:stone_brick_wall
fill -134 133 -134 -122 133 -134 minecraft:deepslate_brick_wall
fill -134 133 -122 -122 133 -122 minecraft:deepslate_brick_wall
fill -134 133 -134 -134 133 -122 minecraft:deepslate_brick_wall
fill -122 133 -134 -122 133 -122 minecraft:deepslate_brick_wall
fill -218 95 -294 -211 95 -294 minecraft:stone_brick_wall
fill -218 95 -282 -211 95 -282 minecraft:stone_brick_wall
fill -205 95 -294 -198 95 -294 minecraft:stone_brick_wall
fill -205 95 -282 -198 95 -282 minecraft:stone_brick_wall

# Perimeter lights at representative patrol intervals.
setblock -272 81 -288 minecraft:lantern
setblock -240 81 -288 minecraft:lantern
setblock -192 85 -288 minecraft:lantern
setblock -160 85 -288 minecraft:lantern
setblock -288 79 -256 minecraft:lantern
setblock -288 79 -224 minecraft:lantern
setblock -288 79 -192 minecraft:lantern
setblock -288 89 -144 minecraft:lantern
setblock -272 89 -128 minecraft:lantern
setblock -240 89 -128 minecraft:lantern
setblock -208 91 -128 minecraft:lantern
setblock -184 97 -128 minecraft:lantern
setblock -168 117 -128 minecraft:lantern
setblock -144 123 -128 minecraft:lantern
setblock -128 85 -272 minecraft:lantern
setblock -128 100 -256 minecraft:lantern
setblock -128 85 -224 minecraft:lantern
setblock -128 85 -192 minecraft:lantern
setblock -128 90 -168 minecraft:lantern
setblock -128 113 -152 minecraft:lantern

tellraw @a [{"text":"Capital wall terrace access, tower rails, and perimeter lighting completed.","color":"green"}]
