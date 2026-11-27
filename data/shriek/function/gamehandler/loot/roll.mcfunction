execute store result score @s lootRoll run random value 1..100
execute if score @s lootTrinket matches 1 store result score @s lootRoll run random value 1..200
$execute if score @s lootTrinket matches 0 if score @s lootRoll matches 1..$(runeEnd) run function shriek:gamehandler/loot/runes/rune_start
$execute if score @s lootTrinket matches 0 if score @s lootRoll matches $(trinketStart)..$(trinketEnd) run function shriek:gamehandler/loot/loot/trinket
$execute if score @s lootTrinket matches 0 if score @s lootRoll matches $(trapStart)..$(trapEnd) run function shriek:gamehandler/loot/loot/trap
$execute if score @s lootTrinket matches 1 if score @s lootRoll matches 1..$(ownedRuneEnd) run function shriek:gamehandler/loot/runes/rune_start
$execute if score @s lootTrinket matches 1 if score @s lootRoll matches $(ownedTrapStart)..$(ownedTrapEnd) run function shriek:gamehandler/loot/loot/trap
