# Architect NPC Data Pack - Build Library Menu
# Shows all available structures

tellraw @s [{"text":"\n"},{"text":"===== BUILD LIBRARY =====","color":"green","bold":true}]
tellraw @s [{"text":"Click a structure to select:","color":"gray"}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"--- Residential ---","color":"aqua"}]
tellraw @s [{"text":"[1] ","color":"yellow"},{"text":"Mansion (25x25x26) - 75 emeralds","color":"white","clickEvent":{"action":"run_command","value":"/trigger architect_build set 1"}}]
tellraw @s [{"text":"[2] ","color":"yellow"},{"text":"Townhouse (17x17x21) - 50 emeralds","color":"white","clickEvent":{"action":"run_command","value":"/trigger architect_build set 2"}}]
tellraw @s [{"text":"[3] ","color":"yellow"},{"text":"Cottage (13x13x15) - 30 emeralds","color":"white","clickEvent":{"action":"run_command","value":"/trigger architect_build set 3"}}]
tellraw @s [{"text":"[4] ","color":"yellow"},{"text":"Skyscraper (18x18x48) - 100 emeralds","color":"white","clickEvent":{"action":"run_command","value":"/trigger architect_build set 4"}}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"--- Agricultural ---","color":"light_purple"}]
tellraw @s [{"text":"[5] ","color":"yellow"},{"text":"Farm (27x27x9) - 45 emeralds","color":"white","clickEvent":{"action":"run_command","value":"/trigger architect_build set 5"}}]
tellraw @s [{"text":"[6] ","color":"yellow"},{"text":"Greenhouse (17x17x9) - 35 emeralds","color":"white","clickEvent":{"action":"run_command","value":"/trigger architect_build set 6"}}]
tellraw @s [{"text":"[7] ","color":"yellow"},{"text":"Apiary (15x15x14) - 35 emeralds","color":"white","clickEvent":{"action":"run_command","value":"/trigger architect_build set 7"}}]
tellraw @s [{"text":"[8] ","color":"yellow"},{"text":"Livestock Pen (25x25x12) - 50 emeralds","color":"white","clickEvent":{"action":"run_command","value":"/trigger architect_build set 8"}}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"[9] ","color":"yellow"},{"text":"More Structures...","color":"green","clickEvent":{"action":"run_command","value":"/trigger architect_menu set 9"}}]
tellraw @s [{"text":"[0] ","color":"red"},{"text":"Back","color":"gray","clickEvent":{"action":"run_command","value":"/trigger architect_menu set 0"}}]
tellraw @s [{"text":"=========================","color":"green"}]

scoreboard players set @s architect_menu 0
