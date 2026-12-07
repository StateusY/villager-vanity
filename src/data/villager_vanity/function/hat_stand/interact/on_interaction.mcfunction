# FROM villager_vanity:hat_stand/interact/main

# clear any tags
tag @s remove villager_vanity.hat_stand_use_fail

# jarona
execute on target unless items entity @s weapon.mainhand * as @n[type=minecraft:interaction,tag=villager_vanity.hat_stand_interaction,nbt={interaction:{}},distance=..20] on vehicle unless entity @s[tag=villager_vanity.hat_equipped] if entity @s[tag=villager_vanity.jarona] run function villager_vanity:hat_stand/squish/start

# put item in player mainhand if empty (TODO) (i want to make it use villager_vanity:hat_stand/interact/take and just place the hat in the players mainhand)
execute on target unless items entity @s weapon.mainhand * as @n[type=minecraft:interaction,tag=villager_vanity.hat_stand_interaction,nbt={interaction:{}},distance=..20] on vehicle on passengers if entity @s[type=minecraft:item_display,tag=villager_vanity.hat_stand_item] run function villager_vanity:hat_stand/item/remove

# check player for tag and illegal items
execute on target unless entity @s[tag=villager_vanity.interact_hat_stand] run function villager_vanity:hat_stand/interact/fail
execute on target if items entity @s weapon.mainhand *[minecraft:custom_data~{"villager_vanity":{"block":{}}}] run function villager_vanity:hat_stand/interact/fail
execute on target if items entity @s weapon.mainhand *[minecraft:custom_data~{"cnk":{"block":{}}}] run function villager_vanity:hat_stand/interact/fail
execute on target unless predicate villager_vanity:hat_stand unless items entity @s weapon.mainhand #villager_vanity:hat_stand_vanilla run function villager_vanity:hat_stand/interact/fail

execute if entity @s[tag=villager_vanity.hat_stand_use_fail] run return fail

# remove the interaction's tag saying it was interacted with - this is so older interactions are not caught in the execute as that runs this function (in villager_vanity:hat_stand/interact/main)
data remove entity @s interaction

# run item placement
execute if items entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand * at @s run return run function villager_vanity:hat_stand/item/main