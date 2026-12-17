# FROM villager_vanity:hat_stand/break/check OR villager_vanity:hat_stand/tick
# executed as root block item display

# SFX
playsound block.bamboo_wood.break block @a[distance=..20] ~ ~ ~ 1 2
particle minecraft:item{item:{id:"minecraft:stripped_oak_wood"}} ~ ~-0.25 ~ 0.3 0.1 0.3 0.1 20 normal @a[distance=..32]

# item
loot spawn ~ ~ ~ loot villager_vanity:hat_stand

# drop armor_stand items
execute if entity @s[tag=villager_vanity.armor_stand] as @n[tag=villager_vanity.hat_stand_vanilla,type=minecraft:armor_stand] run loot spawn ~ ~ ~ loot {type:entity,pools:[{rolls:1,entries:[{type:slots,slot_source:{type:slot_range,source:this,slots:"armor.head"}}]}]}

# drop item_display items
execute on passengers if entity @s[tag=villager_vanity.hat_stand_item,type=minecraft:item_display] run loot spawn ~ ~ ~ loot {type:entity,pools:[{rolls:1,entries:[{type:slots,slot_source:{type:slot_range,source:this,slots:"contents"}}]}]}

# remove
kill @n[tag=villager_vanity.hat_stand_vanilla,type=minecraft:armor_stand]
execute on passengers run kill
kill