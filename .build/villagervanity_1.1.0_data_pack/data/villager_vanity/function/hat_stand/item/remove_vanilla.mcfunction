# FROM villager_vanity:hat_stand/item/main

# hand motion
swing @p[tag=villager_vanity.interact_hat_stand,distance=..20] mainhand

# hat stand has no hat now
tag @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] remove villager_vanity.hat_equipped
tag @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] remove villager_vanity.armor_stand

# SFX
playsound minecraft:block.bamboo_wood.step block @a ~ ~ ~ 1 2

# drop item
execute if data entity @s equipment.head.components run function villager_vanity:hat_stand/item/item_macro_components with entity @s equipment.head
execute unless data entity @s equipment.head.components run function villager_vanity:hat_stand/item/item_macro with entity @s equipment.head

# remove armor stand
kill @s