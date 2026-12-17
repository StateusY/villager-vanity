# FROM villager_vanity:blocks/switch

# SFX
playsound minecraft:block.bamboo_wood.place block @a[distance=..20] ~ ~ ~ 1 2

# rotation
data modify storage villager_vanity:temp rotation set value 0
execute store result storage villager_vanity:temp rotation int 0.1 run scoreboard players get $rotation villager_vanity.dummy

# variant
execute store result score @s villager_vanity.rand_var_unweighed run random value 1..25
data modify storage villager_vanity:temp stand_variant set compute entity @s integer villager_vanity:rand_variant_weigh

# jarona
execute if score @s villager_vanity.rand_var_unweighed matches 24 run data modify storage villager_vanity:temp extra_tags set value ",'villager_vanity.jarona'"

function villager_vanity:hat_stand/macro with storage villager_vanity:temp