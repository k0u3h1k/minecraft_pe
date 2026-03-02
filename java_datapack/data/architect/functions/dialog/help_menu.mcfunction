# Architect NPC Data Pack - Help Menu

tellraw @s [{"text":"\n"},{"text":"======== ARCHITECT NPC HELP ========","color":"green","bold":true}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"Getting Started:","color":"aqua","bold":true}]
tellraw @s [{"text":"1. Summon an Architect NPC: ","color":"white"},{"text":"/function architect:npc/summon","color":"yellow"}]
tellraw @s [{"text":"2. Hold an emerald to make the NPC follow you","color":"white"}]
tellraw @s [{"text":"3. Drop the emerald to set build origin point","color":"white"}]
tellraw @s [{"text":"4. Open build menu: ","color":"white"},{"text":"/trigger architect_menu","color":"yellow"}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"Commands:","color":"aqua","bold":true}]
tellraw @s [{"text":"/trigger architect_menu - Open build menu","color":"white"}]
tellraw @s [{"text":"/function architect:npc/summon - Spawn NPC","color":"white"}]
tellraw @s [{"text":"/function architect:admin_panel - Admin controls","color":"white"}]
tellraw @s [{"text":""}]
tellraw @s [{"text":"[0] ","color":"red"},{"text":"Back","color":"gray","clickEvent":{"action":"run_command","value":"/trigger architect_menu set 0"}}]
tellraw @s [{"text":"====================================","color":"green"}]

scoreboard players set @s architect_menu 0
