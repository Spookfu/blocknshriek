execute unless score @s shrieker-cd matches -2147483648..2147483647 run scoreboard players set @s shrieker-cd 0
execute unless score @s shrieker-reduce matches -2147483648..2147483647 run scoreboard players set @s shrieker-reduce 0
execute if score @s shrieker-reduce matches 1.. run return 0
execute if score @s shrieker-cd matches 1.. run title @s actionbar ["ꜱʜʀɪᴇᴋᴇʀ ᴄʜᴀʀɢɪɴɢ - ",{"score":{"name":"@s","objective":"shrieker-cd"}},{"text":"s","color":"gray"}]
execute if score @s shrieker-cd matches ..0 run title @s actionbar ["ꜱʜʀɪᴇᴋᴇʀ ɪꜱ ",{"text":"READY","color":"green","bold":true}]
