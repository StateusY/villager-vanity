# FROM villager_vanity:hat_stand/item/main

data merge entity @s {transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.65f,0.65f,0.65f],translation:[0.0f,0.35f,0f]},Tags:["villager_vanity.hat_stand_item"],item_display:head}
execute if entity @p[tag=villager_vanity.interact_hat_stand,distance=..20,tag=villager_vanity.hat_stand_offhand] run item replace entity @s contents from entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.offhand
execute if entity @p[tag=villager_vanity.interact_hat_stand,distance=..20,tag=!villager_vanity.hat_stand_offhand] run item replace entity @s contents from entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand
execute at @s rotated as @n[type=minecraft:item_display,tag=villager_vanity.hat_stand] run rotate @s ~ ~
ride @s mount @n[type=minecraft:item_display,tag=villager_vanity.hat_stand]
playsound minecraft:block.bamboo_wood.step block @a ~ ~ ~ 1 2

swing @p[tag=villager_vanity.interact_hat_stand,distance=..20,tag=!villager_vanity.hat_stand_offhand] mainhand
swing @p[tag=villager_vanity.interact_hat_stand,distance=..20,tag=villager_vanity.hat_stand_offhand] offhand

execute if entity @p[tag=villager_vanity.interact_hat_stand,distance=..20,tag=villager_vanity.hat_stand_offhand] run item modify entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.offhand {"type":"minecraft:set_count","count":-1,"add":true}
execute if entity @p[tag=villager_vanity.interact_hat_stand,distance=..20,tag=!villager_vanity.hat_stand_offhand] run item modify entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand {"type":"minecraft:set_count","count":-1,"add":true}