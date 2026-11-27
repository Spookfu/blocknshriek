# Add time to one named timer.
# Usage: function shriek:tools/timer/add {id:"timer-name",amount:5,unit:"seconds"}
$function shriek:tools/timer/adjust {id:"$(id)",operation:"add",amount:$(amount),unit:"$(unit)"}
