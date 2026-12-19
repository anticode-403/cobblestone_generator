execute as @e[type=minecraft:item_frame,nbt={Item:{id:"minecraft:netherite_pickaxe"}}] at @s run function cobblegen:frame
scoreboard players reset @e[type=minecraft:item_frame,tag=!cbgen.active,scores={cbgen.ticks=0..}] cbgen.ticks
tag @e[type=minecraft:item_frame,tag=cbgen.active] remove cbgen.active
