# FROM villager_vanity:blocks/ray OR villager_vanity:blocks/place

execute if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity.block align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
execute positioned ~ ~1 ~ if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity.block align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
execute positioned ~ ~-1 ~ if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity.block align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
execute positioned ~1 ~ ~ if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity.block align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
execute positioned ~-1 ~ ~ if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity.block align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
execute positioned ~ ~ ~1 if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity.block align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup
execute positioned ~ ~ ~-1 if block ~ ~ ~ #villager_vanity:player_heads if data block ~ ~ ~ components."minecraft:custom_data".villager_vanity.block align xyz positioned ~0.5 ~ ~0.5 run return run function villager_vanity:blocks/setup

scoreboard players add $raycast_distance villager_vanity.dummy 1

execute if score $raycast_distance villager_vanity.dummy < $reach villager_vanity.dummy positioned ^ ^ ^0.5 run function villager_vanity:blocks/ray