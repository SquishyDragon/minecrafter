# Mission 212 environmental storytelling vignettes.
# South-gate repair works and supply cache.
fill -224 71 -283 -218 73 -280 minecraft:barrel[facing=up]
fill -222 74 -282 -220 76 -282 minecraft:scaffolding
setblock -218 71 -281 minecraft:stonecutter
setblock -224 72 -279 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"WALL CREW VII","color":"dark_red"}','{"text":"Repairs never end","color":"black"}','{"text":"The city endures","color":"dark_green"}','{"text":"","color":"black"}']}}

# Memorial offerings in the central plaza.
setblock -213 71 -208 minecraft:flower_pot
setblock -203 71 -208 minecraft:flower_pot
setblock -208 71 -213 minecraft:candle[candles=4,lit=true]
setblock -208 71 -203 minecraft:candle[candles=4,lit=true]
setblock -211 71 -211 minecraft:poppy
setblock -205 71 -205 minecraft:cornflower

# Government dispatch cache and patrol readiness.
fill -231 71 -166 -228 73 -164 minecraft:barrel[facing=up]
setblock -230 74 -165 minecraft:lantern
setblock -233 71 -166 minecraft:oak_fence
setblock -233 72 -166 minecraft:carved_pumpkin[facing=east]
setblock -231 72 -163 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"NIGHT WATCH","color":"dark_blue"}','{"text":"Report before dusk","color":"black"}','{"text":"Frontier patrols","color":"dark_red"}','{"text":"","color":"black"}']}}

# Adventure HQ returned-expedition staging.
fill -188 71 -276 -186 73 -272 minecraft:barrel[facing=up]
setblock -187 74 -274 minecraft:lantern
setblock -190 71 -274 minecraft:campfire[lit=false]
setblock -188 72 -270 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"RETURNED GEAR","color":"dark_green"}','{"text":"Count every pack","color":"black"}','{"text":"Remember the lost","color":"dark_red"}','{"text":"","color":"black"}']}}

# Research field-crate intake and quarantine marker.
fill -225 71 -181 -222 73 -178 minecraft:barrel[facing=up]
fill -221 71 -181 -219 72 -178 minecraft:yellow_stained_glass
setblock -223 74 -179 minecraft:sea_lantern
setblock -222 72 -177 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"FIELD INTAKE","color":"dark_aqua"}','{"text":"Catalog before entry","color":"black"}','{"text":"Research protocol","color":"dark_blue"}','{"text":"","color":"black"}']}}

# Residential communal life and ongoing construction.
setblock -172 71 -247 minecraft:campfire[lit=true]
setblock -170 71 -247 minecraft:spruce_stairs[facing=west]
setblock -174 71 -247 minecraft:spruce_stairs[facing=east]
fill -143 71 -241 -134 72 -234 minecraft:scaffolding
fill -141 71 -239 -136 71 -236 minecraft:oak_planks

# League maintenance and retired equipment.
fill -281 71 -238 -277 73 -236 minecraft:barrel[facing=up]
setblock -275 71 -237 minecraft:damaged_anvil[facing=north]
setblock -279 74 -237 minecraft:lantern
setblock -276 72 -235 minecraft:spruce_wall_sign[facing=north]{front_text:{messages:['{"text":"ARENA CREW","color":"gold"}','{"text":"Repair. Reset.","color":"black"}','{"text":"Prepare again.","color":"dark_red"}','{"text":"","color":"black"}']}}
tellraw @a {"text":"Mission 212 environmental storytelling installed.","color":"green"}
