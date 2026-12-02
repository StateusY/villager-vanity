playsound minecraft:block.bamboo_wood.place block @a ~ ~ ~ 1 2

data modify storage villager_vanity:temp rotation set value 0

execute store result storage villager_vanity:temp rotation int 0.1 run scoreboard players get $rotation villager_vanity.dummy

function villager_vanity:hat_stand/macro with storage villager_vanity:temp