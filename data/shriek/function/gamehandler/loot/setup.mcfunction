scoreboard players set @s lootRoll 0
scoreboard players set @s lootTrinket 0
scoreboard players set @s lootRuneRoll 0
scoreboard players set @s lootRuneAttempts 0
scoreboard players set @s lootRuneGranted 0
scoreboard players set @s lootRuneSlot0 0
scoreboard players set @s lootRuneSlot1 0
scoreboard players set @s lootRuneSlot2 0
scoreboard players set @s spellMask 0
execute if items entity @s weapon.offhand minecraft:amethyst_shard[minecraft:custom_data~{trinket:1b}] run scoreboard players set @s lootTrinket 1
execute if entity @s[team=Red] run function shriek:gamehandler/loot/setup_team {"pane":"red","color":"red"}
execute if entity @s[team=Orange] run function shriek:gamehandler/loot/setup_team {"pane":"orange","color":"gold"}
execute if entity @s[team=Yellow] run function shriek:gamehandler/loot/setup_team {"pane":"yellow","color":"yellow"}
execute if entity @s[team=Green] run function shriek:gamehandler/loot/setup_team {"pane":"green","color":"green"}
execute if entity @s[team=Blue] run function shriek:gamehandler/loot/setup_team {"pane":"blue","color":"blue"}
execute if entity @s[team=Purple] run function shriek:gamehandler/loot/setup_team {"pane":"purple","color":"light_purple"}
function shriek:gamehandler/loot/spells/spell_update
