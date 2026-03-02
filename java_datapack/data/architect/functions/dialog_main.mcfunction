# Architect NPC Data Pack - Main Dialogue System
# Handles all UI interactions and menu navigation

# Main UI entry point - triggered when player interacts with NPC
execute as @a at @e[tag=architect_npc,limit=1,sort=nearest] run function architect:dialog/main_menu

# Build Library Menu - shows all available structures
execute as @a[tag=menu_build_library] at @s run function architect:dialog/build_library

# Settings Menu - customize NPC behavior and appearance  
execute as @a[tag=menu_settings] at @s run function architect:dialog/settings_menu

# History Menu - view last 5 builds with timestamps
execute as @a[tag=menu_history] at @s run function architect:dialog/history_menu

# Help Menu - instructions and controls
execute as @a[tag=menu_help] at @s run function architect:dialog/help_menu

# Back to main menu from any submenu
execute as @a[tag=menu_back] at @s run function architect:dialog/main_menu

# Handle structure selection and queuing
execute as @a[tag=structure_selected] at @s run function architect:structure_queue_logic

# Process material cost checking
execute as @a[tag=checking_materials] at @s run function architect:material_check_process

# Handle build confirmation
execute as @a[tag=confirm_build] at @s run function architect:build_confirmation

# Cancel current action
execute as @a[tag=cancel_action] at @s run function architect:cancel_current_action
