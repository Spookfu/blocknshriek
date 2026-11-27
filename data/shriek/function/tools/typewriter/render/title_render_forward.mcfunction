$execute store result score .typewriterSegmentLength typewriter run data get storage shriek:typewriter segments[$(segment)].text
scoreboard players operation .typewriterVisible typewriter = .typewriterIndex typewriter
scoreboard players operation .typewriterVisible typewriter -= .typewriterOffset typewriter
execute if score .typewriterVisible typewriter matches ..0 run scoreboard players set .typewriterVisible typewriter 0
execute if score .typewriterVisible typewriter > .typewriterSegmentLength typewriter run scoreboard players operation .typewriterVisible typewriter = .typewriterSegmentLength typewriter
execute store result storage shriek:typewriter sliceEnd int 1 run scoreboard players get .typewriterVisible typewriter
execute if score .typewriterVisible typewriter matches 1.. run function shriek:tools/typewriter/render/title_render_forward_append with storage shriek:typewriter
scoreboard players operation .typewriterOffset typewriter += .typewriterSegmentLength typewriter
scoreboard players add .typewriterSegment typewriter 1
execute store result storage shriek:typewriter segment int 1 run scoreboard players get .typewriterSegment typewriter
$execute if data storage shriek:typewriter segments[$(segment)] run function shriek:tools/typewriter/render/title_render_forward with storage shriek:typewriter
