# FROM villager_vanity:hat_stand/interact/on_interaction
# execute as item item_display 

execute on vehicle on passengers as @s[tag=villager_vanity.hat_stand_interaction,nbt={interaction:{}},distance=..2,type=minecraft:interaction] run data remove entity @s interaction

# hand motion
swing @p[tag=villager_vanity.interact_hat_stand,distance=..20] mainhand

# hat stand has no hat now
execute on vehicle run tag @s remove villager_vanity.hat_equipped

# SFX
playsound minecraft:block.bamboo_wood.step block @a[distance=..20] ~ ~ ~ 1 2

# give item
execute store result score villager_vanity:temp villager_vanity.dummy run loot replace entity @a[tag=villager_vanity.interact_hat_stand,predicate=villager_vanity:empty_mainhand,distance=..16,limit=1] weapon.mainhand loot {type:entity,pools:[{rolls:1,entries:[{type:slots,slot_source:{type:slot_range,source:this,slots:"contents"}}]}]}
execute unless score villager_vanity:temp villager_vanity.dummy matches 1 run loot spawn ~ ~2 ~ loot {type:entity,pools:[{rolls:1,entries:[{type:slots,slot_source:{type:slot_range,source:this,slots:"contents"}}]}]}

kill