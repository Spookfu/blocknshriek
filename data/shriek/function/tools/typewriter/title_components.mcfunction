# Call with text as an array of styled {text:"...", ...} component runs.
# Example: text:[{text:"Hello ",color:"gold"},{text:"world",color:"aqua",bold:true}]
# For medium:"subtitle", display a title first; Minecraft only updates subtitles on an active title.
$data modify storage shriek:typewriter segments set value $(text)
$data modify storage shriek:typewriter medium set value "$(medium)"
$data modify storage shriek:typewriter sound set value "$(sound)"
$data modify storage shriek:typewriter style set value "$(style)"
$data modify storage shriek:typewriter speed set value $(speed)
function shriek:tools/typewriter/title_start
