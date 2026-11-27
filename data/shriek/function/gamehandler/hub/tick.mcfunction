execute if block -14 -60 54 minecraft:oak_button[powered=true] run execute as @a run function shriek:gamehandler/start/reqcheck
function shriek:gamehandler/hub/item_cleanup
execute as @a[x=-21.5,y=-59.5,z=36.8,dx=5,dy=4,dz=5.5] run function shriek:gamehandler/hub/maps/sculk
execute as @a[x=-16.5,y=-59.5,z=36.8,dx=5,dy=4,dz=5.5] run function shriek:gamehandler/hub/maps/stalking
execute as @a[x=-10.5,y=-59.5,z=36.8,dx=5,dy=4,dz=5.5] run function shriek:gamehandler/hub/maps/crypt

execute as @a[tag=.mapChosenIsSculk,tag=!.mapSelectionVisualPause] unless score @s shrieker-reduce matches 1.. run title @s actionbar [{"text":"Selected -"},{"text":" Sᴄᴜʟᴋᴇᴅ Iɴꜱᴛɪᴛᴜᴛᴇ","color":"aqua"}]
execute as @a[tag=.mapChosenIsStalking,tag=!.mapSelectionVisualPause] unless score @s shrieker-reduce matches 1.. run title @s actionbar [{"text":"Selected -"},{"text":" Sᴛᴀʟᴋɪɴɢ Fᴏʀᴇꜱᴛ","color":"gray"}]
execute as @a[tag=.mapChosenIsCrypt,tag=!.mapSelectionVisualPause] unless score @s shrieker-reduce matches 1.. run title @s actionbar [{"text":"Selected -"},{"text":" Cʀᴇᴀᴋɪɴɢ Cʀʏᴘᴛꜱ","color":"red"}]

execute if score game gameHandler matches 0 unless score .time shriekClock matches 0.. run execute as @a run function shriek:gamehandler/hub/team_iden
execute as @a[x=-21.5,y=-60,z=44.5,dx=16,tag=.mapConsideringBase] run function shriek:gamehandler/hub/maps/exit
execute as @a[nbt=!{active_effects:[{id:"minecraft:absorption"}]}] run function shriek:gamehandler/hub/colors/visualpause
execute as @a[nbt={SelectedItem:{id:"minecraft:blaze_rod"}}] at @s anchored eyes run function shriek:gamehandler/shared/raycasting/start_ray {steps:100,step:1,targets:"@e[tag=.rayNeverMatch,distance=..0]",entity_callback:"shriek:gamehandler/shared/raycasting/noop",block_callback:"shriek:gamehandler/shared/raycasting/block_hit_feedback",particle:"minecraft:electric_spark"}
