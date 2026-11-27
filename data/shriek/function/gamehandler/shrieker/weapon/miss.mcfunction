scoreboard players set @s shrieker-cd 60
execute if score .phase shriekPhase matches 1 run scoreboard players set @s shrieker-cd 30
scoreboard players set @s shrieker-reduce 60
scoreboard players set @s shriekPriority 2
function shriek:gamehandler/shrieker/weapon/empty_weapon
scoreboard players set @s shrSprintTicks 0
tag @s add shrieked
effect give @s minecraft:slowness 10 0 true
title @s actionbar ["ꜱʜʀɪᴇᴋ ᴍɪꜱꜱ. - ",{"text":"Cooldown ","color":"red"},{"score":{"name":"@s","objective":"shrieker-cd"}},{"text":"s","color":"gray"}]
playsound minecraft:entity.warden.sonic_boom master @s ~ ~ ~ 0.5 1 1
