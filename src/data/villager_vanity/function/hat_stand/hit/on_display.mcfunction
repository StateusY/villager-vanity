# FROM villager_vanity:hat_stand/hit/on_interaction

# remove items
execute on passengers if entity @s[type=minecraft:item_display,tag=villager_vanity.hat_stand_item] at @s run return run function villager_vanity:hat_stand/item/remove
execute if entity @s[tag=villager_vanity.armor_stand] as @n[type=minecraft:armor_stand,tag=villager_vanity.hat_stand_vanilla] run return run function villager_vanity:hat_stand/item/remove_vanilla

scoreboard players add @s villager_vanity.hit_count 1
playsound minecraft:block.bamboo_wood.hit block @a ~ ~ ~ 1 2
particle minecraft:item{item:{id:"minecraft:stripped_oak_wood"}} ~ ~0.35 ~ 0.3 0.1 0.3 0.1 5