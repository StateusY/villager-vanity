tellraw @a [{"translate":"villager_vanity.tooltip","font":"villager_vanity:tooltip","color":"white","italic":false},{text:" ","font":"minecraft:default"},{"translate":"villager_vanity.loaded","font":"minecraft:default"}]

scoreboard objectives add villager_vanity.dummy dummy
scoreboard objectives add villager_vanity.hit_count dummy
scoreboard objectives add villager_vanity.hit_timer dummy
scoreboard objectives add villager_vanity.rand_var_unweighed dummy
scoreboard objectives add villager_vanity.squishing dummy
scoreboard objectives add villager_vanity.squish_timer dummy

scoreboard players set $constant1 villager_vanity.dummy 1