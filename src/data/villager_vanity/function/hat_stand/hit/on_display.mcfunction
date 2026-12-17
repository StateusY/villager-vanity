# FROM villager_vanity:hat_stand/hit/on_interaction
# executes as root block item_display

# remove items
execute on passengers if entity @s[tag=villager_vanity.hat_stand_item,type=minecraft:item_display] at @s run return run function villager_vanity:hat_stand/item/remove
execute if entity @s[tag=villager_vanity.armor_stand] as @n[tag=villager_vanity.hat_stand_vanilla,type=minecraft:armor_stand] run return run function villager_vanity:hat_stand/item/remove_vanilla

# increment hit counter
scoreboard players add @s villager_vanity.hit_count 1

# if we hit 3 hits break instantly
execute if score @s villager_vanity.hit_count matches 3.. run function villager_vanity:hat_stand/break

# SFX
playsound minecraft:block.bamboo_wood.hit block @a[distance=..20] ~ ~ ~ 1 2
particle minecraft:item{item:{id:"minecraft:stripped_oak_wood"}} ~ ~0.35 ~ 0.3 0.1 0.3 0.1 5 normal @a[distance=..32]