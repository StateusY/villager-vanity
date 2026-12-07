# FROM villager_vanity:hat_stand/break/check OR villager_vanity:hat_stand/tick

# drop armor stand items
execute if entity @s[tag=villager_vanity.armor_stand] as @n[type=minecraft:armor_stand,tag=villager_vanity.hat_stand_vanilla] if data entity @s equipment.head.components run function villager_vanity:hat_stand/item/item_macro_components with entity @s equipment.head
execute if entity @s[tag=villager_vanity.armor_stand] as @n[type=minecraft:armor_stand,tag=villager_vanity.hat_stand_vanilla] unless data entity @s equipment.head.components run function villager_vanity:hat_stand/item/item_macro with entity @s equipment.head

# drop item display items
execute unless entity @s[tag=villager_vanity.armor_stand] on passengers if entity @s[type=minecraft:item_display,tag=villager_vanity.hat_stand_item] if data entity @s item.components run function villager_vanity:hat_stand/item/item_macro_components with entity @s item
execute unless entity @s[tag=villager_vanity.armor_stand] on passengers if entity @s[type=minecraft:item_display,tag=villager_vanity.hat_stand_item] unless data entity @s item.components run function villager_vanity:hat_stand/item/item_macro with entity @s item

# remove
execute if entity @s[tag=villager_vanity.armor_stand] as @n[type=minecraft:armor_stand,tag=villager_vanity.hat_stand_vanilla] run kill @s
execute on passengers run kill @s
kill @s

# SFX
playsound block.bamboo_wood.break block @a ~ ~ ~ 1 2
particle minecraft:item{item:{id:"minecraft:stripped_oak_wood"}} ~ ~-0.25 ~ 0.3 0.1 0.3 0.1 20

# item
loot spawn ~ ~ ~ loot villager_vanity:hat_stand