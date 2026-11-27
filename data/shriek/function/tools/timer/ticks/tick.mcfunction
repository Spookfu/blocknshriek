data modify storage shriek:dynamic_timers snapshot set from storage shriek:dynamic_timers timers
execute store result score .timerIndex dynamicTimer run data get storage shriek:dynamic_timers snapshot
scoreboard players remove .timerIndex dynamicTimer 1
execute if score .timerIndex dynamicTimer matches 0.. store result storage shriek:dynamic_timers index int 1 run scoreboard players get .timerIndex dynamicTimer
execute if score .timerIndex dynamicTimer matches 0.. run function shriek:tools/timer/ticks/tick_reverse with storage shriek:dynamic_timers
execute if data storage shriek:dynamic_timers timers[0] run schedule function shriek:tools/timer/tick 1t replace
data remove storage shriek:dynamic_timers snapshot
