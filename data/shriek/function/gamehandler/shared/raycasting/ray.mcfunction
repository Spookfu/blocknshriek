# Target selectors are evaluated relative to the current ray position.
$execute if entity $(targets) run return run function shriek:gamehandler/shared/raycasting/hit_entity {targets:"$(targets)",entity_callback:"$(entity_callback)"}
$execute unless block ~ ~ ~ air run return run function shriek:gamehandler/shared/raycasting/hit_block {block_callback:"$(block_callback)"}
$particle $(particle) ~ ~ ~ 0 0 0 0 1 force
scoreboard players remove @s raySteps 1
$execute if score @s raySteps matches 1.. positioned ^ ^ ^$(step) run function shriek:gamehandler/shared/raycasting/ray {step:$(step),targets:"$(targets)",entity_callback:"$(entity_callback)",block_callback:"$(block_callback)",particle:"$(particle)"}
