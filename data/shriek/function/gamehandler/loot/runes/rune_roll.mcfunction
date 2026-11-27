scoreboard players set @s lootRuneGranted 0
scoreboard players set @s lootRuneAttempts 0
execute store result score @s lootRuneRoll run random value 1..7
$function shriek:gamehandler/loot/runes/rune_try {"slot":$(slot)}
