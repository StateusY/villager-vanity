# FROM villager_vanity:hat_stand/break/check OR villager_vanity:hat_stand/tick

execute on passengers if entity @s[type=minecraft:item_display,tag=villager_vanity.hat_stand_item] if data entity @s item.components run function villager_vanity:hat_stand/item/item_macro_components with entity @s item
execute on passengers if entity @s[type=minecraft:item_display,tag=villager_vanity.hat_stand_item] unless data entity @s item.components run function villager_vanity:hat_stand/item/item_macro with entity @s item
execute on passengers run kill @s
kill @s

playsound block.bamboo_wood.break block @a ~ ~ ~ 1 2
particle minecraft:item{item:{id:"minecraft:stripped_oak_wood"}} ~ ~-0.25 ~ 0.3 0.1 0.3 0.1 20

loot spawn ~ ~ ~ loot villager_vanity:hat_stand