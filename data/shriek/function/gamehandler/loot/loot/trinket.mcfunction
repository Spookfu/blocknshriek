execute unless data entity @s Inventory[{Slot:-106b}] run loot replace entity @s weapon.offhand loot shriek:placeholder_trinket
execute unless data entity @s Inventory[{Slot:-106b}] run scoreboard players set @s lootTrinket 1
execute at @s run playsound minecraft:block.bell.resonate master @a ~ ~ ~ 1 2 1
