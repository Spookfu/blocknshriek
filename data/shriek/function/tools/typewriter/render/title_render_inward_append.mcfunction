$data modify storage shriek:typewriter output.extra append from storage shriek:typewriter segments[$(segment)]
$data modify storage shriek:typewriter output.extra[$(outputIndex)].text set string storage shriek:typewriter segments[$(segment)].text $(sliceStart) $(sliceEnd)
scoreboard players add .typewriterOutputIndex typewriter 1
execute store result storage shriek:typewriter outputIndex int 1 run scoreboard players get .typewriterOutputIndex typewriter
