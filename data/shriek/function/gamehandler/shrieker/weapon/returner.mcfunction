function shriek:gamehandler/shrieker/weapon/load_weapon
scoreboard players set @s shrieker-cd 0
tag @s remove shrieked
scoreboard players set @s shrSprintTicks 0
scoreboard players set @s shrieker-reduce 60
scoreboard players set @s shriekPriority 2
execute at @s run playsound block.amethyst_block.resonate master @s ~ ~ ~ 1 0.1 0.1
execute at @s run playsound entity.item.pickup master @s ~ ~ ~ 1 0.1 0.1
title @s actionbar ["ꜱʜʀɪᴇᴋᴇʀ ɪꜱ ɴᴏᴡ ",{"text":"ACTIVE","color":"green","bold":true}]
