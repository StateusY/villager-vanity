schedule function villager_vanity:tick_4 4t
# blue: can be slower; the higher the less lag but less responsive.

# blue: load balancing technique is to use periodic_tick, so every item display is ticked at different times to level out the MSPT (but slightly increase average)
execute as @e[tag=villager_vanity.block,type=item_display] at @s run function villager_vanity:blocks

execute as @a run function villager_vanity:players