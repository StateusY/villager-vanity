# FROM villager_vanity:blocks/ray

function villager_vanity:blocks/rotation

data modify storage villager_vanity:temp item_name set from block ~ ~ ~ components."minecraft:item_name"
data modify storage villager_vanity:temp block.data set from block ~ ~ ~

setblock ~ ~ ~ minecraft:air

function villager_vanity:blocks/switch