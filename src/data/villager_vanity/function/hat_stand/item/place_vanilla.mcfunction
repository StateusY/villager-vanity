# FROM villager_vanity:hat_stand/item/main

# tag item display saying it has an item
tag @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] add villager_vanity.hat_equipped
tag @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] add villager_vanity.armor_stand

# modify the armor stand
data merge entity @s {Invulnerable:1b,Small:1b,DisabledSlots:4144959,Tags:["villager_vanity.hat_stand_vanilla"],NoGravity:1b,attributes:[{id:"minecraft:scale",base:1.2}]}

# move the armor stand downwards
tp @s ~ ~-0.64 ~

# rotate item to match hat stand
execute at @s rotated as @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] run rotate @s ~ ~

# set item of item display from player
execute if entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] run item replace entity @s armor.head from entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand

# SFX
playsound minecraft:item.armor.equip_leather block @a ~ ~ ~ 1 2

# hand movement
swing @p[tag=villager_vanity.interact_hat_stand,distance=..20,] mainhand

# remove item from hand
execute if entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] run item modify entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand {"type":"minecraft:set_count","count":-1,"add":true}