# FROM villager_vanity:hat_stand/tick

execute if score @s villager_vanity.hit_timer matches 60 run scoreboard players reset @s villager_vanity.hit_count
execute if score @s villager_vanity.hit_timer matches 60 run return run scoreboard players reset @s villager_vanity.hit_timer
execute if score @s villager_vanity.hit_count matches 1..2 run return run scoreboard players add @s villager_vanity.hit_timer 1

function villager_vanity:hat_stand/break/break