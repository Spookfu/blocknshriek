$execute store result score .typewriterSegmentLength typewriter run data get storage shriek:typewriter segments[$(segment)].text
scoreboard players operation .typewriterLength typewriter += .typewriterSegmentLength typewriter
scoreboard players add .typewriterSegment typewriter 1
execute store result storage shriek:typewriter segment int 1 run scoreboard players get .typewriterSegment typewriter
$execute if data storage shriek:typewriter segments[$(segment)] run function shriek:tools/typewriter/title_measure_segments with storage shriek:typewriter
