# Subtract time from one named timer.
# Usage: function shriek:tools/timer/subtract {id:"timer-name",amount:5,unit:"seconds"}
$function shriek:tools/timer/adjust {id:"$(id)",operation:"subtract",amount:$(amount),unit:"$(unit)"}
