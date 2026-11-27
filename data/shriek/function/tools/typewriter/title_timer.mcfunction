execute if data storage shriek:typewriter {active:1b} run scoreboard players remove .typewriterWait typewriter 1
execute if data storage shriek:typewriter {active:1b} if score .typewriterWait typewriter matches ..0 run function shriek:tools/typewriter/stepping/title_step
execute if data storage shriek:typewriter {active:1b} run schedule function shriek:tools/typewriter/title_timer 1t
