# FROM villager_vanity:hat_stand/item/main
# executes as armor_stand

# tag item display saying it has an item
tag @n[tag=villager_vanity.hat_stand,type=minecraft:item_display] add villager_vanity.hat_equipped
tag @n[tag=villager_vanity.hat_stand,type=minecraft:item_display] add villager_vanity.armor_stand

# modify the armor stand
# data merge entity @s {Invulnerable:1b,Small:1b,DisabledSlots:4144959,Tags:["villager_vanity.hat_stand_vanilla"],NoGravity:1b,attributes:[{id:"minecraft:scale",base:1.2}],Invisible:1b}

# move the armor stand downwards
# tp @s ~ ~-0.64 ~

# rotate item to match hat stand
# execute at @s rotated as @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] run rotate @s ~ ~

# set item of item display from player
item replace entity @s armor.head from entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand

# SFX
playsound minecraft:item.armor.equip_leather block @a[distance=..20] ~ ~ ~ 1 2

# hand movement
swing @p[tag=villager_vanity.interact_hat_stand,distance=..20] mainhand

# remove item from hand
item modify entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand {"type":"minecraft:set_count","count":-1,"add":true}