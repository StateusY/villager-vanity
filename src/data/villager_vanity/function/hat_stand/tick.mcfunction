# FROM villager_vanity:blocks

execute unless block ~ ~ ~ #villager_vanity:air run return run function villager_vanity:hat_stand/break/break
execute if block ~ ~-1 ~ #villager_vanity:air run return run function villager_vanity:hat_stand/break/break
execute if score @s villager_vanity.hit_count matches 1.. run return run function villager_vanity:hat_stand/break/check
execute if score @s villager_vanity.squishing matches 1.. run return run function villager_vanity:hat_stand/squish/process