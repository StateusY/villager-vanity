execute on target unless entity @s[tag=villager_vanity.interact_hat_stand] run return 1
execute on target if items entity @s weapon.mainhand *[minecraft:custom_data~{"villager_vanity":{"block":{}}}] run return 1
execute on target if items entity @s weapon.mainhand *[minecraft:custom_data~{"cnk":{"block":{}}}] run return 1
# execute on target store result storage villager_vanity:temp item_slot int 1 run data get entity @s SelectedItem.components."minecraft:equippable".slot
execute on target unless data entity @s SelectedItem.components."minecraft:equippable"{"slot":"head"} unless items entity @s weapon.mainhand #villager_vanity:hat_stand_vanilla run return 1