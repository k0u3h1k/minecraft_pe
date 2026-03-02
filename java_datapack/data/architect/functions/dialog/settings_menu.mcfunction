# Architect NPC Data Pack - Settings Menu

tellraw @s [{"text":"\n"},{"text":"===== SETTINGS =====","color":"green","bold":true}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"[1] ","color":"yellow"},{"text":"Toggle Build Animation","color":"white"}]
tellraw @s [{"text":"[2] ","color":"yellow"},{"text":"Adjust Build Speed","color":"white"}]
tellraw @s [{"text":"[3] ","color":"yellow"},{"text":"Clear NPCs","color":"red"}]
tellraw @s [{"text":"[4] ","color":"yellow"},{"text":"Reset Build Queue","color":"red"}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"[0] ","color":"red"},{"text":"Back","color":"gray","clickEvent":{"action":"run_command","value":"/trigger architect_menu set 0"}}]
tellraw @s [{"text":"====================","color":"green"}]

scoreboard players set @s architect_menu 0
