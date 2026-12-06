# FROM villager_vanity:hat_stand/interact/main

# check player
execute on target unless entity @s[tag=villager_vanity.interact_hat_stand] run return fail
execute on target if items entity @s weapon.mainhand *[minecraft:custom_data~{"villager_vanity":{"block":{}}}] run return fail
execute on target if items entity @s weapon.mainhand *[minecraft:custom_data~{"cnk":{"block":{}}}] run return fail
execute on target unless predicate villager_vanity:hat_stand unless items entity @s weapon.mainhand #villager_vanity:hat_stand_vanilla run return fail

data remove entity @s interaction
# execute if items entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand *[minecraft:custom_data~{villager_vanity:{knife:true}}] if items entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.offhand * run return run function villager_vanity:hat_stand/item/offhand
execute on vehicle on passengers if entity @s[type=minecraft:item_display,tag=villager_vanity.hat_stand_item] at @s run function villager_vanity:hat_stand/item/remove
execute if items entity @p[tag=villager_vanity.interact_hat_stand,distance=..20] weapon.mainhand * at @s run return run function villager_vanity:hat_stand/item/main