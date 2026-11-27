# Debug
execute if score .functionDebug debug matches 1 run tellraw @a [{"text":"[DEBUG]","color":"blue","bold":true},{"text":" Running function hub/maps/stalking.mcfunction","color":"white","bold":false}]

kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{map:1b}}}}]
clear @s[nbt=!{Inventory:[{id:"minecraft:white_dye",Slot:4b}]}] white_dye[custom_data={infest:1b,map:1b}]

playsound minecraft:entity.creaking.death master @s[tag=!.mapConsideringBase] ~ ~ ~ 1 0.1 1
execute if entity @s[tag=!.mapConsideringBase] run function shriek:gamehandler/hub/maps/base
tag @s add .mapConsideringStalking

item replace entity @s armor.head with minecraft:oak_button[minecraft:equippable={slot:"head",camera_overlay:"minecraft:text/stalkmap"}]

item replace entity @s hotbar.4 with minecraft:white_dye[item_name="",minecraft:enchantment_glint_override=false,minecraft:custom_data={infest:1b,map:1b},custom_model_data={strings:["select"]},consumable={consume_seconds:0,sound:"item.spyglass.use",has_consume_particles:0b},use_cooldown={seconds:0.5}]
clear @s[nbt=!{Inventory:[{Slot:4b, components:{"minecraft:custom_data":{map:1b}}}]}] white_dye
execute at @s run kill @e[distance=1..4,type=item,nbt={Item:{components:{"minecraft:custom_data":{map:1b}}}}]
