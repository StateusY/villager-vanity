# FROM villager_vanity:hat_stand/interact/main
# executes as block interaction

# clear any tags
# tag @s[tag=villager_vanity.hat_stand_use_fail] remove villager_vanity.hat_stand_use_fail

# jarona
execute on vehicle if entity @s[tag=villager_vanity.jarona,tag=!villager_vanity.hat_equipped] unless score @s villager_vanity.squish_timer matches 1 if entity @a[tag=villager_vanity.interact_hat_stand,predicate=villager_vanity:empty_mainhand,distance=..16,limit=1] run function villager_vanity:hat_stand/squish/start

# put item in player mainhand if empty
execute on vehicle on passengers if entity @s[tag=villager_vanity.hat_stand_item,type=item_display] if entity @a[tag=villager_vanity.interact_hat_stand,predicate=villager_vanity:empty_mainhand,distance=..16,limit=1] run return run function villager_vanity:hat_stand/item/take
execute on vehicle if entity @s[tag=villager_vanity.armor_stand] if entity @a[tag=villager_vanity.interact_hat_stand,predicate=villager_vanity:empty_mainhand,distance=..16,limit=1] as @n[tag=villager_vanity.hat_stand_vanilla,type=minecraft:armor_stand] run return run function villager_vanity:hat_stand/item/take_vanilla

# check player for tag and illegal items
execute if function villager_vanity:hat_stand/interact/on_target run return run function villager_vanity:hat_stand/interact/fail

# run item placement
execute if items entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand * run function villager_vanity:hat_stand/item/main