# Adjust one named timer's remaining time.
# Call with {id:"timer-name",operation:"add"|"subtract",amount:5,unit:"ticks"|"seconds"|"minutes"}.
$data modify storage shriek:dynamic_timers adjustId set value "$(id)"
$data modify storage shriek:dynamic_timers adjustOperation set value "$(operation)"
$data modify storage shriek:dynamic_timers adjustUnit set value "$(unit)"
$data modify storage shriek:dynamic_timers adjustAmount set value $(amount)
data modify storage shriek:dynamic_timers adjustValid set value 1b
execute unless data storage shriek:dynamic_timers {adjustOperation:"add"} unless data storage shriek:dynamic_timers {adjustOperation:"subtract"} run data modify storage shriek:dynamic_timers adjustValid set value 0b
execute unless data storage shriek:dynamic_timers {adjustUnit:"ticks"} unless data storage shriek:dynamic_timers {adjustUnit:"seconds"} unless data storage shriek:dynamic_timers {adjustUnit:"minutes"} run data modify storage shriek:dynamic_timers adjustValid set value 0b
execute store result score .timerAmount dynamicTimer run data get storage shriek:dynamic_timers adjustAmount
scoreboard players set .timerMultiplier dynamicTimer 1
scoreboard players set .timerTwenty dynamicTimer 20
scoreboard players set .timerMinute dynamicTimer 1200
execute if data storage shriek:dynamic_timers {adjustUnit:"seconds"} run scoreboard players operation .timerMultiplier dynamicTimer = .timerTwenty dynamicTimer
execute if data storage shriek:dynamic_timers {adjustUnit:"minutes"} run scoreboard players operation .timerMultiplier dynamicTimer = .timerMinute dynamicTimer
scoreboard players operation .timerAmount dynamicTimer *= .timerMultiplier dynamicTimer
execute if score .timerAmount dynamicTimer matches ..0 run data modify storage shriek:dynamic_timers adjustValid set value 0b
execute store result storage shriek:dynamic_timers adjustAmountTicks int 1 run scoreboard players get .timerAmount dynamicTimer

$execute if data storage shriek:dynamic_timers {adjustValid:1b} if data storage shriek:dynamic_timers timers[{id:"$(id)"}] run function shriek:tools/timer/tools/adjust_apply with storage shriek:dynamic_timers
$execute if data storage shriek:dynamic_timers {adjustValid:1b} unless data storage shriek:dynamic_timers timers[{id:"$(id)"}] run tellraw @a [{"text":"[Timer] No active timer has that ID.","color":"red"}]
execute unless data storage shriek:dynamic_timers {adjustValid:1b} run tellraw @a [{"text":"[Timer] Invalid adjustment. Use add/subtract, a positive amount, and ticks/seconds/minutes.","color":"red"}]
data remove storage shriek:dynamic_timers adjustValid
data remove storage shriek:dynamic_timers adjustId
data remove storage shriek:dynamic_timers adjustOperation
data remove storage shriek:dynamic_timers adjustUnit
data remove storage shriek:dynamic_timers adjustAmount
data remove storage shriek:dynamic_timers adjustAmountTicks
