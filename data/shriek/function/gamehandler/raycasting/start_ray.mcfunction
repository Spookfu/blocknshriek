# scoreboard players set @s raySteps 50
# scoreboard players set @s raySuccess 0
# function shriek:gamehandler/raycasting/ray

execute unless entity @e[tag=rayMarker] run summon marker ~ ~ ~ {Tags:["rayMarker"]}

tp @e[tag=rayMarker] ~ ~ ~ ~ ~
scoreboard players set @e[tag=rayMarker] raySteps 100
scoreboard players set @e[tag=rayMarker] raySuccess 0
execute as @e[tag=rayMarker] at @s run function shriek:gamehandler/raycasting/ray
