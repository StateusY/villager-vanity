# FROM villager_vanity:hat_stand/place

$summon item_display ~ ~ ~ {item_display:"head",Tags:["villager_vanity.hat_stand","villager_vanity.block","smithed.block","smithed.entity","smithed.strict"$(extra_tags)],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.01f,1.01f,1.01f],translation:[0.0f,0.5f,0.0f]},item:{id:"minecraft:barrier",count:1,components:{"minecraft:item_name":$(item_name),"minecraft:item_model":"villager_vanity:hat_stand","minecraft:custom_model_data":{"floats":[$(stand_variant)]},"minecraft:custom_data":{"$jade:stack":{"id":"villager_vanity:hat_stand"}}}},Rotation:[$(rotation),0.0],Passengers:\
    [\
        {id:"minecraft:interaction",Tags:["villager_vanity.hat_stand_interaction","smithed.block","smithed.entity","smithed.strict"],height:0.65,width:0.65}\
    ]}
$summon armor_stand ~ ~-0.64 ~ {Invulnerable:1b,Small:1b,DisabledSlots:4144959,Tags:["villager_vanity.hat_stand_vanilla"],NoGravity:1b,attributes:[{id:"minecraft:scale",base:1.2}],Invisible:1b,Rotation:[$(rotation),0.0],Marker:1b}