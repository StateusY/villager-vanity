# FROM villager_vanity:hat_stand/interact/on_interaction
# execute as armor_stand 

data remove entity @n[tag=villager_vanity.hat_stand_interaction,nbt={interaction:{}},distance=..2,type=minecraft:interaction] interaction

# hand motion
swing @p[tag=villager_vanity.interact_hat_stand,distance=..20] mainhand

# hat stand has no hat now
tag @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] remove villager_vanity.hat_equipped
tag @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] remove villager_vanity.armor_stand

# SFX
playsound minecraft:block.bamboo_wood.step block @a[distance=..20] ~ ~ ~ 1 2

# give item
execute store result score villager_vanity:temp villager_vanity.dummy run loot replace entity @a[tag=villager_vanity.interact_hat_stand,predicate=villager_vanity:empty_mainhand,distance=..16,limit=1] weapon.mainhand loot {type:entity,pools:[{rolls:1,entries:[{type:slots,slot_source:{type:slot_range,source:this,slots:"armor.head"}}]}]}
execute unless score villager_vanity:temp villager_vanity.dummy matches 1 run loot spawn ~ ~2 ~ loot {type:entity,pools:[{rolls:1,entries:[{type:slots,slot_source:{type:slot_range,source:this,slots:"armor.head"}}]}]}

# remove item
item replace entity @s armor.head with air