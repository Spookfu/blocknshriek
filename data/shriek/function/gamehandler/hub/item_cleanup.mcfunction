execute if entity @a[x=-21.5,y=-59.5,z=36.8,dx=16,dy=4,dz=5.5] run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{map:1b}}}}]
execute if score game gameHandler matches 0 if entity @a run kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{team:1b}}}}]
