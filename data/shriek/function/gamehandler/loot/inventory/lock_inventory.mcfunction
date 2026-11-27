execute if items entity @s hotbar.3 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s hotbar.3 with air
execute if items entity @s hotbar.5 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s hotbar.5 with air
execute if items entity @s hotbar.6 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s hotbar.6 with air
execute if items entity @s inventory.0 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.0 with air
execute if items entity @s inventory.1 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.1 with air
execute if items entity @s inventory.2 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.2 with air
execute if items entity @s inventory.3 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.3 with air
execute if items entity @s inventory.4 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.4 with air
execute if items entity @s inventory.5 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.5 with air
execute if items entity @s inventory.6 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.6 with air
execute if items entity @s inventory.7 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.7 with air
execute if items entity @s inventory.8 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.8 with air
execute if items entity @s inventory.9 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.9 with air
execute if items entity @s inventory.10 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.10 with air
execute if items entity @s inventory.11 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.11 with air
execute if items entity @s inventory.12 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.12 with air
execute if items entity @s inventory.13 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.13 with air
execute if items entity @s inventory.14 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.14 with air
execute if items entity @s inventory.15 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.15 with air
execute if items entity @s inventory.16 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.16 with air
execute if items entity @s inventory.17 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.17 with air
execute if items entity @s inventory.18 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.18 with air
execute if items entity @s inventory.19 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.19 with air
execute if items entity @s inventory.20 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.20 with air
execute if items entity @s inventory.21 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.21 with air
execute if items entity @s inventory.22 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.22 with air
execute if items entity @s inventory.23 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.23 with air
execute if items entity @s inventory.24 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.24 with air
execute if items entity @s inventory.25 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.25 with air
execute if items entity @s inventory.26 *[minecraft:custom_data~{protectedHotbar:1b}] run item replace entity @s inventory.26 with air
execute at @s run kill @e[type=item,distance=..8,nbt={Item:{components:{"minecraft:custom_data":{protectedHotbar:1b}}}}]
execute if entity @s[team=Red] run function shriek:gamehandler/loot/inventory/lock_team {"pane":"red","color":"red"}
execute if entity @s[team=Orange] run function shriek:gamehandler/loot/inventory/lock_team {"pane":"orange","color":"gold"}
execute if entity @s[team=Yellow] run function shriek:gamehandler/loot/inventory/lock_team {"pane":"yellow","color":"yellow"}
execute if entity @s[team=Green] run function shriek:gamehandler/loot/inventory/lock_team {"pane":"green","color":"green"}
execute if entity @s[team=Blue] run function shriek:gamehandler/loot/inventory/lock_team {"pane":"blue","color":"blue"}
execute if entity @s[team=Purple] run function shriek:gamehandler/loot/inventory/lock_team {"pane":"purple","color":"light_purple"}
execute unless data entity @s Inventory[{Slot:4b,components:{"minecraft:custom_data":{protectedSlot:4b}}}] if score @s shrieker-cd matches 1.. run function shriek:gamehandler/shrieker/weapon/empty_weapon
execute unless data entity @s Inventory[{Slot:4b,components:{"minecraft:custom_data":{protectedSlot:4b}}}] if score @s shrieker-cd matches ..0 run function shriek:gamehandler/shrieker/weapon/load_weapon
execute unless data entity @s Inventory[{Slot:7b,components:{"minecraft:custom_data":{protectedSlot:7b}}}] run function shriek:gamehandler/loot/spells/spell_update
execute if score @s lootTrinket matches 1 unless data entity @s Inventory[{Slot:-106b,components:{"minecraft:custom_data":{protectedSlot:40b}}}] run loot replace entity @s weapon.offhand loot shriek:placeholder_trinket
execute if score @s lootTrinket matches 0 if items entity @s weapon.offhand * run item replace entity @s weapon.offhand with air
