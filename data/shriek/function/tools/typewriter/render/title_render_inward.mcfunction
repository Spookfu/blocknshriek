$execute store result score .typewriterSegmentLength typewriter run data get storage shriek:typewriter segments[$(segment)].text
scoreboard players operation .typewriterSliceStart typewriter = .typewriterLeft typewriter
scoreboard players operation .typewriterSliceStart typewriter -= .typewriterOffset typewriter
scoreboard players operation .typewriterSliceEnd typewriter = .typewriterRight typewriter
scoreboard players operation .typewriterSliceEnd typewriter -= .typewriterOffset typewriter
execute if score .typewriterSliceStart typewriter matches ..-1 run scoreboard players set .typewriterSliceStart typewriter 0
execute if score .typewriterSliceEnd typewriter > .typewriterSegmentLength typewriter run scoreboard players operation .typewriterSliceEnd typewriter = .typewriterSegmentLength typewriter
scoreboard players operation .typewriterVisible typewriter = .typewriterSliceEnd typewriter
scoreboard players operation .typewriterVisible typewriter -= .typewriterSliceStart typewriter
execute store result storage shriek:typewriter sliceStart int 1 run scoreboard players get .typewriterSliceStart typewriter
execute store result storage shriek:typewriter sliceEnd int 1 run scoreboard players get .typewriterSliceEnd typewriter
execute if score .typewriterVisible typewriter matches 1.. run function shriek:tools/typewriter/render/title_render_inward_append with storage shriek:typewriter
scoreboard players operation .typewriterOffset typewriter += .typewriterSegmentLength typewriter
scoreboard players add .typewriterSegment typewriter 1
execute store result storage shriek:typewriter segment int 1 run scoreboard players get .typewriterSegment typewriter
$execute if data storage shriek:typewriter segments[$(segment)] run function shriek:tools/typewriter/render/title_render_inward with storage shriek:typewriter
