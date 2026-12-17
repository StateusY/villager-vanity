# FROM villager_vanity:hat_stand/hit/main
# executes as block interaction

execute on target unless entity @s[tag=villager_vanity.hit_hat_stand] run return fail

data remove entity @s attack
execute on vehicle at @s run function villager_vanity:hat_stand/hit/on_display