# Debug
execute if score .functionDebug debug matches 1 run tellraw @a [{"text":"[DEBUG]","color":"blue","bold":true},{"text":" Running function /hub/colors/shared/full.mcfunction","color":"white","bold":false}]

$execute unless score @s shrieker-reduce matches 1.. run title @s actionbar [{"text":"$(text)","color":"$(color)","bold":true},{"text":" ʜᴀꜱ ʙᴇᴇɴ ᴄʜᴏꜱᴇɴ ᴀʟʀᴇᴀᴅʏ","color":"white","bold":false}]
playsound minecraft:entity.villager.no master @s ~ ~ ~ 1 1 1
function shriek:gamehandler/hub/colors/shared/exit
