execute if score .phase shriekPhase matches 0 run function shriek:gamehandler/shrieker/reducers/adjust {"seconds":5}
execute if score .phase shriekPhase matches 1 run function shriek:gamehandler/shrieker/reducers/adjust {"seconds":10}
execute unless score @s shriekPriority matches 2.. run title @s actionbar ["ʟᴏᴏᴛ ʙᴏɴᴜꜱ ",{"text":"(-","color":"green"},{"score":{"name":"@s","objective":"shriekReduction"}},{"text":"s)","color":"green"},{"text":" - Cooldown ","color":"gray"},{"score":{"name":"@s","objective":"shrieker-cd"}},{"text":"s","color":"gray"}]
function shriek:gamehandler/shrieker/reducers/uidelay
