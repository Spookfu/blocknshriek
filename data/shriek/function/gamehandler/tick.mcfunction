execute if score .time shriekClock matches 0.. run function shriek:gamehandler/shrieker/cleanup
execute if score .time shriekClock matches 0.. as @a[team=!Spectators] run function shriek:gamehandler/shrieker/shrieker-checker
execute if score .time shriekClock matches 0.. as @a[team=!Spectators] run function shriek:gamehandler/shrieker/reducers/movement
execute if entity @a[scores={mapKills=1}] run function shriek:gamehandler/start/fight-map/victory
