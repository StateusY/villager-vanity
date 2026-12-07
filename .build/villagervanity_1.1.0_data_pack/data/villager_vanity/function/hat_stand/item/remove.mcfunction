# FROM villager_vanity:hat_stand/item/main

# hand motion
swing @p[tag=villager_vanity.interact_hat_stand,distance=..20] mainhand

# hat stand has no hat now
execute on vehicle run tag @s remove villager_vanity.hat_equipped

# SFX
playsound minecraft:block.bamboo_wood.step block @a ~ ~ ~ 1 2

# drop item
execute if data entity @s item.components run function villager_vanity:hat_stand/item/item_macro_components with entity @s item
execute unless data entity @s item.components run function villager_vanity:hat_stand/item/item_macro with entity @s item

# remove item display
kill @s