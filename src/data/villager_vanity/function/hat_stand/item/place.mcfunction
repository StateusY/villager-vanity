# FROM villager_vanity:hat_stand/item/main
# execute as item item_display

# tag item display saying it has an item
tag @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] add villager_vanity.hat_equipped

# set transformations of item display
data merge entity @s {transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.568f,0.568f,0.568f],translation:[0.0f,0.405f,0f]},Tags:["villager_vanity.hat_stand_item"],item_display:head}

# set item of item display from player
item replace entity @s contents from entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand

# rotate item to match stand (not sure what this does)
# blue: remoted at @s since the previous function uses it
execute rotated as @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] run rotate @s ~ ~

# make item display a passenger of the root item display
ride @s mount @n[type=minecraft:item_display,tag=villager_vanity.hat_stand]

# SFX
playsound minecraft:item.armor.equip_leather block @a[distance=..20] ~ ~ ~ 1 2

# hand movement
swing @p[tag=villager_vanity.interact_hat_stand,distance=..20] mainhand

# remove item from hand
item modify entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand {"type":"minecraft:set_count","count":-1,"add":true}