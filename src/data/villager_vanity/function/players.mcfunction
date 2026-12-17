execute unless score @s villager_vanity.settings matches 0.. run scoreboard players enable @s villager_vanity.settings
execute if score @s villager_vanity.settings matches 1 run function villager_vanity:settings/switch
