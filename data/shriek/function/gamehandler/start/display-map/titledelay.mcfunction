# Debug
execute if score .functionDebug debug matches 1 run tellraw @a [{"text":"[DEBUG]","color":"blue","bold":true},{"text":" Running function start/display-map-titledelay.mcfunction","color":"white","bold":false}]

title @a title {"text":"FINALIZING MAP","color":"green","bold":true}

# Tally Map Votes
schedule function shriek:gamehandler/start/tally-map/tally 3s