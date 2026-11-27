# Debug
execute if score .functionDebug debug matches 1 run tellraw @a [{"text":"[DEBUG]","color":"blue","bold":true},{"text":" Running function hub/maps/sculk.mcfunction","color":"white","bold":false}]

kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{map:1b}}}}]
clear @s[nbt=!{Inventory:[{id:"minecraft:white_dye",Slot:4b}]}] white_dye[custom_data={shriek:1b,map:1b}]

playsound minecraft:entity.warden.listening_angry master @s[tag=!.mapConsideringBase] ~ ~ ~ 1 0.1 1
tag @s add .mapConsideringSculk
execute if entity @s[tag=!.mapConsideringBase] run function shriek:gamehandler/hub/maps/base

item replace entity @s armor.head with minecraft:oak_button[minecraft:equippable={slot:"head",camera_overlay:"minecraft:text/sculkmap"}]

item replace entity @s hotbar.4 with minecraft:white_dye[item_name="",minecraft:enchantment_glint_override=false,minecraft:custom_data={shriek:1b,map:1b},custom_model_data={strings:["select"]},consumable={consume_seconds:0,sound:"item.spyglass.use",has_consume_particles:0b},use_cooldown={seconds:0.5}]
execute at @s run kill @e[distance=1..4,type=item,nbt={Item:{components:{"minecraft:custom_data":{map:1b}}}}]
