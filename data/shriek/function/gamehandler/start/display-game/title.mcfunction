# Debug
execute if score .functionDebug debug matches 1 run tellraw @a [{"text":"[DEBUG]","color":"blue","bold":true},{"text":" Running function start/display-game/title.mcfunction","color":"white","bold":false}]

# Pre-caution to stop Duel-Music. (Plan to make Custom)
stopsound @a * music_disc.precipice

# Map Tag Removals
tag @a remove .mapChosenIsCrypt
tag @a remove .mapChosenIsSculk
tag @a remove .mapChosenIsStalking

title @a title {"text":" . . . "}
function shriek:tools/typewriter/title {text:"ᴛʜᴇ ɢᴀᴍᴇ ᴡɪʟʟ ꜱᴛᴀʀᴛ ɪɴ",speed:2,medium:"subtitle",sound:"minecraft:block.piston.contract",style:"inward"}

# Start the countdown after the inward animation finishes (11 frames at 2 ticks each).
scoreboard players set .startSequence-gameCountdown animate 5
schedule function shriek:gamehandler/start/display-game/countdown 22t