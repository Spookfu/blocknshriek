execute if score functionDebug debug matches 1 run tellraw @a [{"text":"[DEBUG]","color":"blue","bold":true},{"text":" Running function start/playersetup.mcfunction","color":"white","bold":false}]
function shriek:gamehandler/cleanup
scoreboard players set dungeon mapVoting 0
scoreboard players set stalking mapVoting 0
scoreboard players set sculk mapVoting 0
scoreboard players set total mapVoting 0
scoreboard players set win mapVoting 0

tag @a remove chosen_sculk
tag @a remove chosen_stalking
tag @a remove chosen_dungeon

title @a clear

function shriek:gamehandler/hub/maps/updater

playsound minecraft:item.ominous_bottle.dispose master @a ~ ~ ~ 1 0.1 1
playsound minecraft:event.mob_effect.trial_omen master @a ~ ~ ~ 1 0.1 1
effect clear @a

function shriek:gamehandler/start/game_setup


# Future Refactor Following
# # # Map 1 Spawnpoints Roll
# execute if score map gameHandler matches 1 run execute as @a[team=Blue] run function shriek:gamehandler/start/tp/map1/bluespawns
# execute if score map gameHandler matches 1 run execute as @a[team=Red] run function shriek:gamehandler/start/tp/map1/redspawns
# execute if score map gameHandler matches 1 run execute as @a[team=Orange] run function shriek:gamehandler/start/tp/map1/orangespawns
# execute if score map gameHandler matches 1 run execute as @a[team=Green] run function shriek:gamehandler/start/tp/map1/greeenspawns
# execute if score map gameHandler matches 1 run execute as @a[team=Yellow] run function shriek:gamehandler/start/tp/map1/yellowspawns
# execute if score map gameHandler matches 1 run execute as @a[team=Purple] run function shriek:gamehandler/start/tp/map1/purplespawns

# # Map 1 Spectator Spawnpoint
# execute if score map gameHandler matches 1 run tp @a[team=Spectators] -12.5 -41 5.5 facing -13 -41 5


# # Gamemodes
# gamemode spectator @a[team=Spectators]
# gamemode adventure @a[team=!Spectators]

# # Health
# attribute @a[team=!Spectators,limit=1] minecraft:max_health base set 1