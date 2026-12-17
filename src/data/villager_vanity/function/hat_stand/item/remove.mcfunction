# FROM villager_vanity:hat_stand/item/main
# execute as item item_display

# hand motion
swing @p[tag=villager_vanity.interact_hat_stand,distance=..20] mainhand

# hat stand has no hat now
execute on vehicle run tag @s remove villager_vanity.hat_equipped

# SFX
playsound minecraft:block.bamboo_wood.step block @a[distance=..20] ~ ~ ~ 1 2

# drop item
loot spawn ~ ~ ~ loot {type:entity,pools:[{rolls:1,entries:[{type:slots,slot_source:{type:slot_range,source:this,slots:"contents"}}]}]}

# remove item display
kill