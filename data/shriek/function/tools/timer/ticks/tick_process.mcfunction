$execute if data storage shriek:dynamic_timers timers[{id:"$(id)",generation:$(generation)}] run function shriek:tools/timer/ticks/tick_active with storage shriek:dynamic_timers timers[{id:"$(id)"}]
