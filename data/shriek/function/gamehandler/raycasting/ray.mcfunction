# execute unless block ~ ~ ~ air run return run function shriek:gamehandler/raycasting/hit_block
# scoreboard players remove @s raySteps 1
# execute if score @s raySteps matches 1.. if score @s raySuccess matches 0 positioned ^ ^ ^0.1 run function shriek:gamehandler/raycasting/ray
execute at @e[tag=rayMarker] run particle electric_spark ^ ^ ^3 0 0 0 0 1 force
execute unless block ~ ~ ~ air run function shriek:gamehandler/raycasting/hit_block
scoreboard players remove @s raySteps 1
tp @s ^ ^ ^1
execute if score @s raySteps matches 1.. if score @s raySuccess matches 0 at @s run function shriek:gamehandler/raycasting/ray

kill @e[tag=rayMarker]