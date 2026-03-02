# Architect NPC Data Pack - Build History Menu

tellraw @s [{"text":"\n"},{"text":"===== BUILD HISTORY =====","color":"green","bold":true}]
tellraw @s [{"text":"Recent builds (last 5):","color":"gray"}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"[1] ","color":"gray"},{"text":"No recent builds","color":"white"}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"[U] ","color":"yellow"},{"text":"Undo Last Build","color":"red","clickEvent":{"action":"run_command","value":"/tag @s add undo_requested"}}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"[0] ","color":"red"},{"text":"Back","color":"gray","clickEvent":{"action":"run_command","value":"/trigger architect_menu set 0"}}]
tellraw @s [{"text":"=========================","color":"green"}]

scoreboard players set @s architect_menu 0
