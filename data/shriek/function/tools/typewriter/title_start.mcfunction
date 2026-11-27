data modify storage shriek:typewriter active set value 1b

scoreboard players set .typewriterIndex typewriter 0
scoreboard players set .typewriterLength typewriter 0
scoreboard players set .typewriterSegment typewriter 0
execute store result storage shriek:typewriter segment int 1 run scoreboard players get .typewriterSegment typewriter
function shriek:tools/typewriter/title_measure_segments with storage shriek:typewriter
scoreboard players operation .typewriterFrames typewriter = .typewriterLength typewriter
scoreboard players operation .typewriterLeft typewriter = .typewriterLength typewriter
scoreboard players remove .typewriterLeft typewriter 1
scoreboard players set .typewriterDivisor typewriter 2
scoreboard players operation .typewriterLeft typewriter /= .typewriterDivisor typewriter
scoreboard players operation .typewriterRight typewriter = .typewriterLength typewriter
scoreboard players operation .typewriterRight typewriter -= .typewriterLeft typewriter
execute if data storage shriek:typewriter {style:"inward"} run scoreboard players add .typewriterFrames typewriter 1
execute if data storage shriek:typewriter {style:"inward"} run scoreboard players operation .typewriterFrames typewriter /= .typewriterDivisor typewriter
execute store result score .typewriterSpeed typewriter run data get storage shriek:typewriter speed
execute if score .typewriterSpeed typewriter matches ..0 run scoreboard players set .typewriterSpeed typewriter 1

schedule clear shriek:tools/typewriter/title_timer
execute if score .typewriterFrames typewriter matches 1.. run function shriek:tools/typewriter/stepping/title_step
execute if score .typewriterFrames typewriter matches 1.. run schedule function shriek:tools/typewriter/title_timer 1t
execute if score .typewriterFrames typewriter matches ..0 run data modify storage shriek:typewriter active set value 0b
