# Architect NPC Data Pack - Main Tick Function
# Runs every tick to handle all NPC behaviors and player interactions

# Enable triggers for all players
scoreboard players enable @a architect_menu
scoreboard players enable @a architect_build
scoreboard players enable @a architect_admin

# Process each player individually for emerald detection and NPC management
execute as @a run function architect:emerald_detect

# Update NPC behaviors and animations
execute as @e[tag=architect_npc] run function architect:npc/behavior_update

# Process build queues for all active NPCs
execute as @e[tag=architect_npc] run function architect:queue_system

# Handle multi-player NPC ownership and separation
execute as @e[tag=architect_npc] run function architect:multiplayer_support

# Process menu selections from trigger objectives
execute as @a[scores={architect_menu=1..}] run function architect:dialog/main_menu
execute as @a[scores={architect_menu=..-1}] run function architect:dialog/main_menu

# Process build selections
execute as @a[scores={architect_build=1..}] run function architect:build_selection

# Process admin commands
execute as @a[scores={architect_admin=1..}] run function architect:admin_panel

# Process any pending undo requests
execute as @a[tag=undo_requested] run function architect:undo_system

# End of tick - this function runs every tick (20 times per second)
