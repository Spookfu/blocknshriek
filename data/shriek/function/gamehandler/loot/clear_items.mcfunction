scoreboard players set @s lootTrinket 0
execute if items entity @s weapon.offhand *[minecraft:custom_data~{trinket:1b}] run item replace entity @s weapon.offhand with air
clear @s *[minecraft:custom_data~{trinket:1b}]
clear @s *[minecraft:custom_data~{trap:1b}]
clear @s *[minecraft:custom_data~{trap-modif:1}]
clear @s *[minecraft:custom_data~{trap-inter:1}]
clear @s *[minecraft:custom_data~{trap-floor:1}]
