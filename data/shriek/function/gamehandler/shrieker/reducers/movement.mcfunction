execute if score @s shrieker-reduce matches 1.. run scoreboard players remove @s shrieker-reduce 1
execute if score @s shrieker-reduce matches 0 run scoreboard players set @s shriekPriority 0
execute if score @s shrieker-cd matches 1.. if score @s shrJump > @s shrJumpPrev run function shriek:gamehandler/shrieker/reducers/jump
execute if score @s shrJump matches 0.. run scoreboard players operation @s shrJumpPrev = @s shrJump

execute if score @s shrieker-cd matches 1.. if score @s shrSprint > @s shrSprintPrev run scoreboard players add @s shrSprintTicks 1
execute unless score @s shrSprint > @s shrSprintPrev run scoreboard players set @s shrSprintTicks 0
execute if score @s shrieker-cd matches ..0 run scoreboard players set @s shrSprintTicks 0
execute if score @s shrSprint matches 0.. run scoreboard players operation @s shrSprintPrev = @s shrSprint
execute if score @s shrSprintTicks matches 40.. run function shriek:gamehandler/shrieker/reducers/sprinter
