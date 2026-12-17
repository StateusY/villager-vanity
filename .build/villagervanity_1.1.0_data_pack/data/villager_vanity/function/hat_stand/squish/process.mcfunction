# FROM villager_vanity:hat_stand/squish/loop

schedule function villager_vanity:hat_stand/squish/loop 2t

# increment
scoreboard players add @s villager_vanity.squish_timer 1

# animation (keyframe 2)
execute if score @s villager_vanity.squish_timer matches 2 run return run data merge entity @s {teleport_duration:1,interpolation_duration:1,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.01f,1.01f,1.01f],translation:[0.0f,0.5f,0.0f]}}

# reset
execute if score @s villager_vanity.squish_timer matches 4.. run tag @s remove villager_vanity.squishing