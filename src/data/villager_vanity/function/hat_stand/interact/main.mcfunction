# FROM villager_vanity:interact_hat_stand (adv)

advancement revoke @s only villager_vanity:interact_hat_stand

tag @s add villager_vanity.interact_hat_stand
execute as @n[type=minecraft:interaction,tag=villager_vanity.hat_stand_interaction,nbt={interaction:{}},distance=..20] at @s run function villager_vanity:hat_stand/interact/on_interaction
tag @s remove villager_vanity.interact_hat_stand