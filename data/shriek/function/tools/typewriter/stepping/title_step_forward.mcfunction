data modify storage shriek:typewriter output set value {text:"",extra:[]}
scoreboard players set .typewriterSegment typewriter 0
scoreboard players set .typewriterOffset typewriter 0
scoreboard players set .typewriterOutputIndex typewriter 0
execute store result storage shriek:typewriter segment int 1 run scoreboard players get .typewriterSegment typewriter
execute store result storage shriek:typewriter outputIndex int 1 run scoreboard players get .typewriterOutputIndex typewriter
function shriek:tools/typewriter/render/title_render_forward with storage shriek:typewriter
function shriek:tools/typewriter/render/title_display_output with storage shriek:typewriter
$execute as @a at @s run playsound $(sound) master @s ~ ~ ~ 1 1 1
