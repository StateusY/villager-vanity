# FROM villager_vanity:blocks/ray

# stop playerhead place sound
stopsound @a[distance=..20] * minecraft:block.stone.place

# check for other blocks in the same spot
execute align xyz positioned ~0.5 ~ ~0.5 if entity @e[tag=smithed.block,distance=..0.5,limit=1,type=minecraft:item_display] run return run function villager_vanity:blocks/fail with block ~ ~ ~


function villager_vanity:blocks/rotation


# blue: you already store the block's data, just fetch it from the storage. This change would be more impactful for entities though, as getting block data is the fastest.
# data modify storage villager_vanity:temp item_name set from block ~ ~ ~ components."minecraft:item_name"
# data modify storage villager_vanity:temp block.data set from block ~ ~ ~
data modify storage villager_vanity:temp block.data set from block ~ ~ ~
data modify storage villager_vanity:temp item_name set from storage villager_vanity:temp block.data.components."minecraft:item_name"

data modify storage villager_vanity:temp extra_tags set value ""

setblock ~ ~ ~ air

function villager_vanity:blocks/switch