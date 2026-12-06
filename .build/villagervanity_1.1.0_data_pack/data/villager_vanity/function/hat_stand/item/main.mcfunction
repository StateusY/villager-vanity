# FROM villager_vanity:hat_stand/interact/on_interaction

execute on vehicle on passengers if entity @s[type=minecraft:item_display,tag=villager_vanity.hat_stand_item] run return run function villager_vanity:hat_stand/item/remove
execute summon minecraft:item_display at @s run function villager_vanity:hat_stand/item/place