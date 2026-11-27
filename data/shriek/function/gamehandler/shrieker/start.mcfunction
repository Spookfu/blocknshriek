scoreboard players set @s shrieker-cd 30
scoreboard players set @s shriek-hit 0
scoreboard players set @s shrSprintTicks 0
scoreboard players set @s shrSprintPrev 0
scoreboard players set @s shrJumpPrev 0
execute if score @s shrSprint matches 0.. run scoreboard players operation @s shrSprintPrev = @s shrSprint
execute if score @s shrJump matches 0.. run scoreboard players operation @s shrJumpPrev = @s shrJump
tag @s add shrieked
function shriek:gamehandler/shrieker/weapon/empty_weapon
