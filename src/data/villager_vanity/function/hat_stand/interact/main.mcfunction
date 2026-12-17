# FROM villager_vanity:interact_hat_stand (adv)
# executes as interacting player

advancement revoke @s only villager_vanity:interact_hat_stand requirement

tag @s add villager_vanity.interact_hat_stand
execute as @n[tag=villager_vanity.hat_stand_interaction,nbt={interaction:{}},distance=..20,type=minecraft:interaction] at @s run function villager_vanity:hat_stand/interact/on_interaction
tag @s remove villager_vanity.interact_hat_stand