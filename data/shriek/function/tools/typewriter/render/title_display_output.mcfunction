$execute if data storage shriek:typewriter {medium:"title"} run title @a title $(output)
$execute if data storage shriek:typewriter {medium:"subtitle"} run title @a subtitle $(output)
$execute if data storage shriek:typewriter {medium:"actionbar"} as @a unless score @s shrieker-reduce matches 1.. run title @s actionbar $(output)
