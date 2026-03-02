# Architect NPC Data Pack - Set Origin Point
# Sets the build origin point when player stops holding emerald

# Mark current position as origin point
tag @s add has_origin_point

# Store coordinates in scoreboard (for precision)
execute store result score @s architect_player run data get entity @s Pos[0]

# Spawn a marker entity at origin point for visual reference
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["architect_origin","architect_origin_new"],CustomName:'[{"text":"Build Origin","color":"green"}]'}

# Transfer ownership to the nearest NPC
execute as @e[tag=architect_origin_new] at @s run scoreboard players operation @s architect_owner = @p architect_player
tag @e[tag=architect_origin_new] remove architect_origin_new

# Notify player
tellraw @s [{"text":"[Architect NPC] ","color":"green","bold":true},{"text":"Build origin set!","color":"white"},{"text":"\nUse ","color":"gray"},{"text":"/trigger architect_menu","color":"yellow"},{"text":" to open the build menu.","color":"gray"}]
