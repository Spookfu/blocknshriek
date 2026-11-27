scoreboard players set start gameHandler 0
scoreboard players set game gameHandler 1
scoreboard players set @a[team=!Spectators] heartbeat-timer 0
scoreboard players set @a[team=!Spectators] looting 0
scoreboard players set @a[team=!Spectators] shrieker-reduce 0
scoreboard players set @a[team=!Spectators] shriekPriority 0
scoreboard players set @a[team=!Spectators] shriekReduction 0
scoreboard players set @a[team=!Spectators] lootRuneSlot0 0
scoreboard players set @a[team=!Spectators] lootRuneSlot1 0
scoreboard players set @a[team=!Spectators] lootRuneSlot2 0
execute as @a[team=!Spectators] run function shriek:gamehandler/loot/setup
execute as @a[team=!Spectators] run function shriek:gamehandler/shrieker/start
schedule function shriek:gamehandler/shrieker/timing 1s replace
function shriek:gamehandler/gametime/start
execute as @a[team=!Spectators] run function shriek:gamehandler/loot/inventory/lock_inventory
bossbar set minecraft:map visible false
