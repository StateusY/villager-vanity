# FROM villager_vanity:hat_stand/interact/on_interaction

# hand motion
swing @p[tag=villager_vanity.interact_hat_stand,distance=..20] mainhand

# set variables
tag @s add villager_vanity.squishing
scoreboard players set @s villager_vanity.squish_timer 0

# SFX
playsound villager_vanity:block.hat_stand.jarona block @a[distance=..20] ~ ~ ~ 1 1

# animation (keyframe 1)
data merge entity @s {teleport_duration:0,interpolation_duration:0,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.01f,0.5f,1.01f],translation:[0.0f,0.26f,0.0f]}}

function villager_vanity:hat_stand/squish/loop