# Architect NPC Data Pack - Main Menu with Click Events
# Displays the main menu for the Architect NPC interface

# Reset menu trigger
scoreboard players set @s architect_menu 0

# Display main menu with clickable options
tellraw @s [{"text":"\n"},{"text":"======== ARCHITECT NPC ========","color":"green","bold":true}]
tellraw @s [{"text":"Select a structure category:","color":"gray"}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"[1] ","color":"yellow"},{"text":"Residential Buildings","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger architect_menu set 1"},"hoverEvent":{"action":"show_text","value":"Mansion, Townhouse, Cottage, Skyscraper"}}]
tellraw @s [{"text":"[2] ","color":"yellow"},{"text":"Agricultural Structures","color":"light_purple","clickEvent":{"action":"run_command","value":"/trigger architect_menu set 2"},"hoverEvent":{"action":"show_text","value":"Farm, Greenhouse, Apiary, Livestock Pen"}}]
tellraw @s [{"text":"[3] ","color":"yellow"},{"text":"Industrial Structures","color":"dark_aqua","clickEvent":{"action":"run_command","value":"/trigger architect_menu set 3"},"hoverEvent":{"action":"show_text","value":"XP Grinder, Smeltery, Storage Unit, Brewery"}}]
tellraw @s [{"text":"[4] ","color":"yellow"},{"text":"Decorative Structures","color":"gold","clickEvent":{"action":"run_command","value":"/trigger architect_menu set 4"},"hoverEvent":{"action":"show_text","value":"Village Extension, Fountain, Tower, Dock"}}]
tellraw @s [{"text":"[5] ","color":"yellow"},{"text":"Game Mechanics","color":"red","clickEvent":{"action":"run_command","value":"/trigger architect_menu set 5"},"hoverEvent":{"action":"show_text","value":"Enchanting Room, Nether Portal Hub"}}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"[0] ","color":"red"},{"text":"Close Menu","color":"gray","clickEvent":{"action":"run_command","value":"/trigger architect_menu set 0"}}]
tellraw @s [{"text":"===============================","color":"green"}]

# Store menu state
scoreboard players set @s architect_status 1
