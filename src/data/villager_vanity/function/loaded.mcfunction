tellraw @a [{"translate":"villager_vanity.tooltip","font":"villager_vanity:tooltip","color":"white","italic":false},{text:" ","font":"minecraft:default"},{"translate":"villager_vanity.loaded","font":"minecraft:default"}]

scoreboard objectives add villager_vanity.dummy dummy
# ^ technically a scoreboard just to store fakeplayers isn't needed as they can be stored in a scoreboard that already exists, but it's cleaner this way.
scoreboard objectives add villager_vanity.hit_count dummy
scoreboard objectives add villager_vanity.hit_timer dummy
scoreboard objectives add villager_vanity.rand_var_unweighed dummy
scoreboard objectives add villager_vanity.squish_timer dummy

# dialog settings
scoreboard objectives add villager_vanity.settings trigger