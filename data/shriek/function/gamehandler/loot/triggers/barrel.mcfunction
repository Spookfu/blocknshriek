advancement revoke @s only shriek:loot/barrel
function shriek:gamehandler/loot/triggers/break_barrel
execute if score .time shriekClock matches 0.. run function shriek:gamehandler/loot/shriekercooldowns/barrel
