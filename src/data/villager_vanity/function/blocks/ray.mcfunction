# FROM villager_vanity:blocks/ray OR villager_vanity:blocks/place
scoreboard players add $raycast_distance villager_vanity.dummy 1

# blue: 20% more efficient, despite the extra half a scoreboard command when it passes. Less sub-commands as they're all pushed to after it's found.

execute unless predicate {type:any_of,terms:[{type:location_check,predicate:{block:{blocks:"#villager_vanity:player_heads",predicates:{"minecraft:custom_data":{villager_vanity:{}}}}}},{type:location_check,offsetY:1,predicate:{block:{blocks:"#villager_vanity:player_heads",predicates:{"minecraft:custom_data":{villager_vanity:{}}}}}},{type:location_check,offsetY:-1,predicate:{block:{blocks:"#villager_vanity:player_heads",predicates:{"minecraft:custom_data":{villager_vanity:{}}}}}},{type:location_check,offsetX:1,predicate:{block:{blocks:"#villager_vanity:player_heads",predicates:{"minecraft:custom_data":{villager_vanity:{}}}}}},{type:location_check,offsetX:-1,predicate:{block:{blocks:"#villager_vanity:player_heads",predicates:{"minecraft:custom_data":{villager_vanity:{}}}}}},{type:location_check,offsetZ:1,predicate:{block:{blocks:"#villager_vanity:player_heads",predicates:{"minecraft:custom_data":{villager_vanity:{}}}}}},{type:location_check,offsetZ:-1,predicate:{block:{blocks:"#villager_vanity:player_heads",predicates:{"minecraft:custom_data":{villager_vanity:{}}}}}}]} run return run execute if score $raycast_distance villager_vanity.dummy < $reach villager_vanity.dummy positioned ^ ^ ^0.5 run function villager_vanity:blocks/ray

  execute if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
  execute positioned ~ ~1 ~ if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
  execute positioned ~ ~-1 ~ if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
  execute positioned ~1 ~ ~ if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
  execute positioned ~-1 ~ ~ if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
  execute positioned ~ ~ ~1 if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
  execute positioned ~ ~ ~-1 if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run function villager_vanity:blocks/setup


# before -------------

#execute if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
#execute positioned ~ ~1 ~ if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
#execute positioned ~ ~-1 ~ if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
#execute positioned ~1 ~ ~ if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
#execute positioned ~-1 ~ ~ if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
#execute positioned ~ ~ ~1 if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
#execute positioned ~ ~ ~-1 if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
#
#scoreboard players add $raycast_distance villager_vanity.dummy 1
#
#
#execute if score $raycast_distance villager_vanity.dummy < $reach villager_vanity.dummy positioned ^ ^ ^0.5 run function villager_vanity:blocks/ray