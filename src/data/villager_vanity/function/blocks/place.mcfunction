# FROM villager_vanity:block (adv)

advancement revoke @s only villager_vanity:block

execute store result score $reach villager_vanity.dummy run attribute @s minecraft:block_interaction_range get 2
scoreboard players set $raycast_distance villager_vanity.dummy 0
execute at @s anchored eyes positioned ^ ^ ^ anchored feet run function villager_vanity:blocks/ray