execute unless score @s shrieker-cd matches -2147483648..2147483647 run scoreboard players set @s shrieker-cd 0
execute unless score @s shriekReduction matches -2147483648..2147483647 run scoreboard players set @s shriekReduction 0
scoreboard players operation @s shriekReduction = @s shrieker-cd
$scoreboard players remove @s shrieker-cd $(seconds)
execute if score @s shrieker-cd matches ..0 run scoreboard players set @s shrieker-cd 0
scoreboard players operation @s shriekReduction -= @s shrieker-cd
execute if score @s shrieker-cd matches 0 if entity @s[tag=shrieked] run function shriek:gamehandler/shrieker/weapon/returner
execute if score @s shrieker-cd matches 1.. if entity @s[tag=shrieked] run function shriek:gamehandler/shrieker/weapon/empty_weapon
