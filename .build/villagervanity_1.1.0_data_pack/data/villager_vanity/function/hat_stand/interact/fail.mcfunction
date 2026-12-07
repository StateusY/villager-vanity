# FROM villager_vanity:hat_stand/interact/on_interaction

tag @n[type=minecraft:interaction,tag=villager_vanity.hat_stand_interaction,nbt={interaction:{}},distance=..20] add villager_vanity.hat_stand_use_fail
data remove entity @n[type=minecraft:interaction,tag=villager_vanity.hat_stand_interaction,nbt={interaction:{}},distance=..20] interaction