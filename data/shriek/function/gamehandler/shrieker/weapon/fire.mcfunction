advancement revoke @s only shriek:shrieker/fire
execute unless score .time shriekClock matches 0.. run return 0
execute unless entity @s[nbt={Inventory:[{Slot:4b,id:"minecraft:crossbow",components:{"minecraft:custom_data":{shrieker:1b}}}]}] run return 0

execute at @s run kill @e[type=minecraft:spectral_arrow,distance=..4,sort=nearest,limit=1]
function shriek:gamehandler/shrieker/weapon/empty_weapon
scoreboard players set @s shriek-hit 0
tag @s add .shriekSource
execute anchored eyes rotated ~-24 ~ run function shriek:gamehandler/shared/raycasting/start_ray {steps:25,step:0.5,targets:"@a[distance=..1.8,team=!Spectators,tag=!.shriekSource]",entity_callback:"shriek:gamehandler/shrieker/ray_hit",block_callback:"shriek:gamehandler/shrieker/ray_blocked",particle:"minecraft:electric_spark"}
execute if score @s shriek-hit matches 0 anchored eyes rotated ~-16 ~ run function shriek:gamehandler/shared/raycasting/start_ray {steps:25,step:0.5,targets:"@a[distance=..1.8,team=!Spectators,tag=!.shriekSource]",entity_callback:"shriek:gamehandler/shrieker/ray_hit",block_callback:"shriek:gamehandler/shrieker/ray_blocked",particle:"minecraft:electric_spark"}
execute if score @s shriek-hit matches 0 anchored eyes rotated ~-8 ~ run function shriek:gamehandler/shared/raycasting/start_ray {steps:25,step:0.5,targets:"@a[distance=..1.8,team=!Spectators,tag=!.shriekSource]",entity_callback:"shriek:gamehandler/shrieker/ray_hit",block_callback:"shriek:gamehandler/shrieker/ray_blocked",particle:"minecraft:electric_spark"}
execute if score @s shriek-hit matches 0 anchored eyes run function shriek:gamehandler/shared/raycasting/start_ray {steps:25,step:0.5,targets:"@a[distance=..1.8,team=!Spectators,tag=!.shriekSource]",entity_callback:"shriek:gamehandler/shrieker/ray_hit",block_callback:"shriek:gamehandler/shrieker/ray_blocked",particle:"minecraft:electric_spark"}
execute if score @s shriek-hit matches 0 anchored eyes rotated ~8 ~ run function shriek:gamehandler/shared/raycasting/start_ray {steps:25,step:0.5,targets:"@a[distance=..1.8,team=!Spectators,tag=!.shriekSource]",entity_callback:"shriek:gamehandler/shrieker/ray_hit",block_callback:"shriek:gamehandler/shrieker/ray_blocked",particle:"minecraft:electric_spark"}
execute if score @s shriek-hit matches 0 anchored eyes rotated ~16 ~ run function shriek:gamehandler/shared/raycasting/start_ray {steps:25,step:0.5,targets:"@a[distance=..1.8,team=!Spectators,tag=!.shriekSource]",entity_callback:"shriek:gamehandler/shrieker/ray_hit",block_callback:"shriek:gamehandler/shrieker/ray_blocked",particle:"minecraft:electric_spark"}
execute if score @s shriek-hit matches 0 anchored eyes rotated ~24 ~ run function shriek:gamehandler/shared/raycasting/start_ray {steps:25,step:0.5,targets:"@a[distance=..1.8,team=!Spectators,tag=!.shriekSource]",entity_callback:"shriek:gamehandler/shrieker/ray_hit",block_callback:"shriek:gamehandler/shrieker/ray_blocked",particle:"minecraft:electric_spark"}
tag @s remove .shriekSource

execute if score @s shriek-hit matches 1 run function shriek:gamehandler/shrieker/weapon/hit
execute if score @s shriek-hit matches 0 run function shriek:gamehandler/shrieker/weapon/miss
schedule function shriek:gamehandler/shrieker/timing 1s replace
