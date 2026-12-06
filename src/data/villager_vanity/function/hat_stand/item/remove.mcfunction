# FROM villager_vanity:hat_stand/interact/on_interaction

swing @p[tag=villager_vanity.interact_hat_stand,distance=..20] mainhand

playsound minecraft:block.bamboo_wood.step block @a ~ ~ ~ 1 2
execute if data entity @s item.components run function villager_vanity:hat_stand/item/item_macro_components with entity @s item
execute unless data entity @s item.components run function villager_vanity:hat_stand/item/item_macro with entity @s item
kill @s