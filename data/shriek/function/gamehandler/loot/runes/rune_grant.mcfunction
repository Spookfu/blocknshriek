$scoreboard players set @s lootRuneSlot$(slot) $(rune)
$function shriek:gamehandler/loot/runes/rune_slot_restore {"slot":$(slot),"slotName":1,"pane":"red","color":"red"}
$scoreboard players add @s spellMask $(mask)
scoreboard players set @s lootRuneGranted 1
function shriek:gamehandler/loot/spells/spell_update
execute at @s run playsound minecraft:block.amethyst_cluster.break master @a ~ ~ ~ 1 2 1
execute at @s run particle minecraft:witch ~ ~ ~ 0 0 0 1 5 normal
execute at @s run particle minecraft:enchant ~ ~ ~ 0 0 0 1 5 normal
