execute unless block ~ ~ ~ minecraft:dropper[facing=up] run return 0
execute unless block ~ ~1 ~ minecraft:cobblestone run return 0
execute if entity @e[type=minecraft:item_frame,tag=cbgen.active,distance=..0.6,limit=1] run return 0
tag @s add cbgen.active
scoreboard players add @s cbgen.ticks 1
execute if score @s cbgen.ticks matches 200.. run loot insert ~ ~ ~ loot cobblegen:one
execute if score @s cbgen.ticks matches 200.. run scoreboard players set @s cbgen.ticks 0
