execute at @s run playsound minecraft:block.flower_pot.break master @a ~ ~ ~ 1 2 1
execute if score .time shriekClock matches 0.. run function shriek:gamehandler/loot/shriekercooldowns/flower_pot
