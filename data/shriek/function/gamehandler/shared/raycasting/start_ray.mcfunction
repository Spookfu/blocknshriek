# Required arguments: steps, step, targets, entity_callback, block_callback, particle.
$scoreboard players set @s raySteps $(steps)
scoreboard players set @s raySuccess 0
$function shriek:gamehandler/shared/raycasting/ray {step:$(step),targets:"$(targets)",entity_callback:"$(entity_callback)",block_callback:"$(block_callback)",particle:"$(particle)"}
