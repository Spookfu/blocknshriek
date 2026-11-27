# List active timer IDs and their remaining time.
execute unless data storage shriek:dynamic_timers timers[0] run tellraw @a [{"text":"[TIMER] No active timers.","color":"gray"}]
execute if data storage shriek:dynamic_timers timers[0] store result score .timerListIndex dynamicTimer run data get storage shriek:dynamic_timers timers
execute if data storage shriek:dynamic_timers timers[0] run scoreboard players remove .timerListIndex dynamicTimer 1
execute if score .timerListIndex dynamicTimer matches 0.. store result storage shriek:dynamic_timers listIndex int 1 run scoreboard players get .timerListIndex dynamicTimer
execute if score .timerListIndex dynamicTimer matches 0.. run function shriek:tools/timer/tools/list_dispatch with storage shriek:dynamic_timers
