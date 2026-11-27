execute store result storage shriek:shrieker weaponDamage int 1 run scoreboard players get @s shrieker-cd
function shriek:gamehandler/shrieker/weapon/empty_weapon_item with storage shriek:shrieker
data modify entity @s Inventory[{Slot:4b}].components."minecraft:custom_data".protectedHotbar set value 1b
data modify entity @s Inventory[{Slot:4b}].components."minecraft:custom_data".protectedSlot set value 4b
