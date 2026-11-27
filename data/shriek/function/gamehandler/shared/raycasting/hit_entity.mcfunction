# The entity callback runs as each matching target; @s remains the ray caster here.
scoreboard players set @s raySuccess 1
$execute as $(targets) at @s run function $(entity_callback)
