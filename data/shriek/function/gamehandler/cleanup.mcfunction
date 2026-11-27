schedule clear shriek:gamehandler/shrieker/timing
schedule clear shriek:gamehandler/gametime/tick
kill @e[tag=rayMarker]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{shrieker:1b}}}}]
kill @e[type=minecraft:spectral_arrow,nbt={inGround:1b}]
tag @a remove .shriekSource
tag @a remove shrieked
advancement revoke @a only shriek:shrieker/fire
advancement revoke @a only shriek:loot/barrel
advancement revoke @a only shriek:loot/protect_inventory
scoreboard players set @a shrieker-cd 0
scoreboard players reset * mapKills
scoreboard players set .time shriekClock -1
bossbar set minecraft:game_timer visible false
effect clear @a minecraft:speed
effect clear @a minecraft:slowness
