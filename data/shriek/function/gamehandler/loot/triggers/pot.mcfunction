execute at @s run playsound minecraft:block.decorated_pot.break master @a ~ ~ ~ 1 1.5 1
execute if score .time shriekClock matches 0.. run function shriek:gamehandler/loot/shriekercooldowns/pot
