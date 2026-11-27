$execute store result score .timerRemaining dynamicTimer run data get storage shriek:dynamic_timers timers[{id:"$(id)"}].remaining
scoreboard players remove .timerRemaining dynamicTimer 1
$execute store result storage shriek:dynamic_timers timers[{id:"$(id)"}].remaining int 1 run scoreboard players get .timerRemaining dynamicTimer
$execute if score .timerRemaining dynamicTimer matches ..0 run function shriek:tools/timer/complete with storage shriek:dynamic_timers timers[{id:"$(id)"}]
$execute if score .timerRemaining dynamicTimer matches 1.. if data storage shriek:dynamic_timers timers[{id:"$(id)",mode:"countdown"}] run function shriek:tools/timer/ticks/countdown_tick with storage shriek:dynamic_timers timers[{id:"$(id)"}]
