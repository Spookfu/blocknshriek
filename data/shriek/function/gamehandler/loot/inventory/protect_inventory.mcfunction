advancement revoke @s only shriek:loot/protect_inventory
execute if score .time shriekClock matches 0.. run function shriek:gamehandler/loot/inventory/lock_inventory
