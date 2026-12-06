# FROM villager_vanity:blocks/switch

playsound minecraft:block.bamboo_wood.place block @a ~ ~ ~ 1 2

# rotation
data modify storage villager_vanity:temp rotation set value 0
execute store result storage villager_vanity:temp rotation int 0.1 run scoreboard players get $rotation villager_vanity.dummy

# variant
execute store result score @s villager_vanity.rand_var_unweighed run random value 1..25
execute store result storage villager_vanity:temp test_var int 1 run scoreboard players get @s villager_vanity.rand_var_unweighed
data modify storage villager_vanity:temp stand_variant set compute entity @s integer villager_vanity:rand_variant_weigh

function villager_vanity:hat_stand/macro with storage villager_vanity:temp