# FROM villager_vanity:hit_hat_stand (adv)

advancement revoke @s only villager_vanity:hit_hat_stand requirement

tag @s add villager_vanity.hit_hat_stand
execute as @n[tag=villager_vanity.hat_stand_interaction,nbt={attack:{}},distance=..20,type=minecraft:interaction] run function villager_vanity:hat_stand/hit/on_interaction
tag @s remove villager_vanity.hit_hat_stand