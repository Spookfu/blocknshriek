# Debug
execute if score .functionDebug debug matches 1 run tellraw @a [{"text":"[DEBUG]","color":"blue","bold":true},{"text":" Running function start/display-map/title.mcfunction","color":"white","bold":false}]

function shriek:tools/typewriter/title_components {text:[{text:"FINALIZING MAP",color:"green",bold:true}],speed:2,medium:"title",sound:"minecraft:block.piston.extend",style:"forward"}
schedule function shriek:gamehandler/start/display-map/title-subtitle 28t
