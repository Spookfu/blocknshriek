scoreboard players set @s lootRuneGranted 0
execute if score @s lootRuneSlot0 matches 0 run function shriek:gamehandler/loot/runes/rune_roll {"slot":0}
execute if score @s lootRuneGranted matches 0 if score @s lootRuneSlot1 matches 0 run function shriek:gamehandler/loot/runes/rune_roll {"slot":1}
execute if score @s lootRuneGranted matches 0 if score @s lootRuneSlot2 matches 0 run function shriek:gamehandler/loot/runes/rune_roll {"slot":2}
