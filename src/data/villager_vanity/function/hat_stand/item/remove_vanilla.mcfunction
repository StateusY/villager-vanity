# FROM villager_vanity:hat_stand/item/main
# executes as armor stand

# hand motion
swing @p[tag=villager_vanity.interact_hat_stand,distance=..20] mainhand

# hat stand has no hat now
tag @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] remove villager_vanity.hat_equipped
tag @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] remove villager_vanity.armor_stand

# SFX
playsound minecraft:block.bamboo_wood.step block @a[distance=..20] ~ ~ ~ 1 2

# drop item
loot spawn ~ ~ ~ loot {type:entity,pools:[{rolls:1,entries:[{type:slots,slot_source:{type:slot_range,source:this,slots:"armor.head"}}]}]}

# remove item
item replace entity @s armor.head with air