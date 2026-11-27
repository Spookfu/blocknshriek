# Stop a named timer: function shriek:tools/timer/stop {id:"timer-name"}
$data remove storage shriek:dynamic_timers timers[{id:"$(id)"}]
