# FROM villager_vanity:blocks

execute if predicate {type:any_of,terms:[{type:inverted,term:{type:location_check,predicate:{block:{blocks:"#villager_vanity:stand_ignores"}}}},{type:location_check,offsetY:-1,predicate:{block:{blocks:"#villager_vanity:stand_ignores"}}}]} run return run function villager_vanity:hat_stand/break
#execute unless block ~ ~ ~ #villager_vanity:air run return run function villager_vanity:hat_stand/break
#execute if block ~ ~-1 ~ #villager_vanity:air run return run function villager_vanity:hat_stand/break

# blue: niche thing here is to check the opposite and use return fail to create a function without actually making another file
#   - more of a "maintainability" change over performance, since now the check passes more often than not. Due to frequency, could be reverted.
execute unless score @s villager_vanity.hit_count matches 1.. run return fail
  # resets hit_count after some time
  execute if score @s villager_vanity.hit_timer matches 60 run scoreboard players reset @s villager_vanity.hit_count
  execute if score @s villager_vanity.hit_timer matches 60 run return run scoreboard players reset @s villager_vanity.hit_timer
  scoreboard players add @s villager_vanity.hit_timer 1