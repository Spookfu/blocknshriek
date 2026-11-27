execute unless data storage shriek:typewriter {initialized:1b} run scoreboard objectives add typewriter dummy
data modify storage shriek:typewriter initialized set value 1b

execute unless data storage shriek:shrieker {initialized:1b} run scoreboard objectives add shrieker-cd dummy
execute unless data storage shriek:shrieker {initialized:1b} run scoreboard objectives add shriek-hit dummy
execute unless data storage shriek:shrieker {initialized:1b} run scoreboard objectives add shriek-steps dummy
execute unless data storage shriek:shrieker {initialized:1b} run scoreboard objectives add shriekPhase dummy
execute unless data storage shriek:shrieker {initialized:1b} run scoreboard objectives add shriekClock dummy
execute unless data storage shriek:shrieker {initialized:1b} run scoreboard objectives add shrSprint minecraft.custom:minecraft.sprint_one_cm
execute unless data storage shriek:shrieker {initialized:1b} run scoreboard objectives add shrJump minecraft.custom:minecraft.jump
execute unless data storage shriek:shrieker {initialized:1b} run scoreboard objectives add shrSprintPrev dummy
execute unless data storage shriek:shrieker {initialized:1b} run scoreboard objectives add shrSprintTicks dummy
execute unless data storage shriek:shrieker {initialized:1b} run scoreboard objectives add shrJumpPrev dummy
execute unless data storage shriek:shrieker {priorityInitialized:1b} run scoreboard objectives add shriekPriority dummy
data modify storage shriek:shrieker priorityInitialized set value 1b
execute unless data storage shriek:shrieker {reductionInitialized:1b} run scoreboard objectives add shriekReduction dummy
data modify storage shriek:shrieker reductionInitialized set value 1b
scoreboard players set @a shriekReduction 0
execute unless data storage shriek:loot {initialized:1b} run scoreboard objectives add lootRoll dummy
execute unless data storage shriek:loot {initialized:1b} run scoreboard objectives add lootTrinket dummy
execute unless data storage shriek:loot {initialized:1b} run scoreboard objectives add lootRuneRoll dummy
execute unless data storage shriek:loot {initialized:1b} run scoreboard objectives add lootRuneAttempts dummy
execute unless data storage shriek:loot {initialized:1b} run scoreboard objectives add lootRuneGranted dummy
execute unless data storage shriek:loot {potBreakObjectivesInitialized:1b} run scoreboard objectives add broke_flower_pot minecraft.mined:minecraft.flower_pot
execute unless data storage shriek:loot {potBreakObjectivesInitialized:1b} run scoreboard objectives add broke_decorated_pot minecraft.mined:minecraft.decorated_pot
data modify storage shriek:loot potBreakObjectivesInitialized set value 1b
execute unless data storage shriek:loot {runeSlotsInitialized:1b} run scoreboard objectives add lootRuneSlot0 dummy
execute unless data storage shriek:loot {runeSlotsInitialized:1b} run scoreboard objectives add lootRuneSlot1 dummy
execute unless data storage shriek:loot {runeSlotsInitialized:1b} run scoreboard objectives add lootRuneSlot2 dummy
data modify storage shriek:loot runeSlotsInitialized set value 1b
execute unless data storage shriek:loot {initialized:1b} run scoreboard objectives add spellMask dummy
data modify storage shriek:loot initialized set value 1b
execute as @a unless score @s lootRoll matches -2147483648..2147483647 run scoreboard players set @s lootRoll 0
execute as @a unless score @s lootTrinket matches -2147483648..2147483647 run scoreboard players set @s lootTrinket 0
execute as @a unless score @s lootRuneRoll matches -2147483648..2147483647 run scoreboard players set @s lootRuneRoll 0
execute as @a unless score @s lootRuneAttempts matches -2147483648..2147483647 run scoreboard players set @s lootRuneAttempts 0
execute as @a unless score @s lootRuneGranted matches -2147483648..2147483647 run scoreboard players set @s lootRuneGranted 0
execute as @a unless score @s lootRuneSlot0 matches -2147483648..2147483647 run scoreboard players set @s lootRuneSlot0 0
execute as @a unless score @s lootRuneSlot1 matches -2147483648..2147483647 run scoreboard players set @s lootRuneSlot1 0
execute as @a unless score @s lootRuneSlot2 matches -2147483648..2147483647 run scoreboard players set @s lootRuneSlot2 0
execute as @a unless score @s spellMask matches -2147483648..2147483647 run scoreboard players set @s spellMask 0
execute unless data storage shriek:shrieker {raycastingInitialized:1b} run scoreboard objectives add raySteps dummy
execute unless data storage shriek:shrieker {raycastingInitialized:1b} run scoreboard objectives add raySuccess dummy
data modify storage shriek:shrieker raycastingInitialized set value 1b
data modify storage shriek:shrieker initialized set value 1b

execute unless data storage shriek:shrieker {bossbarInitialized:1b} run bossbar add minecraft:game_timer [{"text":"Game Time","color":"gold","bold":true},{"text":" - ","color":"gray"},{"text":"10","color":"white"},{"text":"ᴍ : 00","color":"white"},{"text":"ꜱ","color":"white"}]
execute unless data storage shriek:shrieker {bossbarInitialized:1b} run bossbar set minecraft:game_timer visible false
data modify storage shriek:shrieker bossbarInitialized set value 1b

execute unless data storage shriek:dynamic_timers {initialized:1b} run scoreboard objectives add dynamicTimer dummy
execute unless data storage shriek:dynamic_timers {initialized:1b} run data modify storage shriek:dynamic_timers timers set value []
data modify storage shriek:dynamic_timers initialized set value 1b
execute if data storage shriek:dynamic_timers timers[0] run schedule function shriek:tools/timer/tick 1t replace

execute unless data storage shriek:load {objectivesInitialized:1b} run scoreboard objectives add animate dummy
execute unless data storage shriek:load {objectivesInitialized:1b} run scoreboard objectives add debug dummy
execute unless data storage shriek:load {objectivesInitialized:1b} run scoreboard objectives add gameHandler dummy
execute unless data storage shriek:load {objectivesInitialized:1b} run scoreboard objectives add heartbeat-timer dummy
execute unless data storage shriek:load {objectivesInitialized:1b} run scoreboard objectives add looting dummy
execute unless data storage shriek:load {objectivesInitialized:1b} run scoreboard objectives add mapKills playerKillCount
execute unless data storage shriek:load {objectivesInitialized:1b} run scoreboard objectives add mapVoting dummy
execute unless data storage shriek:load {objectivesInitialized:1b} run scoreboard objectives add shrieker-reduce dummy
execute unless data storage shriek:load {objectivesInitialized:1b} run scoreboard objectives add shriek.addloot trigger
execute unless data storage shriek:load {objectivesInitialized:1b} run scoreboard objectives add shriek.end trigger
execute unless data storage shriek:load {objectivesInitialized:1b} run scoreboard objectives add shriek.start trigger
execute unless data storage shriek:loot {clearRunesTriggerInitialized:1b} run scoreboard objectives add shriek.clear trigger
data modify storage shriek:loot clearRunesTriggerInitialized set value 1b
execute unless data storage shriek:load {objectivesInitialized:1b} run scoreboard objectives add teams dummy
data modify storage shriek:load objectivesInitialized set value 1b

execute unless data storage shriek:teams {initialized:1b} run team add Red
execute unless data storage shriek:teams {initialized:1b} run team modify Red color red
execute unless data storage shriek:teams {initialized:1b} run team add Orange
execute unless data storage shriek:teams {initialized:1b} run team modify Orange color gold
execute unless data storage shriek:teams {initialized:1b} run team add Yellow
execute unless data storage shriek:teams {initialized:1b} run team modify Yellow color yellow
execute unless data storage shriek:teams {initialized:1b} run team add Green
execute unless data storage shriek:teams {initialized:1b} run team modify Green color green
execute unless data storage shriek:teams {initialized:1b} run team add Blue
execute unless data storage shriek:teams {initialized:1b} run team modify Blue color blue
execute unless data storage shriek:teams {initialized:1b} run team add Purple
execute unless data storage shriek:teams {initialized:1b} run team modify Purple color light_purple
execute unless data storage shriek:teams {initialized:1b} run team add Spectators
execute unless data storage shriek:teams {initialized:1b} run team modify Spectators color gray
data modify storage shriek:teams initialized set value 1b

execute unless data storage shriek:load {mapBossbarInitialized:1b} run bossbar add minecraft:map {"text":"Map"}
execute unless data storage shriek:load {mapBossbarInitialized:1b} run bossbar set minecraft:map visible false
data modify storage shriek:load mapBossbarInitialized set value 1b

execute unless score functionDebug debug matches -2147483648..2147483647 run scoreboard players set functionDebug debug 0
execute unless score .functionDebug debug matches -2147483648..2147483647 run scoreboard players set .functionDebug debug 0
execute unless score game gameHandler matches -2147483648..2147483647 run scoreboard players set game gameHandler 0
execute unless score map gameHandler matches -2147483648..2147483647 run scoreboard players set map gameHandler 0
execute unless score start gameHandler matches -2147483648..2147483647 run scoreboard players set start gameHandler 0
execute unless score .startSequence-gameCountdown animate matches -2147483648..2147483647 run scoreboard players set .startSequence-gameCountdown animate 0
execute unless score activePlayers teams matches -2147483648..2147483647 run scoreboard players set activePlayers teams 0
execute unless score totalPlayers teams matches -2147483648..2147483647 run scoreboard players set totalPlayers teams 0
execute unless score red teams matches -2147483648..2147483647 run scoreboard players set red teams 0
execute unless score orange teams matches -2147483648..2147483647 run scoreboard players set orange teams 0
execute unless score yellow teams matches -2147483648..2147483647 run scoreboard players set yellow teams 0
execute unless score green teams matches -2147483648..2147483647 run scoreboard players set green teams 0
execute unless score blue teams matches -2147483648..2147483647 run scoreboard players set blue teams 0
execute unless score purple teams matches -2147483648..2147483647 run scoreboard players set purple teams 0
execute unless score spectators teams matches -2147483648..2147483647 run scoreboard players set spectators teams 0
execute unless score dungeon mapVoting matches -2147483648..2147483647 run scoreboard players set dungeon mapVoting 0
execute unless score stalking mapVoting matches -2147483648..2147483647 run scoreboard players set stalking mapVoting 0
execute unless score sculk mapVoting matches -2147483648..2147483647 run scoreboard players set sculk mapVoting 0
execute unless score total mapVoting matches -2147483648..2147483647 run scoreboard players set total mapVoting 0
execute unless score win mapVoting matches -2147483648..2147483647 run scoreboard players set win mapVoting 0
execute unless score .sculkVotes mapVoting matches -2147483648..2147483647 run scoreboard players set .sculkVotes mapVoting 0
execute unless score .stalkingVotes mapVoting matches -2147483648..2147483647 run scoreboard players set .stalkingVotes mapVoting 0
execute unless score .cryptVotes mapVoting matches -2147483648..2147483647 run scoreboard players set .cryptVotes mapVoting 0
execute unless score .totalVotes mapVoting matches -2147483648..2147483647 run scoreboard players set .totalVotes mapVoting 0
execute unless score .mapSelected mapVoting matches -2147483648..2147483647 run scoreboard players set .mapSelected mapVoting 0
execute unless score .mapNoTie mapVoting matches -2147483648..2147483647 run scoreboard players set .mapNoTie mapVoting 3
execute unless score .time shriekClock matches -2147483648..2147483647 run scoreboard players set .time shriekClock -1
execute unless score .sixty shriekClock matches -2147483648..2147483647 run scoreboard players set .sixty shriekClock 60
execute unless score .phase shriekPhase matches -2147483648..2147483647 run scoreboard players set .phase shriekPhase 0

scoreboard players enable @a shriek.start
scoreboard players enable @a shriek.end
scoreboard players enable @a shriek.addloot

tellraw @a " "
tellraw @a ["",{"text": "If you're seeing this, the map should work correctly.","color": "gray"},{"text":"\n[","color":"dark_gray"},{"text": "ℹ","color": "blue"},{"text": "]","color": "dark_gray"},{"text":" This is Version 0.1 ALPHA. Please report bugs to the DISCORD."}]
tellraw @a " "
schedule function shriek:gamehandler/hub/particle 1s