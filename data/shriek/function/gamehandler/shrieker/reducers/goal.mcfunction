execute if score .phase shriekPhase matches 0 run function shriek:gamehandler/shrieker/reducers/adjust {"seconds":15}
execute if score .phase shriekPhase matches 1 run function shriek:gamehandler/shrieker/reducers/adjust {"seconds":20}
execute unless score @s shriekPriority matches 2.. run title @s actionbar ["ɢᴏᴀʟ ʙᴏɴᴜꜱ ",{"text":"(-","color":"green"},{"score":{"name":"@s","objective":"shriekReduction"}},{"text":"s)","color":"green"},{"text":" - Cooldown ","color":"gray"},{"score":{"name":"@s","objective":"shrieker-cd"}},{"text":"s","color":"gray"}]
function shriek:gamehandler/shrieker/reducers/uidelay
