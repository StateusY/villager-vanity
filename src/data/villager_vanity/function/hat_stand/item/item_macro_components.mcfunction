# FROM villager_vanity:hat_stand/item/remove

$loot spawn ~ ~-0.3 ~ loot {\
  "pools": [\
    {\
      "rolls": 1, \
      "entries": [ \
        { \
          "type": "minecraft:item", \
          "name": "$(id)", \
          "modifier": [ \
            { \
              "type": "minecraft:set_components", \
              "components": $(components) \
            } \
          ] \
        } \
      ] \
    } \
  ] \
}