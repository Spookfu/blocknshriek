scoreboard players set .time shriekClock 600
scoreboard players set .phase shriekPhase 0
scoreboard players set .sixty shriekClock 60
bossbar set minecraft:game_timer max 600
bossbar set minecraft:game_timer value 600
bossbar set minecraft:game_timer players @a
bossbar set minecraft:game_timer color red
function shriek:gamehandler/gametime/display
bossbar set minecraft:game_timer visible true
schedule function shriek:gamehandler/gametime/tick 1s replace
