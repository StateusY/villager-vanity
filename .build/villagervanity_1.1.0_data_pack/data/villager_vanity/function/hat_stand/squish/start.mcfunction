# FROM villager_vanity:hat_stand/interact/on_interaction

# allows the hat stand to pop up again before being squished again
execute if score @s villager_vanity.squish_timer matches 1 run return fail

# set variables
scoreboard players set @s villager_vanity.squishing 1
scoreboard players set @s villager_vanity.squish_timer 0

# SFX
playsound villager_vanity:block.hat_stand.jarona block @a ~ ~ ~ 1 1

# animation (keyframe 1)
data merge entity @s {teleport_duration:0,interpolation_duration:0}
data merge entity @s {transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.01f,0.5f,1.01f],translation:[0.0f,0.26f,0.0f]}}