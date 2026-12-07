# FROM villager_vanity:hat_stand/interact/on_interaction

# remove any items if they are on there
execute on vehicle on passengers if entity @s[type=minecraft:item_display,tag=villager_vanity.hat_stand_item] run function villager_vanity:hat_stand/item/remove
execute on vehicle if entity @s[tag=villager_vanity.armor_stand] as @n[type=minecraft:armor_stand,tag=villager_vanity.hat_stand_vanilla] if entity @s run function villager_vanity:hat_stand/item/remove_vanilla

# place the item
execute if items entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand #minecraft:head_armor summon minecraft:armor_stand at @s rotated as @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] run return run function villager_vanity:hat_stand/item/place_vanilla
execute summon minecraft:item_display at @s run function villager_vanity:hat_stand/item/place