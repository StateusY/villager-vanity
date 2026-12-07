# FROM villager_vanity:blocks/ray

# stop playerhead place sound
stopsound @a[distance=..20] * minecraft:block.stone.place

# check for other blocks in the same spot
execute align xyz positioned ~0.5 ~ ~0.5 if entity @e[type=minecraft:item_display,tag=smithed.block,distance=..0.5,limit=1] run return run function villager_vanity:blocks/fail with block ~ ~ ~

# clear out temp storage
data modify storage villager_vanity:temp item_name set value ""
data modify storage villager_vanity:temp block.data set value ""
data modify storage villager_vanity:temp rotation set value ""
data modify storage villager_vanity:temp stand_variant set value ""
data modify storage villager_vanity:temp extra_tags set value ""

function villager_vanity:blocks/rotation

data modify storage villager_vanity:temp item_name set from block ~ ~ ~ components."minecraft:item_name"
data modify storage villager_vanity:temp block.data set from block ~ ~ ~

setblock ~ ~ ~ minecraft:air

function villager_vanity:blocks/switch