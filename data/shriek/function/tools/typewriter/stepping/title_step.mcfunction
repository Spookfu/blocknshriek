scoreboard players add .typewriterIndex typewriter 1
execute if score .typewriterIndex typewriter > .typewriterFrames typewriter run scoreboard players operation .typewriterIndex typewriter = .typewriterFrames typewriter
execute store result storage shriek:typewriter end int 1 run scoreboard players get .typewriterIndex typewriter

execute store result storage shriek:typewriter left int 1 run scoreboard players get .typewriterLeft typewriter
execute store result storage shriek:typewriter right int 1 run scoreboard players get .typewriterRight typewriter

function shriek:tools/typewriter/stepping/title_step_display with storage shriek:typewriter

scoreboard players operation .typewriterWait typewriter = .typewriterSpeed typewriter
execute if data storage shriek:typewriter {style:"inward"} if score .typewriterIndex typewriter < .typewriterFrames typewriter run scoreboard players remove .typewriterLeft typewriter 1
execute if data storage shriek:typewriter {style:"inward"} if score .typewriterIndex typewriter < .typewriterFrames typewriter run scoreboard players add .typewriterRight typewriter 1
execute if score .typewriterIndex typewriter >= .typewriterFrames typewriter run data modify storage shriek:typewriter active set value 0b
