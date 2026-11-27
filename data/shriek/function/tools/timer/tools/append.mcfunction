$data remove storage shriek:dynamic_timers timers[{id:"$(id)"}]
$data modify storage shriek:dynamic_timers timers append value {id:"$(id)",generation:$(generation),mode:"$(mode)",remaining:$(durationTicks),interval:$(intervalTicks),wait:$(intervalTicks),on_tick:"$(on_tick)",on_complete:"$(on_complete)"}
