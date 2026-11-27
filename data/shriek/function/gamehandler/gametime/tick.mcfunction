scoreboard players remove .time shriekClock 1
execute store result bossbar minecraft:game_timer value run scoreboard players get .time shriekClock
function shriek:gamehandler/gametime/display
execute if score .time shriekClock matches 60 run scoreboard players set .phase shriekPhase 1
execute if score .time shriekClock matches 60 run bossbar set minecraft:game_timer color yellow
execute if score .time shriekClock matches 1.. run schedule function shriek:gamehandler/gametime/tick 1s replace
