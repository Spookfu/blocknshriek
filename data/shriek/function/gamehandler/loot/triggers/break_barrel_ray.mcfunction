execute if block ~ ~ ~ minecraft:barrel run return run setblock ~ ~ ~ air destroy
execute unless block ~ ~ ~ air run return 0
scoreboard players remove @s raySteps 1
execute if score @s raySteps matches 1.. positioned ^ ^ ^0.1 run function shriek:gamehandler/loot/triggers/break_barrel_ray
