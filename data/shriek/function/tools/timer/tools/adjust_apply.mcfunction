execute store result score .timerAmount dynamicTimer run data get storage shriek:dynamic_timers adjustAmountTicks
$execute store result score .timerRemaining dynamicTimer run data get storage shriek:dynamic_timers timers[{id:"$(adjustId)"}].remaining
execute if data storage shriek:dynamic_timers {adjustOperation:"add"} run scoreboard players operation .timerRemaining dynamicTimer += .timerAmount dynamicTimer
execute if data storage shriek:dynamic_timers {adjustOperation:"subtract"} run scoreboard players operation .timerRemaining dynamicTimer -= .timerAmount dynamicTimer
$execute store result storage shriek:dynamic_timers timers[{id:"$(adjustId)"}].remaining int 1 run scoreboard players get .timerRemaining dynamicTimer
