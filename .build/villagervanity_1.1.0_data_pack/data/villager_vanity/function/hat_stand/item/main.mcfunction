# FROM villager_vanity:hat_stand/interact/on_interaction
# execute as block interaction

data remove entity @s interaction

# remove any items if they are on there
execute on vehicle on passengers if entity @s[tag=villager_vanity.hat_stand_item,type=item_display] run function villager_vanity:hat_stand/item/remove
execute on vehicle if entity @s[tag=villager_vanity.armor_stand] as @n[tag=villager_vanity.hat_stand_vanilla,type=armor_stand] if entity @s run function villager_vanity:hat_stand/item/remove_vanilla

# place the item
# blue: removed `at @s`, `execute summon` can't spawn an entity outside the position. The `if items` usage here is good. `minecraft:` namespaces are unnecessary storage drain.
execute if items entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand #head_armor as @n[tag=villager_vanity.hat_stand_vanilla,type=armor_stand] run return run function villager_vanity:hat_stand/item/place_vanilla
execute summon item_display at @s run function villager_vanity:hat_stand/item/place