scoreboard players set @s shrieker-cd 120
execute if score .phase shriekPhase matches 1 run scoreboard players set @s shrieker-cd 60
scoreboard players set @s shrieker-reduce 60
scoreboard players set @s shriekPriority 2
function shriek:gamehandler/shrieker/weapon/empty_weapon
scoreboard players set @s shrSprintTicks 0
tag @s add shrieked
effect give @s minecraft:speed 10 0 true
title @s actionbar ["ꜱʜʀɪᴇᴋ ʜɪᴛ! - ",{"text":"Cooldown ","color":"gold"},{"score":{"name":"@s","objective":"shrieker-cd"}},{"text":"s","color":"gray"}]
playsound minecraft:entity.player.attack.strong master @s ~ ~ ~ 1 1 1
