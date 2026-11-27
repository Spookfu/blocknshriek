scoreboard players enable @a shriek.start
scoreboard players enable @a shriek.end
scoreboard players enable @a shriek.addloot
execute as @a[scores={broke_flower_pot=1..}] run function shriek:gamehandler/loot/triggers/flower_pot
scoreboard players set @a[scores={broke_flower_pot=1..}] broke_flower_pot 0
execute as @a[scores={broke_decorated_pot=1..}] run function shriek:gamehandler/loot/triggers/pot
scoreboard players set @a[scores={broke_decorated_pot=1..}] broke_decorated_pot 0
execute as @a[scores={shriek.clear=1..}] if score game gameHandler matches 1 run function shriek:gamehandler/loot/runes/clear_runes
execute as @a[scores={shriek.clear=1..}] if score game gameHandler matches 1 run function shriek:gamehandler/loot/clear_items
scoreboard players reset @a[scores={shriek.clear=1..}] shriek.clear
scoreboard players enable @a shriek.clear
