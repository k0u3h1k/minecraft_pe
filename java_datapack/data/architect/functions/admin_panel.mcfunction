# Architect NPC Data Pack - Admin Control Panel
# Administrative commands for testing and management

# Reset admin trigger
scoreboard players set @s architect_admin 0

# Display admin menu
tellraw @s [{"text":"\n"},{"text":"====== ADMIN PANEL ======","color":"red","bold":true}]
tellraw @s [{"text":"Select an admin command:","color":"gray"}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"[1] ","color":"yellow"},{"text":"Summon Architect NPC","color":"white","clickEvent":{"action":"run_command","value":"/function architect:npc/summon"}}]
tellraw @s [{"text":"[2] ","color":"yellow"},{"text":"Clear All NPCs","color":"red","clickEvent":{"action":"run_command","value":"/kill @e[tag=architect_npc]"}}]
tellraw @s [{"text":"[3] ","color":"yellow"},{"text":"Clear Origin Points","color":"red","clickEvent":{"action":"run_command","value":"/kill @e[tag=architect_origin]"}}]
tellraw @s [{"text":"[4] ","color":"yellow"},{"text":"Reset Player Data","color":"red","clickEvent":{"action":"run_command","value":"/scoreboard players reset @a"}}]
tellraw @s [{"text":"[5] ","color":"yellow"},{"text":"Reload Data Pack","color":"white","clickEvent":{"action":"run_command","value":"/reload"}}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"[0] ","color":"red"},{"text":"Close","color":"gray"}}]
tellraw @s [{"text":"=========================","color":"red"}]
