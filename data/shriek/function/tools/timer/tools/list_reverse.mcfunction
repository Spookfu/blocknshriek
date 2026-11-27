$tellraw @a [{"text":"[TIMER] $(id): $(remaining) ticks remaining","color":"yellow"}]
scoreboard players remove .timerListIndex dynamicTimer 1
execute if score .timerListIndex dynamicTimer matches 0.. store result storage shriek:dynamic_timers listIndex int 1 run scoreboard players get .timerListIndex dynamicTimer
execute if score .timerListIndex dynamicTimer matches 0.. run function shriek:tools/timer/tools/list_dispatch with storage shriek:dynamic_timers
