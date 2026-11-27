# Start or replace a named timer.
# Required fields: id, mode (delay/countdown), duration, unit (ticks/seconds/minutes),
# interval, intervalUnit, on_tick (function ID or empty), on_complete (function ID).
# Callbacks receive {id:"...",remaining:<ticks>}. Countdown on_tick runs at each interval.
# Example: function shriek:tools/timer/start {id:"door-close",mode:"delay",duration:5,unit:"seconds",interval:1,intervalUnit:"seconds",on_tick:"",on_complete:"shriek:example/door_close"}
$data modify storage shriek:dynamic_timers id set value "$(id)"
$data modify storage shriek:dynamic_timers mode set value "$(mode)"
$data modify storage shriek:dynamic_timers duration set value $(duration)
$data modify storage shriek:dynamic_timers unit set value "$(unit)"
$data modify storage shriek:dynamic_timers interval set value $(interval)
$data modify storage shriek:dynamic_timers intervalUnit set value "$(intervalUnit)"
$data modify storage shriek:dynamic_timers on_tick set value "$(on_tick)"
$data modify storage shriek:dynamic_timers on_complete set value "$(on_complete)"
data modify storage shriek:dynamic_timers valid set value 1b
execute unless data storage shriek:dynamic_timers {mode:"delay"} unless data storage shriek:dynamic_timers {mode:"countdown"} run data modify storage shriek:dynamic_timers valid set value 0b
execute unless data storage shriek:dynamic_timers {unit:"ticks"} unless data storage shriek:dynamic_timers {unit:"seconds"} unless data storage shriek:dynamic_timers {unit:"minutes"} run data modify storage shriek:dynamic_timers valid set value 0b
execute unless data storage shriek:dynamic_timers {intervalUnit:"ticks"} unless data storage shriek:dynamic_timers {intervalUnit:"seconds"} unless data storage shriek:dynamic_timers {intervalUnit:"minutes"} run data modify storage shriek:dynamic_timers valid set value 0b
execute if data storage shriek:dynamic_timers {on_complete:""} run data modify storage shriek:dynamic_timers valid set value 0b

scoreboard players set .timerMultiplier dynamicTimer 1
scoreboard players set .timerDuration dynamicTimer 0
scoreboard players set .timerInterval dynamicTimer 0
scoreboard players set .timerTwenty dynamicTimer 20
scoreboard players set .timerMinute dynamicTimer 1200
execute store result score .timerDuration dynamicTimer run data get storage shriek:dynamic_timers duration
execute store result score .timerInterval dynamicTimer run data get storage shriek:dynamic_timers interval
execute if data storage shriek:dynamic_timers {unit:"seconds"} run scoreboard players operation .timerMultiplier dynamicTimer = .timerTwenty dynamicTimer
execute if data storage shriek:dynamic_timers {unit:"minutes"} run scoreboard players operation .timerMultiplier dynamicTimer = .timerMinute dynamicTimer
scoreboard players operation .timerDuration dynamicTimer *= .timerMultiplier dynamicTimer
scoreboard players set .timerMultiplier dynamicTimer 1
execute if data storage shriek:dynamic_timers {intervalUnit:"seconds"} run scoreboard players operation .timerMultiplier dynamicTimer = .timerTwenty dynamicTimer
execute if data storage shriek:dynamic_timers {intervalUnit:"minutes"} run scoreboard players operation .timerMultiplier dynamicTimer = .timerMinute dynamicTimer
scoreboard players operation .timerInterval dynamicTimer *= .timerMultiplier dynamicTimer
execute if score .timerDuration dynamicTimer matches ..0 run data modify storage shriek:dynamic_timers valid set value 0b
execute if score .timerInterval dynamicTimer matches ..0 run data modify storage shriek:dynamic_timers valid set value 0b
execute store result storage shriek:dynamic_timers durationTicks int 1 run scoreboard players get .timerDuration dynamicTimer
execute store result storage shriek:dynamic_timers intervalTicks int 1 run scoreboard players get .timerInterval dynamicTimer

execute if data storage shriek:dynamic_timers {valid:1b} run scoreboard players add .timerGeneration dynamicTimer 1
execute if data storage shriek:dynamic_timers {valid:1b} store result storage shriek:dynamic_timers generation int 1 run scoreboard players get .timerGeneration dynamicTimer
execute if data storage shriek:dynamic_timers {valid:1b} run function shriek:tools/timer/tools/append with storage shriek:dynamic_timers
execute if data storage shriek:dynamic_timers {valid:1b} run schedule function shriek:tools/timer/tick 1t replace
execute unless data storage shriek:dynamic_timers {valid:1b} run tellraw @a [{"text":"[Timer] Invalid timer settings. Check mode, units, positive duration/interval, and on_complete.","color":"red"}]
