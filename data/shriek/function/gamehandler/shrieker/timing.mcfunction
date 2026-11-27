scoreboard players remove @a[tag=shrieked,scores={shrieker-cd=1..}] shrieker-cd 1
execute as @a[tag=shrieked,scores={shrieker-cd=1..}] run function shriek:gamehandler/shrieker/weapon/empty_weapon
execute as @a[tag=shrieked,scores={shrieker-cd=..0}] run function shriek:gamehandler/shrieker/weapon/returner
execute if entity @a[tag=shrieked] run schedule function shriek:gamehandler/shrieker/timing 1s replace
