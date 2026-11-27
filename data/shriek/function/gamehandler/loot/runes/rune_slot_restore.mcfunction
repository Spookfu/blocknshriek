$execute if score @s lootRuneSlot$(slot) matches 0 run function shriek:gamehandler/loot/runes/empty_rune_slot {"slot":$(slot),"slotName":$(slotName),"pane":"$(pane)","color":"$(color)"}
$execute if score @s lootRuneSlot$(slot) matches 1 run loot replace entity @s hotbar.$(slot) loot shriek:1movement
$execute if score @s lootRuneSlot$(slot) matches 2 run loot replace entity @s hotbar.$(slot) loot shriek:2trap-inter
$execute if score @s lootRuneSlot$(slot) matches 3 run loot replace entity @s hotbar.$(slot) loot shriek:3trap_modif
$execute if score @s lootRuneSlot$(slot) matches 4 run loot replace entity @s hotbar.$(slot) loot shriek:4trap_floor
$execute if score @s lootRuneSlot$(slot) matches 5 run loot replace entity @s hotbar.$(slot) loot shriek:5rune_modif
$execute if score @s lootRuneSlot$(slot) matches 6 run loot replace entity @s hotbar.$(slot) loot shriek:6barrier
$execute if score @s lootRuneSlot$(slot) matches 7 run loot replace entity @s hotbar.$(slot) loot shriek:7project
$data modify entity @s Inventory[{Slot:$(slot)b}].components."minecraft:custom_data".protectedHotbar set value 1b
$data modify entity @s Inventory[{Slot:$(slot)b}].components."minecraft:custom_data".protectedSlot set value $(slot)b
