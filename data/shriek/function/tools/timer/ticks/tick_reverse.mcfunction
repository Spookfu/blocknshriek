$execute if score .timerIndex dynamicTimer matches 0.. run function shriek:tools/timer/ticks/tick_process with storage shriek:dynamic_timers snapshot[$(index)]
scoreboard players remove .timerIndex dynamicTimer 1
execute if score .timerIndex dynamicTimer matches 0.. store result storage shriek:dynamic_timers index int 1 run scoreboard players get .timerIndex dynamicTimer
execute if score .timerIndex dynamicTimer matches 0.. run function shriek:tools/timer/ticks/tick_reverse with storage shriek:dynamic_timers
