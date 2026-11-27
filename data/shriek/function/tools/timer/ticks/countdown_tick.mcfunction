scoreboard players set .timerFire dynamicTimer 0
$execute store result score .timerWait dynamicTimer run data get storage shriek:dynamic_timers timers[{id:"$(id)"}].wait
scoreboard players remove .timerWait dynamicTimer 1
execute if score .timerWait dynamicTimer matches ..0 run scoreboard players set .timerFire dynamicTimer 1
$execute if score .timerWait dynamicTimer matches 1.. store result storage shriek:dynamic_timers timers[{id:"$(id)"}].wait int 1 run scoreboard players get .timerWait dynamicTimer
$execute if score .timerFire dynamicTimer matches 1 run data modify storage shriek:dynamic_timers timers[{id:"$(id)"}].wait set value $(interval)
$execute if score .timerFire dynamicTimer matches 1 unless data storage shriek:dynamic_timers timers[{id:"$(id)",on_tick:""}] run function shriek:tools/timer/ticks/invoke_tick with storage shriek:dynamic_timers timers[{id:"$(id)"}]
