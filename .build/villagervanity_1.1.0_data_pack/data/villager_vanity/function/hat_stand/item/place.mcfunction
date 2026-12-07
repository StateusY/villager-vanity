# FROM villager_vanity:hat_stand/item/main


# tag item display saying it has an item
tag @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] add villager_vanity.hat_equipped

# set transformations of item display
data merge entity @s {transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.65f,0.65f,0.65f],translation:[0.0f,0.35f,0f]},Tags:["villager_vanity.hat_stand_item"],item_display:head}

# set item of item display from player
execute if entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] run item replace entity @s contents from entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand

# rotate item to match stand (not sure what this does)
execute at @s rotated as @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] run rotate @s ~ ~

# make item display a passenger of the root item display
ride @s mount @n[type=minecraft:item_display,tag=villager_vanity.hat_stand]

# SFX
playsound minecraft:item.armor.equip_leather block @a ~ ~ ~ 1 2

# hand movement
swing @p[tag=villager_vanity.interact_hat_stand,distance=..20,] mainhand

# remove item from hand
execute if entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] run item modify entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand {"type":"minecraft:set_count","count":-1,"add":true}